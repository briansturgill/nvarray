# nvarray full benchmark (amd64, windows)

**2026-12-15 23:58 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1968/1997**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,270.0 | 1,590.0 | 1.25× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 3,035.0 | 3,370.0 | 1.11× slower |
| not equal **NumPy wins** | 1,024 elements | 710.4 | 782.2 | 1.10× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 910.0 | 995.0 | 1.09× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 920.0 | 1,000.0 | 1.09× slower |
| less equal **NumPy wins** | 1,024 elements | 729.8 | 783.1 | 1.07× slower |
| equal **NumPy wins** | 1,024 elements | 730.6 | 783.7 | 1.07× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 910.0 | 960.0 | 1.05× slower |
| isfinite **NumPy wins** | 1,024 elements | 673.5 | 708.0 | 1.05× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,800.0 | 8,195.0 | 1.05× slower |
| greater equal **NumPy wins** | 1,024 elements | 722.0 | 752.8 | 1.04× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,940.0 | 18,700.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 92.0 | 95.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 95.0 | 1.03× slower |
| greater **NumPy wins** | 1,024 elements | 729.7 | 752.4 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,600.0 | 1.03× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 232.7 | 239.1 | 1.03× slower |
| less **NumPy wins** | 1,024 elements | 732.0 | 752.1 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,800.0 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,069.5 | 7,202.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.5 | 1.02× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 71,255.0 | 72,050.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 94.5 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,562.5 | 6,586.5 | 1.00× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,900.0 | 16,950.0 | 1.00× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,130.0 | 25,195.0 | 1.00× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,610.0 | 7,620.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,700.0 | same speed |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,500.0 | same speed |
| Output reuse: floor divide | 512 × 3, float64 | 21,060.0 | 21,050.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.9 | 51.4 | 1.01× faster |
| arcsinh | 1,024 elements | 18,048.0 | 17,833.5 | 1.01× faster |
| Array method: tobytes | 3 elements | 97.8 | 96.6 | 1.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 690.0 | 680.0 | 1.01× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 895.0 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,785.0 | 72,550.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,810.0 | 9,625.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 51.7 | 50.7 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,800.0 | 1.02× faster |
| pow | 1,024 elements | 18,817.0 | 18,369.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,900.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,190.0 | 12,830.0 | 1.03× faster |
| log2 | 1,024 elements | 8,800.5 | 8,509.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,600.0 | 1.03× faster |
| power | 1,024 elements | 17,548.0 | 16,962.0 | 1.03× faster |
| sinh | 1,024 elements | 9,045.5 | 8,736.0 | 1.04× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,120.0 | 9,760.0 | 1.04× faster |
| log10 | 1,024 elements | 5,787.0 | 5,551.5 | 1.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,885.0 | 26,660.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| log | 1,024 elements | 5,514.5 | 5,242.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 3,800.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 329.9 | 312.8 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 8,800.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 18,320.0 | 17,310.0 | 1.06× faster |
| sin out | 512 elements | 2,890.0 | 2,730.0 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 6,280.0 | 5,890.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 9,000.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,600.0 | 16,500.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,650.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,545.5 | 12,603.5 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,130.0 | 8,435.0 | 1.08× faster |
| arctan | 1,024 elements | 6,230.5 | 5,754.5 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 910.0 | 840.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,345.5 | 5,849.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,500.0 | 1.09× faster |
| log1p | 1,024 elements | 7,592.5 | 6,992.0 | 1.09× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 78,645.0 | 72,245.0 | 1.09× faster |
| Array method: tolist | 3 elements | 132.3 | 121.4 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,260.0 | 8,450.0 | 1.10× faster |
| arccos | 1,024 elements | 6,500.6 | 5,923.8 | 1.10× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,125.0 | 6,490.0 | 1.10× faster |
| Output reuse: cos | 512 × 3, float64 | 4,595.0 | 4,185.0 | 1.10× faster |
| hypot | 1,024 elements | 5,244.2 | 4,767.1 | 1.10× faster |
| interp | 1,024 elements | 7,732.0 | 6,998.5 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 8,500.0 | 1.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,200.0 | 7,405.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| divmod | 1,024 elements | 14,365.0 | 12,921.0 | 1.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,140.0 | 19,910.0 | 1.11× faster |
| integer divmod | 1,024 elements, int64 | 8,975.7 | 8,056.5 | 1.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,875.0 | 71,535.0 | 1.12× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,820.0 | 11,470.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,910.0 | 79,254.5 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,200.0 | 1.12× faster |
| logical not | 1,024 elements | 1,209.1 | 1,076.2 | 1.12× faster |
| tan | 1,024 elements | 6,302.5 | 5,580.6 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 8,400.0 | 1.13× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,820.0 | 7,790.0 | 1.13× faster |
| sin | 1,024 elements | 4,204.7 | 3,708.7 | 1.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 11,700.0 | 1.14× faster |
| operator.divmod | 1,024 elements | 9,068.3 | 7,975.4 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,600.0 | 1.14× faster |
| cos | 1,024 elements | 4,238.7 | 3,719.2 | 1.14× faster |
| Output reuse: isnan | 512 × 3, float64 | 650.0 | 570.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: equal | 512 × 3, float64 | 920.0 | 805.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 16,848.0 | 14,730.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,808.0 | 65,965.5 | 1.15× faster |
| integer equal | 1,024 elements, int64 | 810.8 | 704.2 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 430.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| floor divide | 1,024 elements | 14,716.0 | 12,550.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,039.5 | 57,865.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,702.4 | 2,295.1 | 1.18× faster |
| left shift | 1,024 elements | 1,595.8 | 1,344.1 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 874.1 | 735.2 | 1.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,610.0 | 5,540.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,570.0 | 45,543.5 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,450.0 | 1,210.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: floor | 512 × 3, float64 | 845.0 | 700.0 | 1.21× faster |
| vecdot | 1,024 elements | 943.0 | 773.5 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,700.0 | 1.22× faster |
| right shift | 1,024 elements | 1,931.6 | 1,580.1 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 812.3 | 663.7 | 1.22× faster |
| integer greater | 1,024 elements, int64 | 794.5 | 648.3 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 172.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,500.0 | 1.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 1,300.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,300.0 | 1.23× faster |
| integer less equal | 1,024 elements, int64 | 902.1 | 729.9 | 1.24× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.0 | 7,900.0 | 1.24× faster |
| logical and | 1,024 elements | 1,554.2 | 1,252.1 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 10,700.0 | 1.24× faster |
| integer less | 1,024 elements, int64 | 993.3 | 799.1 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,800.0 | 17,400.0 | 1.25× faster |
| random.uniform | 1,024 elements | 9,151.5 | 7,285.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 3,500.0 | 1.26× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 3,100.0 | 1.26× faster |
| exp | 1,024 elements | 6,694.5 | 5,305.5 | 1.26× faster |
| Output reuse: sin | 512 × 3, float64 | 4,985.0 | 3,930.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,450.0 | 16,800.0 | 1.28× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 500.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,800.0 | 17,000.0 | 1.28× faster |
| operator.left shift | 1,024 elements | 1,706.3 | 1,328.6 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 17,500.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 3,900.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,760.0 | 10,620.0 | 1.30× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,420.0 | 3,410.0 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,700.0 | 1.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,320.0 | 4,875.0 | 1.30× faster |
| Array method: transpose | 3 elements | 253.5 | 195.5 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,850.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 3,100.0 | 1.31× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 620.0 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,500.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,960.0 | 10,595.0 | 1.32× faster |
| operator.right shift | 1,024 elements | 2,071.0 | 1,568.9 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,400.0 | 16,200.0 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,100.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,650.0 | 17,100.0 | 1.32× faster |
| Output reuse: ceil | 512 × 3, float64 | 890.0 | 670.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 16,900.0 | 1.33× faster |
| integer operator.equal | 1,024 elements, int64 | 858.9 | 645.1 | 1.33× faster |
| Array method: transpose | 1,024 elements | 253.0 | 190.0 | 1.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,300.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 2,850.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,210.0 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,100.0 | 16,500.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 6,900.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,450.0 | 7,000.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| maximum | 1,024 elements | 821.4 | 607.5 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,550.0 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 10,900.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 10,700.0 | 1.36× faster |
| integer operator.less | 1,024 elements, int64 | 921.4 | 675.1 | 1.36× faster |
| integer operator.not equal | 1,024 elements, int64 | 881.0 | 643.9 | 1.37× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.0 | 127.0 | 1.37× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,695.0 | 4,880.0 | 1.37× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,830.0 | 4,970.0 | 1.37× faster |
| fmax | 1,024 elements | 887.5 | 645.5 | 1.37× faster |
| integer operator.greater | 1,024 elements, int64 | 889.0 | 646.1 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 891.3 | 645.2 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,250.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,450.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,255.6 | 2,340.0 | 1.39× faster |
| Output reuse: rint | 512 × 3, float64 | 780.0 | 560.0 | 1.39× faster |
| float64 | scalar 3 | 128.5 | 92.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,150.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| fmin.different | 1,024 elements | 838.5 | 597.5 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,310.0 | 3,070.0 | 1.40× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 10,100.0 | 1.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 905.8 | 643.9 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 6,600.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,250.0 | 2,300.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,900.0 | 7,000.0 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,870.0 | 4,150.0 | 1.41× faster |
| float64 | scalar 1,024 | 129.5 | 91.5 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 4,300.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,100.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,450.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 6,900.0 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 10,700.0 | 1.42× faster |
| fmin | 1,024 elements | 911.0 | 640.5 | 1.42× faster |
| isinf | 1,024 elements | 702.0 | 493.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 7,100.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,250.0 | 12,800.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 10,800.0 | 1.43× faster |
| Array method: reshape | 1,024 elements | 214.8 | 150.6 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| bincount | 1,024 elements | 1,604.0 | 1,119.0 | 1.43× faster |
| copysign | 1,024 elements | 2,790.0 | 1,944.5 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 6,550.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,400.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,400.0 | 1.44× faster |
| minimum | 1,024 elements | 841.4 | 583.4 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,710.0 | 1,860.0 | 1.46× faster |
| true divide | 1,024 elements | 1,005.5 | 690.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 890.0 | 610.0 | 1.46× faster |
| divide | 1,024 elements | 1,003.7 | 687.8 | 1.46× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 10,400.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,000.0 | 12,300.0 | 1.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,285.0 | 17,955.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,250.0 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 395.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,800.0 | 12,800.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,300.0 | 1.48× faster |
| iterable | 1,024 elements | 136.5 | 92.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 7,000.0 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,450.0 | 12,400.0 | 1.49× faster |
| iterable | 3 elements | 138.5 | 92.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 865.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,250.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 13,500.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 13,150.0 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,016.8 | 5,297.4 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,600.0 | 13,600.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| pow | 3 elements | 505.7 | 332.9 | 1.52× faster |
| operator.floordiv | 1,024 elements | 8,068.9 | 5,300.3 | 1.52× faster |
| fabs | 3 elements | 386.0 | 253.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 3,600.0 | 1.53× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 10,300.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,950.0 | 13,000.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 4,300.0 | 1.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,320.0 | 860.0 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 925.0 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 1,215.0 | 790.0 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 325.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,159.9 | 753.8 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 4,400.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| random.seed | seed value | 1,441.0 | 928.0 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,920.0 | 1,880.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 12,100.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| Arguments: fromiter count | 512 Python integers | 9,090.0 | 5,825.0 | 1.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 820.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| fromiter | 1,024 elements | 18,128.5 | 11,541.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 3,500.0 | 1.57× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,300.0 | 1.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,650.0 | 11,200.0 | 1.58× faster |
| sqrt out | 512 elements | 790.0 | 500.0 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,335.0 | 18,545.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,600.0 | 1.58× faster |
| integer minimum | 1,024 elements, int64 | 811.0 | 511.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,150.0 | 1.59× faster |
| Array method: ravel | 1,024 elements | 148.6 | 93.6 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 525.0 | 330.0 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 1,330.0 | 835.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,832.0 | 1,150.0 | 1.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 10,900.0 | 1.60× faster |
| round.decimals | 1,024 elements | 4,036.0 | 2,525.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| trunc | 1,024 elements | 839.0 | 524.0 | 1.60× faster |
| atleast 1d | 3 elements | 307.5 | 191.5 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| around.decimals | 1,024 elements | 4,009.0 | 2,496.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: reshape | 3 elements | 214.8 | 133.5 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,690.0 | 1,050.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,270.0 | 1,410.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| atleast 1d | 1,024 elements | 307.0 | 190.5 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 845.7 | 524.1 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 3,900.0 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 1,425.0 | 880.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| random.randint | 1,024 elements | 12,253.0 | 7,545.5 | 1.62× faster |
| bitwise and | 1,024 elements | 1,065.0 | 655.2 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 248.0 | 152.5 | 1.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,680.0 | 2,260.0 | 1.63× faster |
| power | 3 elements | 500.7 | 307.4 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,200.0 | 12,400.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 13,600.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| Array method: ravel | 3 elements | 152.5 | 93.2 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 3,350.0 | 1.64× faster |
| Output reuse: isfinite | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| subtract | 3 elements | 444.7 | 269.4 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,200.0 | 1.66× faster |
| integer operator.invert | 1,024 elements, int64 | 976.8 | 588.1 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,300.0 | 13,400.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| add | 3 elements | 430.6 | 258.2 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,100.0 | 15,650.0 | 1.67× faster |
| bitwise not | 1,024 elements | 1,030.8 | 616.7 | 1.67× faster |
| bitwise invert | 1,024 elements | 1,027.0 | 614.1 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 15,600.0 | 1.67× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 245.0 | 1.67× faster |
| invert | 1,024 elements | 1,049.7 | 625.9 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 15,500.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 790.0 | 470.0 | 1.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 11,000.0 | 1.68× faster |
| logical xor | 1,024 elements | 2,110.0 | 1,254.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,450.0 | 15,100.0 | 1.69× faster |
| remainder | 3 elements | 469.2 | 278.1 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,700.0 | 1,600.0 | 1.69× faster |
| rint | 1,024 elements | 771.5 | 456.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 3,100.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,050.0 | 13,000.0 | 1.70× faster |
| mod | 3 elements | 469.6 | 276.7 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 12,700.0 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 14,100.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 3,200.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,600.0 | 15,000.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 1,121.0 | 656.8 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 15,400.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| arange | 1,024 elements | 933.6 | 546.2 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,044.1 | 2,365.9 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| multiply | 3 elements | 437.0 | 255.6 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 3,020.0 | 1,765.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| isnan | 1,024 elements | 743.5 | 433.5 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| ceil | 1,024 elements | 743.1 | 431.4 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.0 | 11,200.0 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 14,900.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,000.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 13,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,750.0 | 12,600.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,300.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 830.0 | 480.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,043.3 | 603.2 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,050.0 | 15,000.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| floor | 1,024 elements | 749.4 | 431.4 | 1.74× faster |
| signbit | 1,024 elements | 646.0 | 371.5 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,900.0 | 1.74× faster |
| frombuffer | 3 elements | 273.5 | 157.0 | 1.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 710.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 11,100.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,800.0 | 10,750.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,900.0 | 12,500.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 264.0 | 150.5 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 13,000.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,550.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,955.0 | 7,330.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 1,220.0 | 690.0 | 1.77× faster |
| logical or | 1,024 elements | 1,553.3 | 878.5 | 1.77× faster |
| frombuffer | 1,024 elements | 281.5 | 159.0 | 1.77× faster |
| Output reuse: stack | 512 × 3, float64 | 7,120.0 | 4,010.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 10,700.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,400.0 | 1.79× faster |
| multiply | 1,024 elements | 802.7 | 447.7 | 1.79× faster |
| flip | 1,024 elements | 522.5 | 291.0 | 1.80× faster |
| Output reuse: round | 512 × 3, float64 | 1,725.0 | 960.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| negative | 1,024 elements | 697.7 | 387.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 610.0 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,760.0 | 14,835.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 3,564.9 | 1,969.9 | 1.81× faster |
| flip | 3 elements | 525.0 | 290.0 | 1.81× faster |
| copysign | 3 elements | 435.5 | 240.5 | 1.81× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 1,090.3 | 601.3 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,350.0 | 3,500.0 | 1.81× faster |
| nvarray | 3 elements | 212.0 | 116.8 | 1.82× faster |
| concatenate | 3 elements | 802.0 | 441.5 | 1.82× faster |
| squeeze | 1 × 3 | 382.5 | 210.5 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,639.7 | 1,449.6 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,618.9 | 1,436.9 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 3,500.0 | 1.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,490.0 | 14,465.0 | 1.83× faster |
| var | 1,024 elements | 11,630.5 | 6,347.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| true divide | 3 elements | 419.1 | 228.5 | 1.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,850.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,850.0 | 1.84× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,400.0 | 13,800.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 4,400.0 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,564.0 | 848.8 | 1.84× faster |
| Array method: max | 1,024 elements | 925.0 | 501.8 | 1.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,310.0 | 710.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 260.0 | 1.85× faster |
| size | 1,024 elements | 261.5 | 141.5 | 1.85× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,440.0 | 1,320.0 | 1.85× faster |
| subtract | 1,024 elements | 841.1 | 454.7 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,893.7 | 3,718.6 | 1.85× faster |
| floor divide | 3 elements | 468.4 | 252.6 | 1.85× faster |
| interp.periodic | 1,024 elements | 49,207.0 | 26,527.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| trunc | 3 elements | 438.5 | 236.0 | 1.86× faster |
| sign | 1,024 elements | 1,554.1 | 836.4 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 425.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,300.0 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,350.0 | 1,800.0 | 1.86× faster |
| zeros | 1,024 elements | 336.0 | 180.5 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,105.6 | 593.8 | 1.86× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 890.0 | 1.87× faster |
| zeros | 3 elements | 197.7 | 105.8 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 550.0 | 1.87× faster |
| size | 3 elements | 260.5 | 139.0 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| add | 1,024 elements | 817.9 | 436.2 | 1.88× faster |
| ndim | 3 elements | 221.5 | 118.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 2,900.0 | 1.88× faster |
| fmax | 3 elements | 461.5 | 245.5 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| divide | 3 elements | 421.0 | 223.5 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 690.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,600.0 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,214.1 | 643.7 | 1.89× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,660.0 | 880.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,610.0 | 14,595.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| ndim | 1,024 elements | 222.5 | 117.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,900.0 | 1.90× faster |
| abs | 1,024 elements | 731.6 | 385.6 | 1.90× faster |
| square | 3 elements | 389.0 | 205.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,850.0 | 1,500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 2,050.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,050.0 | 1.90× faster |
| empty | 3 elements | 196.0 | 102.9 | 1.90× faster |
| fmin | 3 elements | 462.0 | 242.5 | 1.91× faster |
| integer remainder | 1,024 elements, int64 | 7,849.6 | 4,119.7 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| where(condition): 1d | 8 elements | 420.0 | 220.0 | 1.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 20,955.0 | 10,970.0 | 1.91× faster |
| unique | 1,024 elements | 14,035.5 | 7,324.3 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,445.0 | 7,010.0 | 1.92× faster |
| empty like | 3 elements | 332.5 | 173.0 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 7,984.3 | 4,152.5 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,000.8 | 4,155.3 | 1.93× faster |
| isscalar | 3 elements | 615.5 | 319.5 | 1.93× faster |
| isscalar | 1,024 elements | 616.0 | 319.0 | 1.93× faster |
| operator.xor | 1,024 elements | 1,242.4 | 643.1 | 1.93× faster |
| absolute | 1,024 elements | 733.3 | 379.4 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 471.1 | 243.4 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,707.1 | 1,397.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,750.0 | 1.94× faster |
| diagonal | 1 × 3 | 681.5 | 350.5 | 1.94× faster |
| diagonal | 32 × 32 | 701.5 | 360.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,950.0 | 1.95× faster |
| arcsinh | 3 elements | 453.5 | 232.5 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 245.0 | 1.96× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,690.0 | 860.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,900.0 | 4,000.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,900.0 | 4,000.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,680.0 | 850.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 475.4 | 239.2 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,950.0 | 5,000.0 | 1.99× faster |
| 3D vector addition | pre-existing rows | 474.5 | 237.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 12,300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 305.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,250.0 | 5,100.0 | 2.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,720.0 | 1,850.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 480.4 | 238.4 | 2.02× faster |
| expm1 | 3 elements | 429.5 | 213.0 | 2.02× faster |
| array equal | 1,024 elements | 2,081.0 | 1,029.5 | 2.02× faster |
| in-place mod | 1,024 elements | 8,700.0 | 4,300.0 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 360.0 | 2.03× faster |
| fromiter | 3 elements | 675.0 | 330.5 | 2.04× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,410.0 | 690.0 | 2.04× faster |
| remainder | 1,024 elements | 14,632.0 | 7,156.7 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 478.9 | 233.8 | 2.05× faster |
| mod | 1,024 elements | 14,608.0 | 7,130.9 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,200.0 | 12,300.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,800.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 1,050.7 | 510.6 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D vector addition | pre-existing rows | 478.8 | 231.7 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,350.0 | 5,000.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,150.0 | 2,000.0 | 2.08× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,725.0 | 830.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| concatenate | 1,024 elements | 1,301.5 | 625.5 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| sinh | 3 elements | 453.0 | 217.0 | 2.09× faster |
| Array method: min | 1,024 elements | 994.2 | 475.6 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,400.0 | 8,800.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| fmin.different | 3 elements | 421.5 | 201.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| rint | 3 elements | 398.0 | 189.5 | 2.10× faster |
| argmax | 1,024 elements | 1,251.0 | 594.5 | 2.10× faster |
| log10 | 3 elements | 433.0 | 205.5 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 460.0 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,455.0 | 690.0 | 2.11× faster |
| arcsin | 3 elements | 425.0 | 201.5 | 2.11× faster |
| var | 3 elements | 10,182.0 | 4,822.0 | 2.11× faster |
| log2 | 3 elements | 416.5 | 197.0 | 2.11× faster |
| degrees | 3 elements | 400.9 | 189.2 | 2.12× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,420.0 | 670.0 | 2.12× faster |
| arctan | 3 elements | 443.0 | 209.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 380.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| bitwise or | 1,024 elements | 1,160.9 | 543.9 | 2.13× faster |
| nvarray | 1,024 elements | 399.7 | 187.2 | 2.14× faster |
| rad2deg | 3 elements | 393.6 | 183.9 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,850.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,100.0 | 2,380.0 | 2.14× faster |
| logical xor | 3 elements | 434.3 | 202.5 | 2.14× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 815.0 | 380.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,450.0 | 8,600.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,705.0 | 2,650.0 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,950.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.0 | 2,900.0 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 380.0 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| square | 1,024 elements | 761.5 | 352.0 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| in-place power | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 300.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,000.0 | 8,300.0 | 2.17× faster |
| integer not equal | 3 elements, int64 | 446.0 | 205.6 | 2.17× faster |
| empty | 1,024 elements | 242.0 | 111.2 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| Array method: flatten | 3 elements | 283.9 | 130.1 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,910.0 | 875.0 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,290.0 | 2,420.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 449.0 | 205.1 | 2.19× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,900.0 | 14,565.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,100.0 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 5,809.6 | 2,648.3 | 2.19× faster |
| Output reuse: rint | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 434.2 | 197.8 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 2,000.0 | 2.20× faster |
| deg2rad | 3 elements | 390.8 | 177.6 | 2.20× faster |
| logical or | 3 elements | 435.1 | 197.6 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 690.0 | 2.20× faster |
| log | 3 elements | 414.5 | 188.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,950.0 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,190.5 | 539.2 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| radians | 3 elements | 392.9 | 177.8 | 2.21× faster |
| Array method: copy | 3 elements | 284.4 | 128.7 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 950.0 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,075.0 | 1,390.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,200.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| array | 3 elements | 404.9 | 181.8 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 480.0 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 451.3 | 202.3 | 2.23× faster |
| prod | 1,024 elements | 2,628.0 | 1,176.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,900.0 | 2.24× faster |
| atleast 2d | 3 elements | 614.5 | 274.0 | 2.24× faster |
| nonzero | 3 elements | 561.0 | 250.0 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 490.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 991.2 | 439.7 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,100.0 | 2.26× faster |
| right shift | 3 elements | 428.4 | 189.6 | 2.26× faster |
| atleast 2d | 1,024 elements | 614.5 | 271.5 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,239.7 | 546.8 | 2.27× faster |
| Output reuse: take | 8 × 3, float64 | 1,930.0 | 850.0 | 2.27× faster |
| exp | 3 elements | 448.0 | 197.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,900.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,450.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,440.0 | 630.0 | 2.29× faster |
| empty like | 1,024 elements | 380.5 | 166.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,250.0 | 11,450.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.0 | 11,200.0 | 2.29× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,495.0 | 650.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,250.0 | 11,400.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,650.0 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 438.5 | 190.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| normalize | 1,024 elements | 4,017.3 | 1,725.2 | 2.33× faster |
| matmul | 1,024 elements | 1,146.1 | 491.8 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,650.0 | 11,000.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 427.7 | 183.4 | 2.33× faster |
| arctan2 | 3 elements | 466.1 | 199.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 432.0 | 185.1 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,700.0 | 11,000.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,700.0 | 11,000.0 | 2.34× faster |
| signbit | 3 elements | 381.0 | 163.0 | 2.34× faster |
| cumprod | 1,024 elements | 5,084.9 | 2,171.7 | 2.34× faster |
| isfinite | 3 elements | 384.0 | 164.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 11,400.0 | 2.34× faster |
| isnan | 3 elements | 441.5 | 188.0 | 2.35× faster |
| equal | 3 elements | 446.8 | 190.1 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,100.0 | 11,100.0 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,152.7 | 915.1 | 2.35× faster |
| greater equal | 3 elements | 443.8 | 188.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,100.0 | 2.35× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| isinf | 3 elements | 403.0 | 171.0 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| bitwise xor | 3 elements | 425.1 | 179.6 | 2.37× faster |
| less equal | 3 elements | 443.6 | 187.4 | 2.37× faster |
| not equal | 3 elements | 445.6 | 188.2 | 2.37× faster |
| integer power | 3 elements, int64 | 433.3 | 182.8 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,158.8 | 909.0 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 400.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,850.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| greater | 3 elements | 442.3 | 184.9 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 175.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,700.0 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 474.1 | 196.9 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 2,200.0 | 2.41× faster |
| bitwise and | 3 elements | 430.8 | 178.7 | 2.41× faster |
| left shift | 3 elements | 428.0 | 177.5 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| array equiv | 1,024 elements | 2,589.5 | 1,073.5 | 2.41× faster |
| copy | 3 elements | 533.5 | 221.0 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,610.0 | 1,080.0 | 2.42× faster |
| integer less | 3 elements, int64 | 471.8 | 194.9 | 2.42× faster |
| less | 3 elements | 444.9 | 183.7 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,850.0 | 2,000.0 | 2.43× faster |
| integer mod | 3 elements, int64 | 452.3 | 186.4 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 255.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,850.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,500.0 | 2.44× faster |
| integer remainder | 3 elements, int64 | 453.1 | 185.6 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| integer add | 3 elements, int64 | 428.6 | 175.2 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 471.2 | 192.3 | 2.45× faster |
| column stack | 1,024 elements | 3,588.0 | 1,462.5 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 386.5 | 157.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| bitwise or | 3 elements | 441.4 | 178.9 | 2.47× faster |
| floor | 3 elements | 397.2 | 160.9 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,125.0 | 12,995.0 | 2.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,560.0 | 1,440.0 | 2.47× faster |
| integer multiply | 3 elements, int64 | 429.5 | 173.7 | 2.47× faster |
| log1p | 3 elements | 455.5 | 184.0 | 2.48× faster |
| integer subtract | 3 elements, int64 | 435.7 | 175.8 | 2.48× faster |
| dot | 1,024 elements | 897.2 | 361.6 | 2.48× faster |
| maximum | 3 elements | 444.3 | 178.0 | 2.50× faster |
| integer negative | 1,024 elements, int64 | 695.9 | 278.6 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Array method: astype | 3 elements | 378.7 | 151.3 | 2.50× faster |
| minimum | 3 elements | 446.0 | 177.6 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 2,000.0 | 2.52× faster |
| bincount | 3 elements | 497.5 | 197.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,770.0 | 700.0 | 2.53× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 320.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| hypot | 3 elements | 436.7 | 172.3 | 2.53× faster |
| integer operator.power | 1,024 elements, int64 | 2,269.5 | 893.2 | 2.54× faster |
| around.decimals | 3 elements | 2,600.5 | 1,021.0 | 2.55× faster |
| result type | 3 elements | 205.6 | 80.7 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,740.0 | 680.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| operator.divmod | 3 elements | 1,134.3 | 441.4 | 2.57× faster |
| squared distance | 1,024 elements | 2,043.1 | 794.6 | 2.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| ceil | 3 elements | 411.6 | 160.0 | 2.57× faster |
| integer greater | 3 elements, int64 | 469.9 | 182.6 | 2.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| logical and | 3 elements | 440.7 | 170.5 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 4,900.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,850.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| arange | 3 elements | 498.8 | 191.4 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,800.0 | 2,600.0 | 2.62× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,176.0 | 12,289.0 | 2.62× faster |
| Array method: flatten | 1,024 elements | 528.0 | 201.4 | 2.62× faster |
| operator.matmul | 1,024 elements | 1,064.0 | 405.5 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| transpose | 16 × 64 | 423.5 | 161.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| integer divmod | 3 elements, int64 | 1,088.4 | 413.3 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 6,245.0 | 2,370.0 | 2.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 550.0 | 2.64× faster |
| result type | 1,024 elements | 212.0 | 80.3 | 2.64× faster |
| Array method: copy | 1,024 elements | 533.2 | 201.9 | 2.64× faster |
| indices | 32 × 32 | 4,066.5 | 1,538.5 | 2.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,290.0 | 2,755.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| round.decimals | 3 elements | 2,691.5 | 1,008.0 | 2.67× faster |
| operator.floordiv | 3 elements | 495.8 | 185.2 | 2.68× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,300.0 | 19,500.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| shape | 3 elements | 246.5 | 91.5 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 425.0 | 157.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 2,500.0 | 2.70× faster |
| bitwise invert | 3 elements | 367.5 | 136.1 | 2.70× faster |
| Array protocol: iter | 1,024 int64 elements | 31,909.0 | 11,817.0 | 2.70× faster |
| nanmax | 1,024 elements, finite/NaN | 3,287.0 | 1,212.5 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| squared length | 1,024 elements | 950.0 | 349.7 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,349.0 | 1,230.0 | 2.72× faster |
| shape | 1,024 elements | 246.5 | 90.5 | 2.72× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,850.0 | 19,400.0 | 2.72× faster |
| unravel index | 3 elements | 841.5 | 307.5 | 2.74× faster |
| count nonzero | 3 elements | 306.0 | 111.5 | 2.74× faster |
| arccos | 3 elements | 407.2 | 148.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,850.0 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| inner | 1,024 elements | 1,125.5 | 407.0 | 2.77× faster |
| integer operator.negative | 1,024 elements, int64 | 728.4 | 263.4 | 2.77× faster |
| cos | 3 elements | 394.4 | 142.4 | 2.77× faster |
| Output reuse: amin | 512 × 3, float64 | 16,430.0 | 5,930.0 | 2.77× faster |
| reshape | 1,024 elements | 755.5 | 272.0 | 2.78× faster |
| transpose | 1 × 3 | 443.5 | 159.5 | 2.78× faster |
| invert | 3 elements | 393.0 | 141.3 | 2.78× faster |
| Output reuse: amax | 512 × 3, float64 | 16,485.0 | 5,925.0 | 2.78× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 370.0 | 2.78× faster |
| sign | 3 elements | 408.8 | 146.6 | 2.79× faster |
| operator.right shift | 3 elements | 468.3 | 167.9 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| sin | 3 elements | 398.7 | 142.5 | 2.80× faster |
| tan | 3 elements | 408.1 | 145.7 | 2.80× faster |
| bitwise not | 3 elements | 391.4 | 139.6 | 2.80× faster |
| integer positive | 3 elements, int64 | 394.8 | 140.8 | 2.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 385.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| integer negative | 3 elements, int64 | 400.1 | 141.5 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 491.1 | 173.6 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 470.6 | 166.1 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 420.0 | 2.83× faster |
| Arguments: interp period | 512 elements | 21,700.0 | 7,650.0 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,350.0 | 4,700.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 474.5 | 166.9 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 475.6 | 167.2 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,810.0 | 1,690.0 | 2.85× faster |
| integer absolute | 3 elements, int64 | 390.1 | 137.0 | 2.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,680.0 | 590.0 | 2.85× faster |
| interp.unordered | 1,024 elements | 37,439.0 | 13,148.0 | 2.85× faster |
| positive | 3 elements | 397.9 | 139.5 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 488.7 | 171.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,750.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,150.0 | 1,800.0 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 470.4 | 164.1 | 2.87× faster |
| operator.left shift | 3 elements | 471.1 | 164.3 | 2.87× faster |
| integer abs | 3 elements, int64 | 394.5 | 137.4 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 478.1 | 165.0 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 474.1 | 163.6 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,417.7 | 488.8 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 476.4 | 164.2 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer operator.power | 3 elements, int64 | 476.4 | 163.4 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,850.0 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| operator.xor | 3 elements | 476.5 | 162.4 | 2.93× faster |
| integer operator.multiply | 3 elements, int64 | 484.2 | 165.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: round | 8 × 3, float64 | 1,090.0 | 370.0 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,100.0 | 2.95× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,310.0 | 1,120.0 | 2.96× faster |
| integer maximum | 3 elements, int64 | 443.1 | 149.9 | 2.96× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.add | 3 elements, int64 | 464.4 | 156.8 | 2.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,740.0 | 920.0 | 2.98× faster |
| where | 1,024 elements | 2,129.8 | 713.0 | 2.99× faster |
| integer minimum | 3 elements, int64 | 442.9 | 148.2 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,045.0 | 1,010.0 | 3.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,750.0 | 3.03× faster |
| Output reuse: right shift | 8 × 3, int64 | 940.0 | 310.0 | 3.03× faster |
| logical not | 3 elements | 418.4 | 137.6 | 3.04× faster |
| Array method: prod | 3 elements | 685.5 | 225.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,410.0 | 790.0 | 3.05× faster |
| 2D vector absolute value | pre-existing rows | 408.2 | 133.8 | 3.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 408.0 | 133.5 | 3.06× faster |
| reshape | 3 elements | 775.5 | 253.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| linspace: dtype=float64 | 512 samples | 6,555.0 | 2,135.0 | 3.07× faster |
| integer operator.subtract | 3 elements, int64 | 511.8 | 165.8 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,200.0 | 3.09× faster |
| absolute | 3 elements | 405.1 | 130.8 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 390.0 | 3.10× faster |
| abs | 3 elements | 405.7 | 130.2 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,175.0 | 2,285.0 | 3.14× faster |
| Output reuse: sum | 512 × 3, float64 | 6,720.0 | 2,140.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| argmin | 1,024 elements | 1,299.0 | 411.5 | 3.16× faster |
| isneginf | 1,024 elements | 2,365.0 | 749.0 | 3.16× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,890.0 | 1,230.0 | 3.16× faster |
| sqrt | 3 elements | 393.7 | 124.4 | 3.16× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 360.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 4,000.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,900.0 | 3.18× faster |
| integer add | 1,024 elements, int64 | 1,149.4 | 361.5 | 3.18× faster |
| bool | scalar 3 | 273.5 | 86.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| negative | 3 elements | 413.3 | 128.8 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,100.0 | 5,000.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| unique: return counts | 512 elements | 13,665.0 | 4,240.0 | 3.22× faster |
| bool | scalar 1,024 | 274.0 | 85.0 | 3.22× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| copy | 1,024 elements | 947.0 | 293.5 | 3.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| take | 1,024 elements | 4,403.5 | 1,363.0 | 3.23× faster |
| integer subtract | 1,024 elements, int64 | 1,129.0 | 349.1 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,300.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,900.0 | 3.26× faster |
| flatnonzero | 3 elements | 1,071.5 | 329.0 | 3.26× faster |
| integer operator.negative | 3 elements, int64 | 422.4 | 129.2 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,100.0 | 3,700.0 | 3.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,630.0 | 1,110.0 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,700.0 | 5,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 4,200.0 | 3.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 3,800.0 | 3.29× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,650.0 | 3.29× faster |
| integer operator.positive | 3 elements, int64 | 420.6 | 127.8 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| frombuffer.offset | 3 elements | 561.0 | 170.0 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 559.5 | 169.5 | 3.30× faster |
| integer operator.invert | 3 elements, int64 | 416.3 | 126.0 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,800.0 | 3.32× faster |
| sort | 3 elements, non-monotonic | 947.5 | 285.5 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.0 | 4,200.0 | 3.32× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 4,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,770.0 | 4,420.0 | 3.34× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,310.0 | 1,880.0 | 3.36× faster |
| Arguments: index range | 512 × 3, float64 | 30,315.0 | 9,030.0 | 3.36× faster |
| Array method: all | 1,024 elements | 2,514.9 | 747.8 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,350.0 | 400.0 | 3.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| isclose | 1,024 elements | 19,248.5 | 5,677.5 | 3.39× faster |
| 3D vector unary plus | pre-existing rows | 428.7 | 126.1 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,325.0 | 680.0 | 3.42× faster |
| integer operator.absolute | 3 elements, int64 | 418.9 | 122.0 | 3.43× faster |
| linspace: dtype=bool | 512 samples | 7,730.0 | 2,250.0 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,995.0 | 870.0 | 3.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,765.0 | 800.0 | 3.46× faster |
| 2D vector unary plus | pre-existing rows | 440.1 | 127.2 | 3.46× faster |
| eye | 32 × 32 | 1,663.5 | 480.5 | 3.46× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 2,150.0 | 620.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| column stack | 3 elements | 2,301.5 | 662.5 | 3.47× faster |
| count nonzero | 1,024 elements | 1,007.5 | 290.0 | 3.47× faster |
| Array method: min | 3 elements | 703.4 | 202.3 | 3.48× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,875.0 | 2,840.0 | 3.48× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 2,380.0 | 680.0 | 3.50× faster |
| random.rand | 3 elements | 692.0 | 197.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 4,200.0 | 3.52× faster |
| Array method: max | 3 elements | 699.2 | 198.2 | 3.53× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,470.0 | 700.0 | 3.53× faster |
| array equal | 3 elements | 1,471.0 | 416.0 | 3.54× faster |
| linspace: dtype=int64 | 512 samples | 8,400.0 | 2,375.0 | 3.54× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,830.0 | 800.0 | 3.54× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.0 | 106.0 | 3.55× faster |
| linspace: retstep=True | 512 samples | 6,300.0 | 1,775.0 | 3.55× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,915.0 | 1,100.0 | 3.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,750.0 | 6,950.0 | 3.56× faster |
| fliplr | 3 elements | 463.5 | 130.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 4,150.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,200.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| Arguments: searchsorted right | 8 elements | 1,110.0 | 310.0 | 3.58× faster |
| vstack | 1,024 elements | 3,309.0 | 923.5 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,500.0 | 3.59× faster |
| array equiv | 3 elements | 1,884.5 | 525.5 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| integer operator.add | 1,024 elements, int64 | 1,224.5 | 338.7 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,001.0 | 276.5 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,850.0 | 4,100.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 998.8 | 275.6 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,500.0 | 3.63× faster |
| around | 1,024 elements | 1,611.5 | 444.0 | 3.63× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,960.0 | 540.0 | 3.63× faster |
| distance | 1,024 elements | 2,944.2 | 810.4 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,000.0 | 3,300.0 | 3.64× faster |
| diag | 3 elements | 1,257.5 | 345.5 | 3.64× faster |
| Array method: sum | 1,024 elements | 974.5 | 267.6 | 3.64× faster |
| fliplr | 1,024 elements | 462.5 | 127.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,750.0 | 480.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,400.0 | 3.65× faster |
| Output reuse: std | 512 × 3, float64 | 31,615.0 | 8,665.0 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,450.0 | 3,400.0 | 3.66× faster |
| cumsum | 1,024 elements | 4,318.0 | 1,179.0 | 3.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,330.5 | 362.9 | 3.67× faster |
| moveaxis | 1 × 3 | 2,527.5 | 685.5 | 3.69× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,850.0 | 500.0 | 3.70× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 580.0 | 3.71× faster |
| ptp | 1,024 elements | 2,997.5 | 808.5 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,037.0 | 279.6 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,052.3 | 283.2 | 3.72× faster |
| divmod | 3 elements | 1,137.9 | 305.5 | 3.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 490.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,062.4 | 284.1 | 3.74× faster |
| diag | 32 elements | 1,634.0 | 436.5 | 3.74× faster |
| moveaxis | 16 × 64 | 2,564.5 | 684.5 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,800.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 582.4 | 155.3 | 3.75× faster |
| Array method: any | 3 elements | 1,388.0 | 369.5 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 3,300.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 3,800.0 | 3.76× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 380.0 | 3.76× faster |
| round | 1,024 elements | 1,551.1 | 411.7 | 3.77× faster |
| 3D vector negation | pre-existing rows | 441.2 | 116.7 | 3.78× faster |
| allclose | 1,024 elements | 21,562.0 | 5,697.5 | 3.78× faster |
| 2D vector negation | pre-existing rows | 438.1 | 115.7 | 3.79× faster |
| vstack | 3 elements | 2,527.5 | 667.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 3,800.0 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,940.0 | 510.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 989.9 | 259.9 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,650.0 | 3.82× faster |
| diff | 3 elements | 2,122.5 | 554.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,011.8 | 263.6 | 3.84× faster |
| linspace: endpoint=False | 512 samples | 5,520.0 | 1,435.0 | 3.85× faster |
| int64 | scalar 1,024 | 321.5 | 83.5 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,250.0 | 3,700.0 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,019.2 | 264.6 | 3.85× faster |
| int64 | scalar 3 | 322.0 | 83.5 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,020.1 | 263.5 | 3.87× faster |
| intp | scalar 3 | 322.0 | 83.0 | 3.88× faster |
| intp | scalar 1,024 | 322.0 | 83.0 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 1,300.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,022.9 | 263.3 | 3.88× faster |
| eye | 2 × 2 | 1,428.5 | 367.5 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,063.3 | 273.4 | 3.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 200.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,050.0 | 268.9 | 3.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 6,500.0 | 3.91× faster |
| unique: return index | 512 elements | 16,145.0 | 4,130.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,700.0 | 5,800.0 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,400.0 | 5,700.0 | 3.93× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,800.0 | 5,800.0 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 900.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,063.5 | 269.5 | 3.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,069.0 | 270.3 | 3.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,550.0 | 5,700.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,008.0 | 254.3 | 3.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 5,700.0 | 3.96× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,800.0 | 5,750.0 | 3.97× faster |
| stack | 1,024 elements | 3,327.1 | 838.8 | 3.97× faster |
| Output reuse: take | 512 × 3, float64 | 5,720.0 | 1,435.0 | 3.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 836.4 | 209.4 | 3.99× faster |
| isposinf | 1,024 elements | 3,131.0 | 783.5 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| clip | 1,024 elements | 2,833.1 | 708.0 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,650.0 | 3,410.0 | 4.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.0 | 880.0 | 4.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 685.0 | 4.01× faster |
| trace | 32 × 32 | 1,247.0 | 310.5 | 4.02× faster |
| amax | 1,024 elements | 1,638.1 | 405.9 | 4.04× faster |
| positive | 1,024 elements | 845.2 | 208.2 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,650.0 | 650.0 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,060.2 | 258.5 | 4.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,350.0 | 1,060.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,375.0 | 1,785.0 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,000.0 | 4.13× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,235.0 | 1,750.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,600.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| trace | 1 × 3 | 1,195.5 | 287.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.0 | 1,070.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| identity | 2 × 2 | 1,698.0 | 404.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 759.8 | 180.6 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| identity | 32 × 32 | 2,212.5 | 524.0 | 4.22× faster |
| ix  | 1,024 elements | 2,143.2 | 505.2 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 779.8 | 183.6 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 815.1 | 191.9 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| meshgrid | two 32-element vectors | 13,431.0 | 3,151.5 | 4.26× faster |
| cross | 1,024 × 3 | 26,447.0 | 6,199.1 | 4.27× faster |
| diff | 1,024 elements | 3,023.5 | 706.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| ravel multi index | 3 elements | 1,117.5 | 260.0 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector addition | existing row, tuple as right operand | 779.0 | 180.6 | 4.31× faster |
| Output reuse: stack | 8 × 3, float64 | 2,855.0 | 660.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,800.0 | 4,800.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| ix  | 3 elements | 2,144.2 | 494.4 | 4.34× faster |
| take | 3 elements | 1,058.0 | 243.5 | 4.34× faster |
| broadcast arrays | 1,024 elements | 1,547.0 | 356.0 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 789.7 | 181.3 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,490.0 | 1,030.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 801.9 | 183.9 | 4.36× faster |
| searchsorted | 1,024 elements | 15,188.5 | 3,481.0 | 4.36× faster |
| rollaxis | 16 × 64 | 829.0 | 189.0 | 4.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,395.0 | 2,140.0 | 4.39× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,025.0 | 460.0 | 4.40× faster |
| rollaxis | 1 × 3 | 846.0 | 192.0 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 798.4 | 181.1 | 4.41× faster |
| Array protocol: contains | 1,024 int64 elements | 2,324.2 | 525.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 2,800.0 | 4.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,500.0 | 5,300.0 | 4.43× faster |
| broadcast arrays | 3 elements | 1,582.0 | 356.5 | 4.44× faster |
| 2D vector addition | existing row, tuple as left operand | 797.7 | 179.7 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 779.7 | 175.6 | 4.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,660.0 | 820.0 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.0 | 1,400.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,100.0 | 4,500.0 | 4.47× faster |
| integer positive | 1,024 elements, int64 | 919.8 | 204.9 | 4.49× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,460.0 | 1,660.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 300.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 822.2 | 182.7 | 4.50× faster |
| Arguments: take clip | 512 × 3, float64 | 6,760.0 | 1,500.0 | 4.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,360.0 | 1,410.0 | 4.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 777.1 | 171.6 | 4.53× faster |
| rad2deg | 1,024 elements | 2,047.6 | 451.5 | 4.54× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,800.0 | 2,160.0 | 4.54× faster |
| determinant | 32 × 32 | 10,643.0 | 2,343.2 | 4.54× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 550.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 3D vector addition | existing row, tuple as left operand | 833.0 | 182.1 | 4.57× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,595.0 | 1,660.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 500.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,100.0 | 670.0 | 4.63× faster |
| degrees | 1,024 elements | 2,170.1 | 468.8 | 4.63× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 809.9 | 174.9 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 1,500.0 | 4.63× faster |
| full | 3 elements | 897.0 | 193.5 | 4.64× faster |
| full like | 3 elements | 1,181.0 | 253.5 | 4.66× faster |
| integer divide | 3 elements, int64 | 1,017.3 | 218.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| linalg.det | 32 × 32 | 11,056.0 | 2,360.1 | 4.68× faster |
| interp.unordered | 3 elements | 939.5 | 200.0 | 4.70× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 819.0 | 174.2 | 4.70× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,090.0 | 1,720.0 | 4.70× faster |
| 3D vector subtraction | existing row, tuple as right operand | 866.3 | 184.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 4,400.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,800.0 | 4,400.0 | 4.73× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,465.0 | 520.0 | 4.74× faster |
| expand dims | 1,024 elements | 1,650.5 | 347.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| amin | 1,024 elements | 1,810.4 | 377.0 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 804.4 | 167.2 | 4.81× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,070.0 | 430.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 1,400.0 | 4.82× faster |
| all | 1,024 elements | 3,412.8 | 707.0 | 4.83× faster |
| expand dims | 3 elements | 1,668.0 | 345.5 | 4.83× faster |
| vecdot | 3 elements | 830.5 | 172.0 | 4.83× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,700.0 | 4,700.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| integer true divide | 3 elements, int64 | 1,044.1 | 215.7 | 4.84× faster |
| broadcast shapes | 1,024 elements | 1,462.5 | 301.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,446.5 | 297.5 | 4.86× faster |
| flatnonzero | 1,024 elements | 4,831.5 | 990.0 | 4.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 1,350.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| matmul | 3 elements | 977.0 | 198.1 | 4.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,180.0 | 1,050.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,450.0 | 1,100.0 | 4.95× faster |
| stack | 3 elements | 2,545.8 | 513.6 | 4.96× faster |
| Output reuse: var | 512 × 3, float64 | 30,505.0 | 6,150.0 | 4.96× faster |
| nonzero | 1,024 elements | 4,555.5 | 918.0 | 4.96× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,040.0 | 410.0 | 4.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 860.0 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 640.0 | 4.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,290.0 | 660.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| integer operator.positive | 1,024 elements, int64 | 959.9 | 191.7 | 5.01× faster |
| interp | 3 elements | 1,056.0 | 210.5 | 5.02× faster |
| full like | 1,024 elements | 1,511.0 | 300.0 | 5.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,570.0 | 510.0 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 300.0 | 5.10× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,140.0 | 2,170.0 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| full | 1,024 elements | 1,244.5 | 239.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| broadcast to | 1,024 elements | 2,541.0 | 487.5 | 5.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 640.0 | 5.22× faster |
| argmin | 3 elements | 1,073.0 | 205.5 | 5.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,055.0 | 5,745.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,550.0 | 4,500.0 | 5.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,350.0 | 640.0 | 5.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,050.0 | 4,400.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 4,400.0 | 5.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,680.0 | 510.0 | 5.25× faster |
| where | 3 elements | 956.1 | 181.8 | 5.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,020.0 | 5,505.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,200.0 | 4,400.0 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,800.0 | 4,500.0 | 5.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,170.0 | 410.0 | 5.29× faster |
| outer | 1,024 elements | 16,183.0 | 3,043.5 | 5.32× faster |
| broadcast to | 3 elements | 2,582.0 | 484.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 32,447.0 | 6,056.8 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,205.0 | 410.0 | 5.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,200.0 | 780.0 | 5.38× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 230.0 | 5.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 3,900.0 | 5.41× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,515.0 | 280.0 | 5.41× faster |
| Arguments: unique equal nan | 512 elements | 14,610.0 | 2,700.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| fabs | 1,024 elements | 2,485.5 | 458.5 | 5.42× faster |
| searchsorted | 3 elements | 1,063.0 | 195.5 | 5.44× faster |
| hstack | 1,024 elements | 2,417.7 | 444.5 | 5.44× faster |
| argmax | 3 elements | 1,007.5 | 184.0 | 5.48× faster |
| Arguments: var correction | 512 × 3, float64 | 30,255.0 | 5,510.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,220.0 | 1,130.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 911.0 | 164.6 | 5.53× faster |
| Array method: mean | 1,024 elements | 2,795.5 | 505.0 | 5.54× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,970.0 | 5,750.0 | 5.56× faster |
| Arguments: std correction | 512 × 3, float64 | 31,560.0 | 5,660.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,260.0 | 5,220.0 | 5.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| repeat | 3 elements | 1,182.0 | 208.5 | 5.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 190.0 | 5.68× faster |
| Output reuse: prod | 512 × 3, float64 | 6,120.0 | 1,065.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,200.0 | 730.0 | 5.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,590.0 | 620.0 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,790.0 | 480.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,150.0 | 5.91× faster |
| 2D vector cross product | pre-existing rows | 490.9 | 82.6 | 5.94× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,345.0 | 1,060.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| sum | 1,024 elements | 1,717.4 | 285.8 | 6.01× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,345.0 | 10,180.0 | 6.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 700.0 | 6.06× faster |
| integer operator.true divide | 3 elements, int64 | 1,133.2 | 186.3 | 6.08× faster |
| argsort | 3 elements, non-monotonic | 1,260.0 | 207.0 | 6.09× faster |
| deg2rad | 1,024 elements | 2,045.4 | 335.1 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| radians | 1,024 elements | 2,040.2 | 333.8 | 6.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,860.0 | 11,725.0 | 6.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 1,100.0 | 6.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,100.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,050.0 | 11,655.0 | 6.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,080.0 | 1,630.0 | 6.18× faster |
| array | 1,024 elements | 35,518.5 | 5,721.9 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,350.0 | 700.0 | 6.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,170.0 | 510.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,200.0 | 1,800.0 | 6.22× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,195.0 | 510.0 | 6.26× faster |
| array split | 1,024 elements | 6,949.0 | 1,107.0 | 6.28× faster |
| Array method: sum | 3 elements | 681.3 | 108.1 | 6.30× faster |
| ravel multi index | 1,024 elements | 6,099.0 | 966.0 | 6.31× faster |
| around | 3 elements | 1,152.5 | 182.5 | 6.32× faster |
| Output reuse: mean | 512 × 3, float64 | 9,955.0 | 1,560.0 | 6.38× faster |
| split | 1,024 elements | 7,742.0 | 1,210.0 | 6.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,500.0 | 700.0 | 6.43× faster |
| meshgrid | two 3-element vectors | 12,006.0 | 1,866.5 | 6.43× faster |
| zeros like: dtype=float | 512 elements | 1,390.0 | 215.0 | 6.47× faster |
| operator.matmul | 3 elements | 895.5 | 138.5 | 6.47× faster |
| repeat | 1,024 elements | 6,950.0 | 1,074.0 | 6.47× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 200.0 | 6.50× faster |
| Array method: mean | 3 elements | 2,358.0 | 361.5 | 6.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,440.0 | 3,130.0 | 6.53× faster |
| array split | 3 elements | 6,144.0 | 939.5 | 6.54× faster |
| split | 3 elements | 6,545.5 | 999.5 | 6.55× faster |
| Output reuse: amax | 8 × 3, float64 | 2,170.0 | 330.0 | 6.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,345.0 | 10,135.0 | 6.64× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 180.0 | 6.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,610.0 | 990.0 | 6.68× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| Output reuse: amin | 8 × 3, float64 | 2,210.0 | 330.0 | 6.70× faster |
| Array method: all | 3 elements | 1,359.2 | 201.6 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 210.0 | 6.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,700.0 | 2,300.0 | 6.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,390.0 | 930.0 | 6.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| Array method: any | 1,024 elements | 2,559.5 | 368.5 | 6.95× faster |
| nansum | 1,024 elements, finite/NaN | 10,242.0 | 1,474.5 | 6.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,800.0 | 4,000.0 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,320.0 | 470.0 | 7.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,190.0 | 310.0 | 7.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,665.0 | 660.0 | 7.07× faster |
| std | 1,024 elements | 12,360.5 | 1,739.0 | 7.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,480.0 | 2,880.0 | 7.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,700.0 | 4,585.0 | 7.13× faster |
| argwhere | 1,024 elements | 7,354.0 | 1,025.3 | 7.17× faster |
| Arguments: unique options | 512 elements | 33,925.0 | 4,690.0 | 7.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 260.0 | 7.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,280.0 | 450.0 | 7.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,925.0 | 260.0 | 7.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,890.0 | 660.0 | 7.41× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,910.0 | 1,870.0 | 7.44× faster |
| Arguments: interp period | 8 elements | 11,280.0 | 1,510.0 | 7.47× faster |
| ones like | 1,024 elements | 1,743.0 | 233.0 | 7.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,115.0 | 280.0 | 7.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,180.0 | 420.0 | 7.57× faster |
| ones like | 3 elements | 1,408.0 | 185.5 | 7.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,400.0 | 4,000.0 | 7.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,000.0 | 2,100.0 | 7.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,638.0 | 2,701.5 | 7.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,600.0 | 340.0 | 7.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,967.5 | 3,250.5 | 7.68× faster |
| round | 3 elements | 1,094.3 | 142.4 | 7.68× faster |
| inner | 3 elements | 984.5 | 127.5 | 7.72× faster |
| prod | 3 elements | 1,415.5 | 183.0 | 7.73× faster |
| zeros like | 1,024 elements | 1,418.7 | 182.5 | 7.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,985.0 | 640.0 | 7.79× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 250.0 | 7.80× faster |
| Output reuse: sum | 8 × 3, float64 | 2,050.0 | 260.0 | 7.88× faster |
| cumsum | 3 elements | 1,571.0 | 198.5 | 7.91× faster |
| ones | 1,024 elements | 1,605.5 | 202.0 | 7.95× faster |
| ones | 3 elements | 1,132.9 | 141.9 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,760.0 | 220.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.0 | 210.0 | 8.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,455.0 | 180.0 | 8.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,815.0 | 595.0 | 8.09× faster |
| isneginf | 3 elements | 1,315.0 | 161.0 | 8.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,330.0 | 880.0 | 8.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,915.0 | 590.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 600.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| indices | 2 × 2 | 2,788.0 | 332.0 | 8.40× faster |
| random.uniform | 3 elements | 2,054.5 | 243.5 | 8.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| mean | 1,024 elements | 3,408.0 | 388.0 | 8.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,890.0 | 215.0 | 8.79× faster |
| Output reuse: all | 8 × 3, float64 | 2,120.0 | 240.0 | 8.83× faster |
| outer | 3 elements | 2,081.5 | 235.0 | 8.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,415.0 | 610.0 | 8.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,695.0 | 190.0 | 8.92× faster |
| any | 3 elements | 2,153.0 | 239.5 | 8.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 346,820.0 | 38,525.0 | 9.00× faster |
| hstack | 3 elements | 1,735.8 | 191.3 | 9.07× faster |
| clip | 3 elements | 2,127.3 | 234.1 | 9.09× faster |
| linspace | 1,024 elements | 6,602.1 | 723.5 | 9.13× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| linspace: dtype=int64 | 8 samples | 6,815.0 | 730.0 | 9.34× faster |
| 3D vector dot product | pre-existing rows | 761.5 | 81.5 | 9.34× faster |
| diagflat | 32 elements | 4,941.5 | 522.0 | 9.47× faster |
| dot | 3 elements | 773.0 | 81.6 | 9.47× faster |
| zeros like | 3 elements | 1,167.2 | 122.6 | 9.52× faster |
| interp.periodic | 3 elements | 10,995.5 | 1,146.0 | 9.59× faster |
| Output reuse: any | 8 × 3, float64 | 2,215.0 | 230.0 | 9.63× faster |
| unique: return index | 8 elements | 5,690.0 | 590.0 | 9.64× faster |
| ptp | 3 elements | 2,496.0 | 255.0 | 9.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,345.0 | 545.0 | 9.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 300.0 | 9.83× faster |
| 2D vector dot product | pre-existing rows | 804.2 | 81.1 | 9.92× faster |
| amin | 3 elements | 1,355.1 | 135.8 | 9.98× faster |
| tile | 1,024 elements | 3,809.0 | 381.5 | 9.98× faster |
| amax | 3 elements | 1,361.7 | 134.9 | 10.09× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,820.0 | 180.0 | 10.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,050.0 | 400.0 | 10.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 3,050.0 | 300.0 | 10.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,580.0 | 540.0 | 10.33× faster |
| diagflat | 3 elements | 4,445.0 | 418.5 | 10.62× faster |
| linspace: dtype=float64 | 8 samples | 5,990.0 | 560.0 | 10.70× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,180.0 | 1,970.0 | 10.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,555.0 | 1,900.0 | 10.82× faster |
| sum | 3 elements | 1,405.8 | 129.8 | 10.83× faster |
| cumprod | 3 elements | 1,521.2 | 139.7 | 10.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,610.0 | 1,890.0 | 10.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,725.0 | 520.0 | 11.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,590.0 | 4,920.0 | 11.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,165.0 | 4,950.0 | 11.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,235.0 | 200.0 | 11.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,240.0 | 200.0 | 11.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,650.0 | 11.21× faster |
| isposinf | 3 elements | 1,847.5 | 163.5 | 11.30× faster |
| linspace: dtype=bool | 8 samples | 6,490.0 | 570.0 | 11.39× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,675.0 | 5,380.0 | 11.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,100.0 | 1,400.0 | 11.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,725.0 | 4,930.0 | 11.71× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,775.0 | 4,890.0 | 11.81× faster |
| unique: axis=0, return counts | 512 × 2 | 263,265.0 | 22,215.0 | 11.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,035.0 | 5,040.0 | 11.91× faster |
| squared length | 3 elements | 842.4 | 70.3 | 11.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,435.0 | 370.0 | 11.99× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,745.0 | 4,860.0 | 12.09× faster |
| 3D vector squared length | pre-existing rows | 854.7 | 70.7 | 12.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,820.0 | 4,855.0 | 12.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,490.0 | 370.0 | 12.14× faster |
| 2D vector squared length | pre-existing rows | 846.2 | 69.7 | 12.14× faster |
| Output reuse: all | 512 × 3, float64 | 10,210.0 | 840.0 | 12.15× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,650.0 | 215.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| linspace: endpoint=False | 8 samples | 4,720.0 | 380.0 | 12.42× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,370.0 | 270.0 | 12.48× faster |
| unique: axis=0, return index | 512 × 2 | 279,545.0 | 22,185.0 | 12.60× faster |
| nansum | 3 elements, finite/NaN | 4,458.0 | 353.0 | 12.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,825.0 | 1,410.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,950.0 | 1,100.0 | 12.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,445.0 | 270.0 | 12.76× faster |
| mean | 3 elements | 2,794.5 | 218.5 | 12.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,600.0 | 2,000.0 | 12.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,620.0 | 280.0 | 12.93× faster |
| linspace: retstep=True | 8 samples | 5,380.0 | 410.0 | 13.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,950.0 | 2,350.0 | 13.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 298,275.0 | 22,475.0 | 13.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,600.0 | 1,400.0 | 13.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,400.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 1,100.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 1,100.0 | 13.36× faster |
| unravel index | 1,024 elements | 14,739.5 | 1,083.0 | 13.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 400.0 | 13.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 1,000.0 | 14.70× faster |
| any | 1,024 elements | 3,524.5 | 239.5 | 14.72× faster |
| tile | 3 elements | 3,148.5 | 213.0 | 14.78× faster |
| all | 3 elements | 2,133.6 | 141.7 | 15.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,780.0 | 3,800.0 | 15.21× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 57,875.0 | 3,800.0 | 15.23× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,780.0 | 3,730.0 | 15.76× faster |
| distance | 3 elements | 2,185.0 | 138.2 | 15.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,275.0 | 3,720.0 | 15.93× faster |
| linalg.norm | 3 elements | 1,465.2 | 91.4 | 16.03× faster |
| 3D vector length (norm) | pre-existing rows | 1,481.5 | 91.5 | 16.19× faster |
| 2D vector length (norm) | pre-existing rows | 1,469.4 | 90.2 | 16.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,100.0 | 190.0 | 16.32× faster |
| determinant | 3 × 3 | 2,916.6 | 178.2 | 16.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,300.0 | 260.0 | 16.54× faster |
| linalg.det | 3 × 3 | 2,944.9 | 177.7 | 16.57× faster |
| squared distance | 3 elements | 1,446.3 | 87.2 | 16.59× faster |
| 3D vector squared distance | pre-existing rows | 1,457.2 | 87.7 | 16.62× faster |
| 2D vector squared distance | pre-existing rows | 1,459.1 | 85.9 | 16.99× faster |
| 2D vector distance | pre-existing rows | 2,318.8 | 136.2 | 17.02× faster |
| roll | 1,024 elements | 9,471.5 | 556.0 | 17.04× faster |
| random.randint | 3 elements | 4,943.5 | 286.0 | 17.28× faster |
| 3D vector distance | pre-existing rows | 2,395.5 | 138.3 | 17.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,600.0 | 940.0 | 17.66× faster |
| nanmax | 3 elements, finite/NaN | 2,815.5 | 158.5 | 17.76× faster |
| Output reuse: mean | 8 × 3, float64 | 4,670.0 | 260.0 | 17.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 300.0 | 18.00× faster |
| unique: return counts | 8 elements | 10,500.0 | 580.0 | 18.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,715.0 | 200.0 | 18.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,065.0 | 2,920.0 | 18.86× faster |
| roll | 3 elements | 8,441.5 | 441.5 | 19.12× faster |
| nanmin | 3 elements, finite/NaN | 2,956.0 | 154.0 | 19.19× faster |
| argwhere | 3 elements | 2,855.6 | 144.7 | 19.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 700.0 | 19.86× faster |
| Output reuse: var | 8 × 3, float64 | 11,175.0 | 560.0 | 19.96× faster |
| normalize | 3 elements | 2,613.8 | 130.6 | 20.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,200.0 | 700.0 | 20.29× faster |
| 3D vector normalization | pre-existing rows | 2,535.6 | 123.3 | 20.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 700.0 | 20.86× faster |
| 2D vector normalization | pre-existing rows | 2,548.5 | 121.3 | 21.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,980.0 | 520.0 | 21.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 700.0 | 21.14× faster |
| Arguments: unique equal nan | 8 elements | 10,405.0 | 490.0 | 21.23× faster |
| Output reuse: std | 8 × 3, float64 | 11,680.0 | 550.0 | 21.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.0 | 700.0 | 21.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,850.0 | 600.0 | 21.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,170.0 | 890.0 | 21.54× faster |
| linspace | 3 elements | 5,235.9 | 239.8 | 21.83× faster |
| Output reuse: any | 512 × 3, float64 | 9,820.0 | 440.0 | 22.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,870.0 | 2,410.0 | 22.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,295.0 | 2,390.0 | 22.72× faster |
| Arguments: unique options | 8 elements | 19,355.0 | 850.0 | 22.77× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,960.0 | 260.0 | 22.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,100.0 | 700.0 | 23.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,630.0 | 500.0 | 23.26× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,980.0 | 2,380.0 | 23.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,300.0 | 600.0 | 23.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 500.0 | 24.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 500.0 | 24.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,240.0 | 460.0 | 24.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 500.0 | 24.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 500.0 | 24.80× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,765.0 | 450.0 | 26.14× faster |
| Arguments: var correction | 8 × 3, float64 | 10,985.0 | 420.0 | 26.15× faster |
| Array protocol: contains | 3 int64 elements | 1,793.7 | 67.0 | 26.77× faster |
| unique | 3 elements | 7,800.0 | 268.1 | 29.09× faster |
| Arguments: std correction | 8 × 3, float64 | 11,890.0 | 400.0 | 29.73× faster |
| isclose | 3 elements | 14,713.0 | 406.0 | 36.24× faster |
| std | 3 elements | 10,608.5 | 283.0 | 37.49× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,490.0 | 1,040.0 | 42.78× faster |
| unique: axis=0, return index | 8 × 2 | 34,110.0 | 620.0 | 55.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,935.0 | 880.0 | 57.88× faster |
| unique: axis=0, return counts | 8 × 2 | 40,095.0 | 640.0 | 62.65× faster |
| allclose | 3 elements | 16,574.5 | 254.5 | 65.13× faster |
| cross | 3 elements | 17,450.5 | 133.6 | 130.62× faster |
| 3D vector cross product | pre-existing rows | 19,354.0 | 136.4 | 141.89× faster |
| Array protocol: repr | 3 int64 elements | 21,583.0 | 102.9 | 209.75× faster |
| coplanar | 4 points | 23,511.0 | 69.0 | 340.74× faster |
| coplanar | 1,024 points | 1,562,162.5 | 2,063.5 | 757.05× faster |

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
