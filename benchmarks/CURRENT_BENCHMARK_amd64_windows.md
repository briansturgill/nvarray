# nvarray full benchmark (amd64, windows)

**2026-12-16 00:11 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1972/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D prod reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 5,950.0 | 1.17× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,450.0 | 1,660.0 | 1.14× slower |
| not equal **NumPy wins** | 1,024 elements | 702.6 | 796.8 | 1.13× slower |
| less equal **NumPy wins** | 1,024 elements | 697.4 | 780.2 | 1.12× slower |
| greater equal **NumPy wins** | 1,024 elements | 675.9 | 751.3 | 1.11× slower |
| isfinite **NumPy wins** | 1,024 elements | 763.0 | 820.5 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 99.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 98.5 | 1.06× slower |
| greater **NumPy wins** | 1,024 elements | 704.0 | 749.1 | 1.06× slower |
| equal **NumPy wins** | 1,024 elements | 811.3 | 861.3 | 1.06× slower |
| less **NumPy wins** | 1,024 elements | 708.5 | 750.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 97.5 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 4,000.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,105.0 | 19,005.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 97.0 | 1.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,219.5 | 7,449.5 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,600.0 | 1.03× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,700.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.0 | 54.4 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 4,000.0 | 1.03× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 96.6 | 97.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.9 | 54.5 | 1.01× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,655.0 | 21,890.0 | 1.01× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 73,960.0 | 74,595.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,790.0 | 7,810.0 | 1.00× slower |
| Output reuse: logical xor | 512 × 3, float64 | 3,190.0 | 3,185.0 | 1.00× faster |
| arcsin | 1,024 elements | 6,577.5 | 6,529.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 248.5 | 244.6 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,000.0 | 1.02× faster |
| arcsinh | 1,024 elements | 18,077.5 | 17,774.5 | 1.02× faster |
| power | 1,024 elements | 17,972.5 | 17,599.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 9,400.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,295.0 | 10,075.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 9,000.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 16,900.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,700.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,600.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,240.0 | 8,980.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 9,300.0 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 6,400.0 | 6,160.0 | 1.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,420.0 | 74,480.0 | 1.04× faster |
| log2 | 1,024 elements | 8,720.5 | 8,382.0 | 1.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,210.0 | 28,075.0 | 1.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 3,700.0 | 1.04× faster |
| exp | 1,024 elements | 5,390.0 | 5,159.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,990.0 | 13,380.0 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,860.0 | 10,380.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,670.0 | 8,285.0 | 1.05× faster |
| pow | 1,024 elements | 17,941.0 | 17,106.0 | 1.05× faster |
| sinh | 1,024 elements | 8,412.5 | 8,020.5 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,830.0 | 18,890.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,300.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,700.0 | 1.05× faster |
| log1p | 1,024 elements | 7,458.5 | 7,031.5 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,590.0 | 9,020.0 | 1.06× faster |
| arctan2 | 1,024 elements | 13,445.0 | 12,582.5 | 1.07× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,090.0 | 6,630.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,200.0 | 1.07× faster |
| log10 | 1,024 elements | 5,856.5 | 5,470.0 | 1.07× faster |
| Output reuse: cos | 512 × 3, float64 | 4,750.0 | 4,435.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 11,850.0 | 1.07× faster |
| sin out | 512 elements | 3,015.0 | 2,810.0 | 1.07× faster |
| log | 1,024 elements | 5,588.0 | 5,196.5 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 8,900.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 8,600.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,247.0 | 5,763.5 | 1.08× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 910.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 8,750.0 | 8,030.0 | 1.09× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 870.0 | 1.09× faster |
| arccos | 1,024 elements | 6,596.8 | 6,024.2 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,650.0 | 74,430.0 | 1.10× faster |
| cos | 1,024 elements | 4,172.9 | 3,803.0 | 1.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,230.0 | 21,960.0 | 1.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,110.0 | 74,415.0 | 1.10× faster |
| arctan | 1,024 elements | 5,852.5 | 5,304.0 | 1.10× faster |
| Output reuse: power | 512 × 3, float64 | 28,800.0 | 26,095.0 | 1.10× faster |
| logical not | 1,024 elements | 1,177.1 | 1,065.0 | 1.11× faster |
| tan | 1,024 elements | 6,164.2 | 5,574.7 | 1.11× faster |
| divmod | 1,024 elements | 14,612.0 | 13,212.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: tolist | 3 elements | 131.2 | 118.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,949.5 | 71,768.0 | 1.11× faster |
| hypot | 1,024 elements | 5,287.6 | 4,745.7 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 337.2 | 302.4 | 1.12× faster |
| integer divmod | 1,024 elements, int64 | 9,720.2 | 8,703.9 | 1.12× faster |
| operator.divmod | 1,024 elements | 8,960.3 | 8,019.0 | 1.12× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 850.0 | 1.12× faster |
| integer equal | 1,024 elements, int64 | 724.2 | 647.8 | 1.12× faster |
| Array method: tolist | 1,024 elements | 16,801.0 | 14,889.5 | 1.13× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 830.0 | 1.13× faster |
| Output reuse: isinf | 512 × 3, float64 | 830.0 | 730.0 | 1.14× faster |
| floor divide | 1,024 elements | 14,987.0 | 13,141.0 | 1.14× faster |
| sin | 1,024 elements | 4,147.9 | 3,635.6 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 8,750.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,500.0 | 1.14× faster |
| interp | 1,024 elements | 8,848.0 | 7,735.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,968.0 | 59,521.0 | 1.16× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 96,708.0 | 83,120.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 774.0 | 660.8 | 1.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 790.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,731.4 | 2,318.2 | 1.18× faster |
| left shift | 1,024 elements | 1,588.7 | 1,336.2 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,700.0 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 870.9 | 730.5 | 1.19× faster |
| integer less | 1,024 elements, int64 | 790.9 | 661.9 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,560.5 | 47,071.5 | 1.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,400.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 266.5 | 221.0 | 1.21× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,005.0 | 4,975.0 | 1.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,305.0 | 5,205.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 800.9 | 661.1 | 1.21× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,300.0 | 1.21× faster |
| right shift | 1,024 elements | 1,946.3 | 1,603.9 | 1.21× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,770.0 | 5,570.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| logical and | 1,024 elements | 1,530.1 | 1,252.8 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,365.0 | 5,200.0 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,320.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 780.0 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.0 | 18,100.0 | 1.23× faster |
| integer greater | 1,024 elements, int64 | 831.2 | 672.8 | 1.24× faster |
| Output reuse: sin | 512 × 3, float64 | 5,130.0 | 4,140.0 | 1.24× faster |
| linspace: array endpoints, axis=1 | 512 samples | 30,900.0 | 24,830.0 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.0 | 17,900.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 650.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,400.0 | 1.25× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 11,100.0 | 1.25× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 8,300.0 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,300.0 | 18,400.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,700.0 | 1.27× faster |
| random.uniform | 1,024 elements | 9,274.0 | 7,290.5 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,350.0 | 18,350.0 | 1.27× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,600.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,350.0 | 3,400.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,800.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 253.5 | 197.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 3,300.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,750.0 | 17,550.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,895.0 | 12,260.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 7,400.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,890.0 | 12,240.0 | 1.30× faster |
| fmin | 1,024 elements | 859.0 | 661.5 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,400.0 | 18,000.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,650.0 | 17,400.0 | 1.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 770.0 | 590.0 | 1.31× faster |
| vecdot | 1,024 elements | 1,032.0 | 790.5 | 1.31× faster |
| operator.left shift | 1,024 elements | 1,697.5 | 1,297.9 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 161.0 | 123.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 7,100.0 | 1.31× faster |
| integer operator.not equal | 1,024 elements, int64 | 843.3 | 643.7 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 17,800.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,800.0 | 1.32× faster |
| bincount | 1,024 elements | 1,554.0 | 1,179.0 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,100.0 | 1.32× faster |
| operator.right shift | 1,024 elements | 2,040.3 | 1,535.5 | 1.33× faster |
| integer operator.equal | 1,024 elements, int64 | 857.6 | 644.1 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: transpose | 3 elements | 478.5 | 358.0 | 1.34× faster |
| isinf | 1,024 elements | 755.0 | 564.5 | 1.34× faster |
| fmin.different | 1,024 elements | 821.0 | 613.0 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 11,150.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,600.0 | 1.35× faster |
| integer operator.less | 1,024 elements, int64 | 866.6 | 643.1 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,700.0 | 1.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 3,700.0 | 1.35× faster |
| fmax | 1,024 elements | 853.0 | 629.5 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.0 | 530.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,300.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 7,400.0 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| Output reuse: invert | 512 × 3, int64 | 1,220.0 | 890.0 | 1.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 3,450.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 420.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 6,950.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 900.6 | 650.9 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 7,500.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 7,500.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 11,300.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,401.0 | 2,447.5 | 1.39× faster |
| minimum | 1,024 elements | 827.0 | 594.7 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 7,400.0 | 1.39× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,285.0 | 3,075.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 898.9 | 644.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| copysign | 1,024 elements | 2,745.5 | 1,958.0 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 13,500.0 | 1.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 913.0 | 648.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,600.0 | 1.41× faster |
| Array method: reshape | 1,024 elements | 209.7 | 148.4 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,400.0 | 1.42× faster |
| maximum | 1,024 elements | 841.5 | 593.9 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,520.0 | 3,150.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| divide | 1,024 elements | 1,162.9 | 808.3 | 1.44× faster |
| float64 | scalar 3 | 130.5 | 90.5 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.0 | 13,300.0 | 1.44× faster |
| float64 | scalar 1,024 | 131.0 | 90.5 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,100.0 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 11,350.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 13,000.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,500.0 | 1.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 10,500.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| true divide | 1,024 elements | 1,029.6 | 702.0 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,380.0 | 4,330.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,950.0 | 4,700.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,465.0 | 990.0 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 10,300.0 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 7,835.8 | 5,274.7 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,100.0 | 14,200.0 | 1.49× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 10,700.0 | 1.49× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| iterable | 3 elements | 126.5 | 85.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,300.0 | 14,300.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 12,600.0 | 1.49× faster |
| sqrt | 1,024 elements | 1,127.2 | 753.8 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.0 | 13,700.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| fromiter | 1,024 elements | 17,591.0 | 11,666.0 | 1.51× faster |
| power | 3 elements | 474.8 | 314.7 | 1.51× faster |
| operator.floordiv | 1,024 elements | 7,802.3 | 5,162.1 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,700.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| isnan | 1,024 elements | 729.5 | 481.0 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,920.0 | 1,265.0 | 1.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 11,000.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 13,500.0 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 1,200.0 | 790.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,650.0 | 2,400.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 1,880.0 | 1.53× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| iterable | 1,024 elements | 128.5 | 84.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,100.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| pow | 3 elements | 484.1 | 314.7 | 1.54× faster |
| around.decimals | 1,024 elements | 5,665.5 | 3,666.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 9,070.0 | 5,845.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 888.4 | 571.6 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 4,400.0 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,400.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,930.0 | 1,875.0 | 1.56× faster |
| fabs | 3 elements | 422.5 | 270.0 | 1.56× faster |
| trunc | 1,024 elements | 721.5 | 461.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,310.0 | 835.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,550.0 | 2,900.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 1,400.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 870.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 2,069.0 | 1,302.5 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 1,100.0 | 1.59× faster |
| Array method: ravel | 3 elements | 144.6 | 90.7 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 14,300.0 | 1.59× faster |
| Array method: reshape | 3 elements | 209.7 | 131.5 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,630.0 | 1,020.0 | 1.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,775.0 | 2,360.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,500.0 | 1.60× faster |
| Array method: ravel | 1,024 elements | 144.7 | 90.4 | 1.60× faster |
| add | 3 elements | 410.9 | 256.3 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 2,900.0 | 1.60× faster |
| atleast 1d | 1,024 elements | 301.5 | 188.0 | 1.60× faster |
| atleast 1d | 3 elements | 301.0 | 187.5 | 1.61× faster |
| subtract | 3 elements | 423.7 | 263.6 | 1.61× faster |
| multiply | 3 elements | 416.9 | 259.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,350.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,350.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,400.0 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 3,900.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| random.seed | seed value | 1,501.0 | 929.0 | 1.62× faster |
| remainder | 3 elements | 467.1 | 289.0 | 1.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 11,500.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,050.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 269.0 | 166.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 11,400.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| bitwise not | 1,024 elements | 1,039.5 | 639.1 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,300.0 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,655.0 | 1,630.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,250.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,100.0 | 16,000.0 | 1.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 35,260.0 | 21,600.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 12,300.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| random.randint | 1,024 elements | 12,495.0 | 7,635.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,350.0 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,265.0 | 770.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 15,750.0 | 1.64× faster |
| invert | 1,024 elements | 1,014.0 | 616.4 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,000.0 | 16,400.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,800.0 | 16,250.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 2,000.0 | 1.65× faster |
| bitwise invert | 1,024 elements | 1,041.2 | 630.3 | 1.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 11,500.0 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,190.0 | 720.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| logical xor | 1,024 elements | 2,125.6 | 1,284.4 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,540.0 | 930.0 | 1.66× faster |
| bitwise and | 1,024 elements | 1,081.8 | 653.1 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,200.0 | 16,400.0 | 1.66× faster |
| mod | 3 elements | 462.7 | 278.9 | 1.66× faster |
| arange | 1,024 elements | 827.2 | 498.1 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,650.0 | 2,800.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,350.0 | 15,850.0 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,630.0 | 980.0 | 1.66× faster |
| bitwise xor | 1,024 elements | 1,087.0 | 652.7 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,050.0 | 13,800.0 | 1.67× faster |
| rint | 1,024 elements | 872.5 | 521.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,100.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 271.0 | 161.5 | 1.68× faster |
| nvarray | 3 elements | 191.3 | 113.9 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 14,100.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,150.0 | 15,550.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,900.0 | 13,600.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| floor | 1,024 elements | 727.2 | 430.1 | 1.69× faster |
| ceil | 1,024 elements | 717.6 | 424.2 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 11,700.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,600.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 1,050.0 | 620.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.0 | 16,100.0 | 1.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,200.0 | 12,500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 2,800.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,310.0 | 770.0 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 14,400.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 13,650.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| signbit | 1,024 elements | 731.0 | 427.5 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 13,600.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 3,150.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 11,400.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 11,800.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,056.2 | 612.4 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| zeros | 1,024 elements | 338.1 | 195.6 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,700.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,850.0 | 13,200.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,050.0 | 11,000.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 460.0 | 1.74× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,630.0 | 930.0 | 1.75× faster |
| integer operator.invert | 1,024 elements, int64 | 1,079.3 | 615.5 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 13,050.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,870.0 | 1,635.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,310.0 | 1,880.0 | 1.76× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.0 | 14,700.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,200.0 | 4,650.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,650.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,240.8 | 2,404.6 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 959.2 | 542.5 | 1.77× faster |
| frombuffer | 1,024 elements | 285.0 | 161.0 | 1.77× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,700.0 | 960.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 1,630.0 | 920.0 | 1.77× faster |
| logical or | 1,024 elements | 1,564.7 | 883.1 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| frombuffer | 3 elements | 286.0 | 161.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 480.0 | 270.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,200.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| zeros | 3 elements | 190.7 | 106.8 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,300.0 | 1.79× faster |
| flip | 1,024 elements | 489.0 | 273.5 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 950.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 1,130.0 | 630.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,950.0 | 2,200.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,101.8 | 612.8 | 1.80× faster |
| sqrt out | 512 elements | 935.0 | 520.0 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,205.5 | 670.2 | 1.80× faster |
| flip | 3 elements | 479.5 | 266.5 | 1.80× faster |
| subtract | 1,024 elements | 777.0 | 431.8 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,550.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,245.0 | 7,340.0 | 1.80× faster |
| add | 1,024 elements | 771.8 | 427.5 | 1.81× faster |
| negative | 1,024 elements | 687.5 | 380.8 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,564.9 | 1,418.3 | 1.81× faster |
| empty | 3 elements | 189.7 | 104.7 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,085.0 | 17,130.0 | 1.81× faster |
| Output reuse: square | 512 × 3, float64 | 890.0 | 490.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,577.2 | 1,415.6 | 1.82× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| concatenate | 3 elements | 799.5 | 438.5 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 570.0 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| var | 3 elements | 12,268.5 | 6,687.0 | 1.83× faster |
| unique | 1,024 elements | 13,896.0 | 7,564.0 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 435.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 2,800.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| true divide | 3 elements | 418.9 | 227.2 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| Output reuse: isfinite | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| floor divide | 3 elements | 489.2 | 264.1 | 1.85× faster |
| operator.xor | 1,024 elements | 1,175.6 | 634.1 | 1.85× faster |
| size | 1,024 elements | 239.5 | 129.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| fmax | 3 elements | 448.5 | 241.5 | 1.86× faster |
| size | 3 elements | 240.0 | 129.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,116.3 | 3,824.2 | 1.86× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,990.0 | 17,165.0 | 1.86× faster |
| multiply | 1,024 elements | 816.6 | 437.5 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,119.1 | 599.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,800.0 | 1.87× faster |
| absolute | 1,024 elements | 732.5 | 391.4 | 1.87× faster |
| abs | 1,024 elements | 731.7 | 390.8 | 1.87× faster |
| Output reuse: stack | 512 × 3, float64 | 7,800.0 | 4,165.0 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| squeeze | 1 × 3 | 344.5 | 183.5 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,642.3 | 869.8 | 1.89× faster |
| isscalar | 3 elements | 662.0 | 350.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| arcsinh | 3 elements | 442.0 | 234.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 5,450.0 | 1.89× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,720.0 | 910.0 | 1.89× faster |
| fmin | 3 elements | 457.5 | 242.0 | 1.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 23,330.0 | 12,330.0 | 1.89× faster |
| sign | 1,024 elements | 1,546.3 | 816.3 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,800.0 | 1.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,150.0 | 5,350.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,722.5 | 1,433.9 | 1.90× faster |
| integer mod | 1,024 elements, int64 | 7,755.0 | 4,084.2 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,315.0 | 7,010.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 400.0 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 464.5 | 244.4 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 7,752.7 | 4,078.8 | 1.90× faster |
| Output reuse: floor | 512 × 3, float64 | 1,370.0 | 720.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 472.7 | 248.0 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 3,400.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,450.0 | 1.92× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 1,900.0 | 1.92× faster |
| 3D vector addition | pre-existing rows | 464.6 | 241.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,650.0 | 1.92× faster |
| empty like | 3 elements | 334.0 | 173.5 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 420.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| diagonal | 1 × 3 | 792.0 | 409.5 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 3,789.0 | 1,959.0 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,061.0 | 4,163.4 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| equal | 3 elements | 451.1 | 232.6 | 1.94× faster |
| var | 1,024 elements | 15,477.0 | 7,972.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 12,900.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| trunc | 3 elements | 403.0 | 207.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 390.0 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 390.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,245.0 | 14,980.0 | 1.95× faster |
| nvarray | 1,024 elements | 364.0 | 186.3 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| in-place mod | 1,024 elements | 8,800.0 | 4,500.0 | 1.96× faster |
| column stack | 1,024 elements | 3,573.0 | 1,824.5 | 1.96× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,335.0 | 680.0 | 1.96× faster |
| interp.periodic | 1,024 elements | 54,148.0 | 27,554.0 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,750.0 | 890.0 | 1.97× faster |
| normalize | 1,024 elements | 3,401.3 | 1,724.9 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,650.0 | 5,400.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,700.0 | 1.97× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,770.0 | 1,910.0 | 1.97× faster |
| square | 3 elements | 444.5 | 225.0 | 1.98× faster |
| diagonal | 32 × 32 | 811.0 | 410.5 | 1.98× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 486.1 | 245.5 | 1.98× faster |
| divide | 3 elements | 488.3 | 246.1 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,150.0 | 3,600.0 | 1.99× faster |
| 2D vector addition | pre-existing rows | 471.9 | 237.1 | 1.99× faster |
| remainder | 1,024 elements | 14,895.0 | 7,477.2 | 1.99× faster |
| ndim | 1,024 elements | 216.5 | 108.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,240.0 | 620.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 240.0 | 2.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,040.0 | 15,470.0 | 2.01× faster |
| Array method: min | 1,024 elements | 889.1 | 441.5 | 2.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,250.0 | 620.0 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 2,600.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 2,600.0 | 2.02× faster |
| rint | 3 elements | 448.0 | 221.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,450.0 | 2,200.0 | 2.02× faster |
| mod | 1,024 elements | 14,774.0 | 7,302.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 485.2 | 239.7 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.0 | 705.0 | 2.03× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,380.0 | 680.0 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,705.0 | 2,810.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| ndim | 3 elements | 217.5 | 107.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| sinh | 3 elements | 415.0 | 203.0 | 2.04× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,370.0 | 670.0 | 2.04× faster |
| concatenate | 1,024 elements | 1,304.5 | 637.5 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 12,900.0 | 2.05× faster |
| bitwise or | 1,024 elements | 1,091.8 | 533.2 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| isscalar | 1,024 elements | 648.0 | 315.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,390.0 | 1,160.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,745.0 | 11,490.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 5,942.4 | 2,874.2 | 2.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,490.0 | 720.0 | 2.07× faster |
| empty | 1,024 elements | 235.5 | 113.7 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| arctan | 3 elements | 388.0 | 187.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 2,000.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,250.0 | 2.08× faster |
| logical xor | 3 elements | 423.0 | 203.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| fmin.different | 3 elements | 426.0 | 204.0 | 2.09× faster |
| expm1 | 3 elements | 406.5 | 194.5 | 2.09× faster |
| matmul | 1,024 elements | 1,068.4 | 510.3 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 710.0 | 2.10× faster |
| degrees | 3 elements | 369.7 | 176.1 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| log1p | 3 elements | 396.0 | 188.5 | 2.10× faster |
| fromiter | 3 elements | 733.5 | 348.5 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 3,300.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 442.3 | 209.8 | 2.11× faster |
| exp | 3 elements | 426.0 | 202.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Array method: max | 1,024 elements | 975.1 | 461.4 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| rad2deg | 3 elements | 370.5 | 175.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| log2 | 3 elements | 426.0 | 201.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| square | 1,024 elements | 814.5 | 383.5 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 2,000.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,490.0 | 2,580.0 | 2.13× faster |
| logical or | 3 elements | 425.6 | 200.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,600.0 | 9,200.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.0 | 890.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| radians | 3 elements | 369.3 | 172.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,450.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 2,750.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| arcsin | 3 elements | 422.5 | 196.0 | 2.16× faster |
| log | 3 elements | 407.5 | 189.0 | 2.16× faster |
| sqrt out | 8 elements | 410.0 | 190.0 | 2.16× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 190.0 | 2.16× faster |
| Array method: flatten | 3 elements | 274.8 | 127.3 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,800.0 | 8,700.0 | 2.16× faster |
| log10 | 3 elements | 416.0 | 192.5 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,080.0 | 2,350.0 | 2.16× faster |
| array | 3 elements | 402.3 | 186.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| deg2rad | 3 elements | 387.7 | 178.9 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,460.0 | 670.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,500.0 | 2.18× faster |
| copysign | 3 elements | 518.5 | 237.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,350.0 | 2,900.0 | 2.19× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,270.0 | 580.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,400.0 | 12,050.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 431.4 | 196.5 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| argmax | 1,024 elements | 1,242.0 | 564.5 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,950.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,700.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer multiply | 1,024 elements, int64 | 1,120.1 | 505.3 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,110.0 | 13,995.0 | 2.22× faster |
| prod | 1,024 elements | 2,610.5 | 1,174.0 | 2.22× faster |
| not equal | 3 elements | 432.3 | 194.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.0 | 12,200.0 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,600.0 | 2.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 1,155.0 | 2.23× faster |
| cumprod | 1,024 elements | 5,627.4 | 2,515.4 | 2.24× faster |
| atleast 2d | 1,024 elements | 613.5 | 274.0 | 2.24× faster |
| arctan2 | 3 elements | 443.6 | 198.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,150.0 | 12,100.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| atleast 2d | 3 elements | 614.5 | 273.0 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 459.0 | 203.5 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,100.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,950.0 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,490.0 | 660.0 | 2.26× faster |
| integer less equal | 3 elements, int64 | 421.3 | 186.3 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,750.0 | 2,100.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| round.decimals | 1,024 elements | 6,161.0 | 2,718.0 | 2.27× faster |
| integer pow | 1,024 elements, int64 | 2,140.4 | 943.7 | 2.27× faster |
| around.decimals | 3 elements | 3,728.0 | 1,641.0 | 2.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,360.0 | 2.27× faster |
| Array method: copy | 3 elements | 283.8 | 124.9 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 11,700.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 423.2 | 186.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,400.0 | 11,600.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,750.0 | 11,750.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer power | 3 elements, int64 | 406.7 | 178.3 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 461.1 | 202.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| less | 3 elements | 422.3 | 184.1 | 2.29× faster |
| empty like | 1,024 elements | 383.5 | 167.0 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 1,160.0 | 505.0 | 2.30× faster |
| isfinite | 3 elements | 443.5 | 193.0 | 2.30× faster |
| integer less | 3 elements, int64 | 425.2 | 185.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,150.0 | 500.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 409.2 | 177.9 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 330.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 423.1 | 183.5 | 2.31× faster |
| greater equal | 3 elements | 425.1 | 184.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,650.0 | 11,500.0 | 2.32× faster |
| ceil | 3 elements | 363.9 | 156.9 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| where(condition): 1d | 512 elements | 2,230.0 | 960.0 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,850.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,400.0 | 2.33× faster |
| less equal | 3 elements | 425.8 | 182.1 | 2.34× faster |
| isnan | 3 elements | 440.0 | 188.0 | 2.34× faster |
| isinf | 3 elements | 439.0 | 187.5 | 2.34× faster |
| array equal | 1,024 elements | 2,637.5 | 1,123.5 | 2.35× faster |
| integer greater | 3 elements, int64 | 476.5 | 202.6 | 2.35× faster |
| signbit | 3 elements | 437.5 | 186.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,800.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 1,800.0 | 2.36× faster |
| integer mod | 3 elements, int64 | 428.4 | 181.3 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,093.3 | 885.6 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| bitwise or | 3 elements | 424.4 | 179.3 | 2.37× faster |
| integer remainder | 3 elements, int64 | 427.7 | 180.6 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,730.0 | 730.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| dot | 1,024 elements | 897.6 | 377.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,700.0 | 2.38× faster |
| integer add | 3 elements, int64 | 405.2 | 170.0 | 2.38× faster |
| right shift | 3 elements | 429.8 | 180.3 | 2.38× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,170.0 | 490.0 | 2.39× faster |
| bincount | 3 elements | 467.0 | 195.5 | 2.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,675.0 | 700.0 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 472.0 | 197.2 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 15,640.0 | 6,525.0 | 2.40× faster |
| bitwise and | 3 elements | 416.6 | 173.7 | 2.40× faster |
| Array method: astype | 3 elements | 360.8 | 150.4 | 2.40× faster |
| Output reuse: arctan | 512 × 3, float64 | 18,935.0 | 7,890.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| bitwise xor | 3 elements | 416.4 | 173.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,550.0 | 2,300.0 | 2.41× faster |
| minimum | 3 elements | 436.4 | 180.8 | 2.41× faster |
| integer subtract | 3 elements, int64 | 408.8 | 169.2 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| maximum | 3 elements | 434.9 | 179.6 | 2.42× faster |
| left shift | 3 elements | 425.3 | 175.5 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| greater | 3 elements | 440.6 | 180.9 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| floor | 3 elements | 385.9 | 157.9 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 900.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,900.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 349.0 | 142.5 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,750.0 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,950.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: fabs | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| hypot | 3 elements | 417.5 | 168.7 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,273.8 | 916.5 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 270.0 | 2.48× faster |
| Array method: astype | 1,024 elements | 1,065.6 | 429.4 | 2.48× faster |
| logical and | 3 elements | 411.3 | 165.7 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,540.0 | 620.0 | 2.48× faster |
| Array method: copy | 1,024 elements | 503.9 | 202.6 | 2.49× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,335.5 | 536.2 | 2.49× faster |
| Output reuse: amin | 512 × 3, float64 | 15,920.0 | 6,375.0 | 2.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,257.2 | 503.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| integer negative | 1,024 elements, int64 | 695.8 | 278.3 | 2.50× faster |
| integer multiply | 3 elements, int64 | 422.4 | 168.3 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,620.0 | 1,440.0 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 8,300.0 | 3,300.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,550.0 | 2,200.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,500.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,350.0 | 2,500.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,350.0 | 2,500.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 900.0 | 2.56× faster |
| operator.floordiv | 3 elements | 458.8 | 179.3 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,300.0 | 2.57× faster |
| round.decimals | 3 elements | 2,833.5 | 1,104.5 | 2.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,530.0 | 12,643.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,010.0 | 390.0 | 2.59× faster |
| Array method: any | 3 elements | 2,340.0 | 903.0 | 2.59× faster |
| operator.matmul | 1,024 elements | 1,026.0 | 395.5 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| array equiv | 1,024 elements | 3,166.0 | 1,217.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 446.5 | 171.5 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,300.0 | 2,800.0 | 2.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| arccos | 3 elements | 397.5 | 152.1 | 2.61× faster |
| integer divmod | 3 elements, int64 | 1,126.5 | 430.6 | 2.62× faster |
| operator.divmod | 3 elements | 1,144.3 | 437.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 2,000.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| arange | 3 elements | 465.9 | 176.9 | 2.63× faster |
| indices | 32 × 32 | 4,057.5 | 1,540.5 | 2.63× faster |
| nonzero | 3 elements | 641.5 | 243.5 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,800.0 | 2.64× faster |
| result type | 3 elements | 233.2 | 88.3 | 2.64× faster |
| reshape | 1,024 elements | 681.5 | 258.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| sign | 3 elements | 385.5 | 145.5 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| squared length | 1,024 elements | 1,020.8 | 383.3 | 2.66× faster |
| Array method: flatten | 1,024 elements | 516.8 | 193.9 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| bitwise not | 3 elements | 382.2 | 143.3 | 2.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,070.0 | 1,150.0 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 295.0 | 2.68× faster |
| bitwise invert | 3 elements | 383.1 | 142.8 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 20,300.0 | 2.69× faster |
| count nonzero | 3 elements | 340.5 | 126.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,800.0 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 230.0 | 2.70× faster |
| Array protocol: iter | 1,024 int64 elements | 32,582.0 | 12,086.0 | 2.70× faster |
| cos | 3 elements | 382.0 | 141.6 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| broadcast arrays | 3 elements | 1,590.0 | 588.5 | 2.70× faster |
| Output reuse: left shift | 8 × 3, int64 | 865.0 | 320.0 | 2.70× faster |
| tan | 3 elements | 387.4 | 143.2 | 2.71× faster |
| invert | 3 elements | 377.9 | 139.1 | 2.72× faster |
| sin | 3 elements | 379.7 | 139.6 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 3,295.0 | 1,209.0 | 2.73× faster |
| transpose | 16 × 64 | 407.5 | 149.5 | 2.73× faster |
| integer operator.negative | 1,024 elements, int64 | 734.5 | 269.3 | 2.73× faster |
| unravel index | 3 elements | 985.5 | 361.0 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 472.3 | 172.9 | 2.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| where(condition): 2d | 512 × 2 | 7,360.0 | 2,690.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 387.8 | 141.7 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,300.0 | 2.74× faster |
| positive | 3 elements | 378.0 | 137.9 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| shape | 3 elements | 236.5 | 86.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,850.0 | 2.76× faster |
| integer operator.less | 3 elements, int64 | 469.5 | 170.1 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,500.0 | 1,990.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 394.8 | 142.3 | 2.77× faster |
| integer absolute | 3 elements, int64 | 385.4 | 138.9 | 2.77× faster |
| integer operator.greater | 3 elements, int64 | 471.0 | 169.7 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,250.0 | 4,400.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 21,485.0 | 7,715.0 | 2.78× faster |
| transpose | 1 × 3 | 401.5 | 144.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| inner | 1,024 elements | 1,261.0 | 452.0 | 2.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,700.0 | 20,300.0 | 2.79× faster |
| integer abs | 3 elements, int64 | 386.6 | 138.4 | 2.79× faster |
| copy | 3 elements | 899.5 | 322.0 | 2.79× faster |
| operator.xor | 3 elements | 460.8 | 164.8 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,390.8 | 497.3 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 470.5 | 167.9 | 2.80× faster |
| squared distance | 1,024 elements | 2,122.7 | 757.4 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 486.1 | 173.4 | 2.80× faster |
| copy | 1,024 elements | 1,209.5 | 431.0 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 485.1 | 172.8 | 2.81× faster |
| operator.right shift | 3 elements | 463.9 | 165.2 | 2.81× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 420.0 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,300.0 | 2.81× faster |
| shape | 1,024 elements | 236.0 | 83.5 | 2.83× faster |
| integer minimum | 3 elements, int64 | 438.7 | 155.1 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 475.8 | 168.1 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| integer maximum | 3 elements, int64 | 463.2 | 162.9 | 2.84× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 370.0 | 2.86× faster |
| logical not | 3 elements | 389.1 | 135.6 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| operator.left shift | 3 elements | 463.1 | 160.8 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 486.7 | 168.7 | 2.89× faster |
| result type | 1,024 elements | 233.4 | 80.9 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 498.3 | 170.9 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.5 | 163.9 | 2.92× faster |
| integer operator.subtract | 3 elements, int64 | 470.7 | 160.6 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,680.0 | 910.0 | 2.95× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| nanmin | 1,024 elements, finite/NaN | 4,013.5 | 1,356.5 | 2.96× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 1,050.0 | 2.96× faster |
| integer operator.add | 3 elements, int64 | 444.2 | 149.5 | 2.97× faster |
| integer subtract | 1,024 elements, int64 | 1,054.4 | 351.8 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| integer operator.multiply | 3 elements, int64 | 487.0 | 161.3 | 3.02× faster |
| Output reuse: fmin | 8 × 3, float64 | 695.0 | 230.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 4,300.0 | 3.02× faster |
| interp.unordered | 1,024 elements | 45,114.0 | 14,917.5 | 3.02× faster |
| negative | 3 elements | 391.2 | 129.3 | 3.03× faster |
| where | 1,024 elements | 2,215.3 | 731.2 | 3.03× faster |
| reshape | 3 elements | 704.0 | 232.0 | 3.03× faster |
| abs | 3 elements | 406.9 | 133.8 | 3.04× faster |
| 3D vector absolute value | pre-existing rows | 409.8 | 134.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 4,200.0 | 3.05× faster |
| sqrt | 3 elements | 376.7 | 123.5 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| Array method: prod | 3 elements | 782.5 | 255.5 | 3.06× faster |
| absolute | 3 elements | 410.7 | 134.1 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 4,200.0 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 411.4 | 133.9 | 3.07× faster |
| bool | scalar 1,024 | 266.5 | 86.5 | 3.08× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| bool | scalar 3 | 262.5 | 84.5 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,600.0 | 3.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 4,500.0 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,450.0 | 4,000.0 | 3.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,550.0 | 1,140.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,350.0 | 4,600.0 | 3.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,590.0 | 1,470.0 | 3.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,015.0 | 325.0 | 3.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,500.0 | 1,115.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 1,700.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 7,500.0 | 2,380.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,650.0 | 4,000.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,250.0 | 4,500.0 | 3.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 4,100.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,895.0 | 4,620.0 | 3.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 603.5 | 187.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 414.8 | 128.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| integer operator.add | 1,024 elements, int64 | 1,122.1 | 345.2 | 3.25× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,600.0 | 5,100.0 | 3.25× faster |
| integer operator.invert | 3 elements, int64 | 415.8 | 127.6 | 3.26× faster |
| integer operator.positive | 3 elements, int64 | 416.2 | 127.7 | 3.26× faster |
| isneginf | 1,024 elements | 2,821.0 | 865.5 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| integer add | 1,024 elements, int64 | 1,123.6 | 342.9 | 3.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| random.rand | 3 elements | 661.0 | 201.5 | 3.28× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| unique: return counts | 512 elements | 14,465.0 | 4,400.0 | 3.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,750.0 | 2,960.0 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| in-place bitwise xor | 1,024 elements | 1,650.0 | 500.0 | 3.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 645.0 | 3.30× faster |
| 3D vector unary plus | pre-existing rows | 422.2 | 127.8 | 3.30× faster |
| flatnonzero | 3 elements | 1,211.0 | 366.5 | 3.30× faster |
| integer operator.absolute | 3 elements, int64 | 413.3 | 124.8 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,600.0 | 3.31× faster |
| sort | 3 elements, non-monotonic | 1,065.0 | 321.5 | 3.31× faster |
| integer operator.negative | 3 elements, int64 | 425.3 | 128.3 | 3.31× faster |
| Array method: all | 1,024 elements | 2,470.6 | 744.4 | 3.32× faster |
| argmin | 1,024 elements | 1,310.0 | 394.0 | 3.32× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,150.0 | 4,550.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Arguments: index range | 512 × 3, float64 | 29,770.0 | 8,930.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| Output reuse: clip | 8 × 3, float64 | 2,140.0 | 640.0 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,400.0 | 4,900.0 | 3.35× faster |
| array equal | 3 elements | 1,579.5 | 471.5 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,690.0 | 800.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,800.0 | 3.37× faster |
| frombuffer.offset | 3 elements | 605.0 | 179.5 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,950.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,200.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,520.0 | 740.0 | 3.41× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,169.9 | 343.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| eye | 32 × 32 | 1,642.0 | 480.5 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,500.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,500.0 | 3.42× faster |
| linspace: dtype=bool | 512 samples | 8,590.0 | 2,510.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,465.0 | 720.0 | 3.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,715.0 | 1,960.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 4,400.0 | 3.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,990.0 | 870.0 | 3.44× faster |
| take | 1,024 elements | 5,124.5 | 1,489.0 | 3.44× faster |
| Array method: min | 3 elements | 660.1 | 190.7 | 3.46× faster |
| count nonzero | 1,024 elements | 1,148.0 | 331.5 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 4,000.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,700.0 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,250.0 | 3,800.0 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.0 | 4,000.0 | 3.49× faster |
| vstack | 1,024 elements | 3,240.0 | 927.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,008.7 | 287.3 | 3.51× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 205.0 | 3.51× faster |
| diag | 3 elements | 1,472.5 | 419.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,400.0 | 3.52× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.5 | 106.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,600.0 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 9,395.0 | 2,655.0 | 3.54× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,240.0 | 350.0 | 3.54× faster |
| around | 1,024 elements | 1,720.5 | 485.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,600.0 | 4,100.0 | 3.56× faster |
| Arguments: index range | 8 × 3, float64 | 2,390.0 | 670.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| fliplr | 1,024 elements | 437.5 | 122.5 | 3.57× faster |
| linspace: retstep=True | 512 samples | 7,110.0 | 1,990.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,860.0 | 520.0 | 3.58× faster |
| fliplr | 3 elements | 427.5 | 119.5 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,040.0 | 570.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,900.0 | 3.59× faster |
| divmod | 3 elements | 1,231.2 | 342.1 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 490.0 | 3.61× faster |
| array equiv | 3 elements | 2,064.0 | 571.0 | 3.61× faster |
| Array method: max | 3 elements | 738.3 | 203.8 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,750.0 | 3,500.0 | 3.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,580.0 | 2,080.0 | 3.64× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 485.0 | 3.65× faster |
| 2D vector negation | pre-existing rows | 427.9 | 117.2 | 3.65× faster |
| cumsum | 1,024 elements | 4,322.5 | 1,181.5 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| ptp | 1,024 elements | 2,997.0 | 817.0 | 3.67× faster |
| diag | 32 elements | 1,845.5 | 503.0 | 3.67× faster |
| broadcast arrays | 1,024 elements | 1,676.5 | 456.5 | 3.67× faster |
| Array method: sum | 1,024 elements | 952.9 | 259.3 | 3.67× faster |
| 3D vector negation | pre-existing rows | 433.0 | 117.6 | 3.68× faster |
| isclose | 1,024 elements | 22,671.0 | 6,139.0 | 3.69× faster |
| allclose | 1,024 elements | 22,344.5 | 6,032.0 | 3.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| column stack | 3 elements | 2,305.5 | 619.5 | 3.72× faster |
| moveaxis | 1 × 3 | 2,362.5 | 634.0 | 3.73× faster |
| distance | 1,024 elements | 2,898.4 | 777.5 | 3.73× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,245.0 | 600.0 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,002.2 | 267.3 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,009.1 | 268.5 | 3.76× faster |
| linspace: endpoint=False | 512 samples | 6,195.0 | 1,640.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,044.1 | 276.2 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,500.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,975.0 | 1,050.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,032.1 | 272.4 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| isposinf | 1,024 elements | 3,375.0 | 888.5 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,000.0 | 3.80× faster |
| round | 1,024 elements | 1,551.1 | 407.9 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,100.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,850.0 | 3,900.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,025.5 | 269.3 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 5,300.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 994.5 | 260.9 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| amax | 1,024 elements | 1,603.8 | 420.2 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,500.0 | 3.82× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,255.0 | 3,470.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| moveaxis | 16 × 64 | 2,432.5 | 635.0 | 3.83× faster |
| vstack | 3 elements | 2,520.5 | 657.5 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| Array protocol: iter | 3 int64 elements | 617.4 | 160.5 | 3.85× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,235.0 | 1,880.0 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,080.0 | 1,060.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,057.5 | 274.2 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| eye | 2 × 2 | 1,414.0 | 366.5 | 3.86× faster |
| diff | 3 elements | 2,398.5 | 621.0 | 3.86× faster |
| clip | 1,024 elements | 2,803.1 | 723.6 | 3.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,790.0 | 720.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,071.1 | 274.8 | 3.90× faster |
| Output reuse: sum | 512 × 3, float64 | 6,965.0 | 1,780.0 | 3.91× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,750.0 | 5,800.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,051.6 | 267.6 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,028.6 | 261.7 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,665.0 | 1,690.0 | 3.94× faster |
| intp | scalar 3 | 323.5 | 82.0 | 3.95× faster |
| trace | 32 × 32 | 1,392.0 | 351.5 | 3.96× faster |
| Output reuse: take | 512 × 3, float64 | 6,155.0 | 1,550.0 | 3.97× faster |
| unique: return index | 512 elements | 17,065.0 | 4,280.0 | 3.99× faster |
| int64 | scalar 1,024 | 319.0 | 80.0 | 3.99× faster |
| Output reuse: stack | 8 × 3, float64 | 2,755.0 | 690.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,034.9 | 259.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| intp | scalar 1,024 | 318.5 | 79.5 | 4.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,250.0 | 5,800.0 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,063.0 | 264.3 | 4.02× faster |
| amin | 1,024 elements | 1,574.1 | 391.2 | 4.02× faster |
| diff | 1,024 elements | 3,430.5 | 851.5 | 4.03× faster |
| int64 | scalar 3 | 328.5 | 81.5 | 4.03× faster |
| 2D vector dot product | pre-existing rows | 767.0 | 190.0 | 4.04× faster |
| positive | 1,024 elements | 817.9 | 202.2 | 4.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,210.0 | 1,040.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| identity | 2 × 2 | 1,639.5 | 403.5 | 4.06× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,930.0 | 720.0 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,081.3 | 265.7 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 410.0 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 650.0 | 4.08× faster |
| cross | 1,024 × 3 | 27,049.5 | 6,629.7 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,700.0 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,132.2 | 276.9 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,450.0 | 5,000.0 | 4.09× faster |
| 3D vector dot product | pre-existing rows | 772.3 | 188.8 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 882.3 | 215.5 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 3,100.0 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,120.8 | 273.5 | 4.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 753.3 | 181.8 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 5,200.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: searchsorted right | 8 elements | 1,190.0 | 285.0 | 4.18× faster |
| Arguments: take clip | 512 × 3, float64 | 6,305.0 | 1,510.0 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,150.0 | 1,230.0 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,410.0 | 1,050.0 | 4.20× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.0 | 250.0 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| identity | 32 × 32 | 2,206.0 | 520.0 | 4.24× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,445.0 | 340.0 | 4.25× faster |
| trace | 1 × 3 | 1,355.5 | 318.0 | 4.26× faster |
| ravel multi index | 3 elements | 1,241.0 | 290.0 | 4.28× faster |
| ix  | 1,024 elements | 2,189.0 | 511.4 | 4.28× faster |
| take | 3 elements | 1,195.5 | 279.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,900.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 2,356.6 | 549.3 | 4.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,710.0 | 860.0 | 4.31× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 6,000.0 | 4.32× faster |
| rollaxis | 16 × 64 | 751.5 | 174.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 773.8 | 178.0 | 4.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,295.0 | 1,215.0 | 4.36× faster |
| rollaxis | 1 × 3 | 767.5 | 176.0 | 4.36× faster |
| expand dims | 3 elements | 1,467.5 | 336.0 | 4.37× faster |
| searchsorted | 1,024 elements | 15,225.5 | 3,486.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 875.0 | 200.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,505.0 | 1,480.0 | 4.40× faster |
| rad2deg | 1,024 elements | 1,996.0 | 453.7 | 4.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 816.2 | 184.3 | 4.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,510.0 | 2,140.0 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,920.0 | 1,780.0 | 4.45× faster |
| determinant | 32 × 32 | 10,457.0 | 2,347.5 | 4.45× faster |
| degrees | 1,024 elements | 1,994.7 | 447.4 | 4.46× faster |
| ix  | 3 elements | 2,211.0 | 495.4 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,215.0 | 1,610.0 | 4.48× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,510.0 | 560.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,890.0 | 420.0 | 4.50× faster |
| integer positive | 1,024 elements, int64 | 931.4 | 206.9 | 4.50× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.0 | 410.0 | 4.54× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,360.0 | 740.0 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,385.0 | 520.0 | 4.59× faster |
| integer divide | 3 elements, int64 | 962.6 | 209.4 | 4.60× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 827.6 | 179.6 | 4.61× faster |
| integer true divide | 3 elements, int64 | 965.4 | 209.2 | 4.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 5,200.0 | 4.62× faster |
| meshgrid | two 32-element vectors | 14,838.5 | 3,212.0 | 4.62× faster |
| full like | 3 elements | 1,175.5 | 254.0 | 4.63× faster |
| linalg.det | 32 × 32 | 10,739.0 | 2,317.8 | 4.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 841.2 | 180.1 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,690.0 | 790.0 | 4.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,765.0 | 1,660.0 | 4.68× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| stack | 1,024 elements | 3,836.9 | 816.7 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 852.9 | 180.8 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,700.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,200.0 | 4,700.0 | 4.72× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,880.0 | 2,090.0 | 4.73× faster |
| 3D vector subtraction | existing row, tuple as right operand | 878.7 | 185.7 | 4.73× faster |
| matmul | 3 elements | 870.7 | 183.8 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 829.1 | 174.3 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 3D vector addition | existing row, tuple as right operand | 871.3 | 182.4 | 4.78× faster |
| broadcast shapes | 3 elements | 1,430.0 | 298.5 | 4.79× faster |
| all | 1,024 elements | 3,378.3 | 701.4 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,200.0 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 892.9 | 183.3 | 4.87× faster |
| broadcast shapes | 1,024 elements | 1,450.0 | 297.5 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 951.8 | 194.5 | 4.89× faster |
| interp | 3 elements | 1,144.0 | 233.5 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 895.6 | 182.5 | 4.91× faster |
| full | 3 elements | 930.0 | 189.5 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 872.4 | 177.5 | 4.91× faster |
| expand dims | 1,024 elements | 1,517.0 | 308.5 | 4.92× faster |
| interp.unordered | 3 elements | 1,162.5 | 236.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D vector addition | existing row, tuple as right operand | 881.5 | 178.8 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 645.0 | 4.95× faster |
| full like | 1,024 elements | 1,522.5 | 307.5 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,400.0 | 4.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,380.0 | 680.0 | 4.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,735.0 | 750.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,050.0 | 410.0 | 5.00× faster |
| flatnonzero | 1,024 elements | 5,472.0 | 1,090.5 | 5.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,850.0 | 2,160.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,150.0 | 4,000.0 | 5.04× faster |
| vecdot | 3 elements | 851.5 | 169.0 | 5.04× faster |
| nonzero | 1,024 elements | 5,069.5 | 1,005.5 | 5.04× faster |
| Output reuse: var | 512 × 3, float64 | 28,735.0 | 5,690.0 | 5.05× faster |
| Output reuse: std | 512 × 3, float64 | 30,045.0 | 5,930.0 | 5.07× faster |
| outer | 1,024 elements | 15,619.5 | 3,064.0 | 5.10× faster |
| stack | 3 elements | 2,884.8 | 565.6 | 5.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.0 | 430.0 | 5.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,200.0 | 5.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,215.0 | 430.0 | 5.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,935.0 | 5,810.0 | 5.15× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 4,500.0 | 5.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,045.0 | 5,820.0 | 5.16× faster |
| where | 3 elements | 956.1 | 185.2 | 5.16× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,150.0 | 5,645.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,875.0 | 750.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| full | 1,024 elements | 1,230.5 | 238.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,100.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 950.9 | 183.2 | 5.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,150.0 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 29,020.0 | 5,570.0 | 5.21× faster |
| Array protocol: repr | 1,024 int64 elements | 32,772.5 | 6,255.6 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,600.0 | 4,500.0 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,600.0 | 4,500.0 | 5.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| searchsorted | 3 elements | 1,084.0 | 205.0 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,490.0 | 660.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,945.0 | 5,450.0 | 5.31× faster |
| Arguments: std correction | 512 × 3, float64 | 30,050.0 | 5,655.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| hstack | 1,024 elements | 2,443.8 | 455.7 | 5.36× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,615.0 | 1,790.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,054.7 | 195.4 | 5.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 200.0 | 5.40× faster |
| integer operator.matmul | 3 elements, int64 | 904.1 | 166.3 | 5.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,980.0 | 730.0 | 5.45× faster |
| fabs | 1,024 elements | 2,706.0 | 495.5 | 5.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1,033.0 | 188.3 | 5.49× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,525.0 | 460.0 | 5.49× faster |
| 2D vector subtraction | existing row, tuple as left operand | 997.0 | 181.5 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: unique equal nan | 512 elements | 14,755.0 | 2,680.0 | 5.51× faster |
| Array method: mean | 1,024 elements | 3,125.5 | 564.5 | 5.54× faster |
| zeros like: dtype=bool | 512 elements | 1,495.0 | 270.0 | 5.54× faster |
| Output reuse: prod | 512 × 3, float64 | 6,330.0 | 1,140.0 | 5.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 750.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,250.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,820.0 | 850.0 | 5.67× faster |
| argmin | 3 elements | 1,039.5 | 183.0 | 5.68× faster |
| array split | 1,024 elements | 7,236.5 | 1,273.0 | 5.68× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| argsort | 3 elements, non-monotonic | 1,988.0 | 346.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| sum | 1,024 elements | 1,690.7 | 293.3 | 5.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,050.0 | 700.0 | 5.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D vector cross product | pre-existing rows | 479.1 | 82.1 | 5.84× faster |
| zeros like: dtype=bool | 8 elements | 1,410.0 | 240.0 | 5.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,345.0 | 3,280.0 | 5.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,010.0 | 510.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,030.0 | 12,430.0 | 6.04× faster |
| around | 3 elements | 1,204.5 | 199.5 | 6.04× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,570.0 | 260.0 | 6.04× faster |
| zeros like: dtype=int | 8 elements | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,245.0 | 1,030.0 | 6.06× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,280.0 | 2,020.0 | 6.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,170.0 | 12,300.0 | 6.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,400.0 | 1,700.0 | 6.12× faster |
| Array method: sum | 3 elements | 646.6 | 105.4 | 6.13× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,560.0 | 1,065.0 | 6.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,075.0 | 820.0 | 6.19× faster |
| meshgrid | two 3-element vectors | 12,328.5 | 1,987.5 | 6.20× faster |
| repeat | 3 elements | 1,162.5 | 187.0 | 6.22× faster |
| ravel multi index | 1,024 elements | 6,789.5 | 1,085.0 | 6.26× faster |
| array | 1,024 elements | 36,231.0 | 5,784.2 | 6.26× faster |
| zeros like: dtype=int | 512 elements | 1,630.0 | 260.0 | 6.27× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,220.0 | 1,140.0 | 6.33× faster |
| Output reuse: mean | 512 × 3, float64 | 10,545.0 | 1,665.0 | 6.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,845.0 | 10,990.0 | 6.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,245.0 | 10,580.0 | 6.36× faster |
| split | 1,024 elements | 7,564.5 | 1,189.0 | 6.36× faster |
| argmax | 3 elements | 1,127.0 | 176.5 | 6.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,330.0 | 520.0 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 1,410.0 | 220.0 | 6.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,395.0 | 3,020.0 | 6.42× faster |
| radians | 1,024 elements | 2,002.3 | 309.9 | 6.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 2,210.0 | 340.0 | 6.50× faster |
| Array method: all | 3 elements | 1,301.8 | 199.9 | 6.51× faster |
| Output reuse: amax | 8 × 3, float64 | 2,240.0 | 340.0 | 6.59× faster |
| zeros like: dtype=float | 512 elements | 1,650.0 | 250.0 | 6.60× faster |
| broadcast to | 1,024 elements | 3,862.0 | 583.0 | 6.62× faster |
| repeat | 1,024 elements | 10,173.0 | 1,519.0 | 6.70× faster |
| array split | 3 elements | 6,256.5 | 933.5 | 6.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,160.0 | 470.0 | 6.72× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,110.0 | 460.0 | 6.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,400.0 | 3,600.0 | 6.78× faster |
| operator.matmul | 3 elements | 947.0 | 138.0 | 6.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 2,300.0 | 6.87× faster |
| broadcast to | 3 elements | 4,851.0 | 705.0 | 6.88× faster |
| nansum | 1,024 elements, finite/NaN | 10,267.5 | 1,481.0 | 6.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| deg2rad | 1,024 elements | 2,142.0 | 304.8 | 7.03× faster |
| Array method: mean | 3 elements | 2,707.5 | 384.5 | 7.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,280.0 | 890.0 | 7.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,095.0 | 4,790.0 | 7.12× faster |
| std | 1,024 elements | 14,604.0 | 2,051.0 | 7.12× faster |
| Arguments: unique options | 512 elements | 34,050.0 | 4,775.0 | 7.13× faster |
| Output reuse: radians | 512 × 3, float64 | 3,790.0 | 530.0 | 7.15× faster |
| argwhere | 1,024 elements | 7,559.9 | 1,046.5 | 7.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,900.0 | 2,200.0 | 7.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,910.0 | 955.0 | 7.24× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,960.0 | 270.0 | 7.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,965.0 | 270.0 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| zeros like | 1,024 elements | 1,277.9 | 173.6 | 7.36× faster |
| ones like | 1,024 elements | 1,741.0 | 235.0 | 7.41× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 190.0 | 7.42× faster |
| ones | 1,024 elements | 1,341.3 | 179.9 | 7.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,010.0 | 670.0 | 7.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,975.0 | 660.0 | 7.54× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 270.0 | 7.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,923.5 | 3,690.5 | 7.57× faster |
| ones like | 3 elements | 1,396.0 | 184.5 | 7.57× faster |
| prod | 3 elements | 1,387.0 | 183.0 | 7.58× faster |
| round | 3 elements | 1,053.1 | 138.6 | 7.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,700.0 | 3,600.0 | 7.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,160.0 | 280.0 | 7.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,280.0 | 420.0 | 7.81× faster |
| isneginf | 3 elements | 1,529.0 | 194.0 | 7.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,970.0 | 630.0 | 7.89× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,070.0 | 260.0 | 7.96× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,920.0 | 240.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 11,130.0 | 1,390.0 | 8.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,000.0 | 620.0 | 8.06× faster |
| inner | 3 elements | 1,124.0 | 139.0 | 8.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 321,075.0 | 39,635.0 | 8.10× faster |
| cumsum | 3 elements | 1,640.0 | 201.5 | 8.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 29,469.5 | 3,584.0 | 8.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,860.0 | 590.0 | 8.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,070.0 | 250.0 | 8.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,650.0 | 440.0 | 8.30× faster |
| random.uniform | 3 elements | 2,095.5 | 251.5 | 8.33× faster |
| tile | 1,024 elements | 4,148.0 | 495.5 | 8.37× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,540.0 | 900.0 | 8.38× faster |
| ones | 3 elements | 1,015.5 | 119.0 | 8.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| Output reuse: all | 8 × 3, float64 | 2,150.0 | 250.0 | 8.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,350.0 | 500.0 | 8.70× faster |
| zeros like | 3 elements | 1,119.4 | 127.9 | 8.75× faster |
| clip | 3 elements | 2,115.1 | 239.6 | 8.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,595.0 | 630.0 | 8.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,780.0 | 200.0 | 8.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,695.0 | 190.0 | 8.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| any | 3 elements | 2,194.0 | 243.0 | 9.03× faster |
| mean | 1,024 elements | 3,507.0 | 388.0 | 9.04× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,995.0 | 220.0 | 9.07× faster |
| indices | 2 × 2 | 2,953.0 | 324.0 | 9.11× faster |
| hstack | 3 elements | 1,785.5 | 195.2 | 9.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 300.0 | 9.17× faster |
| dot | 3 elements | 770.8 | 83.4 | 9.24× faster |
| linspace | 1,024 elements | 6,746.6 | 728.7 | 9.26× faster |
| Output reuse: any | 8 × 3, float64 | 2,230.0 | 240.0 | 9.29× faster |
| interp.periodic | 3 elements | 12,226.0 | 1,312.0 | 9.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| outer | 3 elements | 2,388.5 | 255.5 | 9.35× faster |
| ptp | 3 elements | 2,463.0 | 261.0 | 9.44× faster |
| unique: return index | 8 elements | 5,865.0 | 620.0 | 9.46× faster |
| diagflat | 32 elements | 5,754.5 | 602.5 | 9.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,306.2 | 134.7 | 9.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,640.0 | 580.0 | 9.72× faster |
| linspace: dtype=int64 | 8 samples | 7,700.0 | 780.0 | 9.87× faster |
| Array method: any | 1,024 elements | 4,072.0 | 410.5 | 9.92× faster |
| amax | 3 elements | 1,341.8 | 134.8 | 9.95× faster |
| unique: axis=0, return counts | 512 × 2 | 250,015.0 | 25,075.0 | 9.97× faster |
| unique: axis=0, return index | 512 × 2 | 246,585.0 | 24,720.0 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 9,625.0 | 950.0 | 10.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,470.0 | 240.0 | 10.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,560.0 | 540.0 | 10.30× faster |
| split | 3 elements | 10,301.0 | 996.5 | 10.34× faster |
| sum | 3 elements | 1,339.7 | 129.4 | 10.35× faster |
| linspace: dtype=float64 | 8 samples | 6,630.0 | 640.0 | 10.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,950.0 | 2,280.0 | 10.50× faster |
| diagflat | 3 elements | 5,109.0 | 485.0 | 10.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,970.0 | 2,370.0 | 10.54× faster |
| cumprod | 3 elements | 1,553.9 | 147.1 | 10.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 23,975.0 | 2,265.0 | 10.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,600.0 | 10.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,370.0 | 220.0 | 10.77× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,140.0 | 5,180.0 | 10.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,680.0 | 520.0 | 10.92× faster |
| tile | 3 elements | 3,663.5 | 334.5 | 10.95× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,940.0 | 5,145.0 | 11.07× faster |
| isposinf | 3 elements | 1,998.5 | 179.5 | 11.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,500.0 | 11.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,910.0 | 5,260.0 | 11.39× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,940.0 | 5,260.0 | 11.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,760.0 | 5,390.0 | 11.46× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,090.0 | 440.0 | 11.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,155.0 | 440.0 | 11.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,290.0 | 1,790.0 | 11.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,015.0 | 5,040.0 | 11.91× faster |
| 3D vector squared length | pre-existing rows | 844.7 | 70.8 | 11.93× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 291,600.0 | 24,435.0 | 11.93× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,990.0 | 250.0 | 11.96× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,470.0 | 290.0 | 11.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,400.0 | 5,045.0 | 11.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,535.0 | 5,100.0 | 12.07× faster |
| nanmax | 3 elements, finite/NaN | 2,934.0 | 242.5 | 12.10× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,390.0 | 280.0 | 12.11× faster |
| linspace: dtype=bool | 8 samples | 7,180.0 | 590.0 | 12.17× faster |
| linspace: endpoint=False | 8 samples | 5,130.0 | 420.0 | 12.21× faster |
| 2D vector squared length | pre-existing rows | 855.2 | 68.5 | 12.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,000.0 | 2,000.0 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| nansum | 3 elements, finite/NaN | 4,488.0 | 351.0 | 12.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,300.0 | 13.08× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,500.0 | 2,100.0 | 13.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,350.0 | 1,300.0 | 13.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| linspace: retstep=True | 8 samples | 6,165.0 | 455.0 | 13.55× faster |
| mean | 3 elements | 2,952.5 | 217.0 | 13.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 1,100.0 | 13.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 1,000.0 | 13.80× faster |
| unravel index | 1,024 elements | 17,142.0 | 1,228.0 | 13.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,500.0 | 1,100.0 | 14.09× faster |
| squared length | 3 elements | 1,060.9 | 74.1 | 14.32× faster |
| all | 3 elements | 2,053.5 | 143.2 | 14.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,735.0 | 260.0 | 14.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,050.0 | 14.48× faster |
| any | 1,024 elements | 3,535.0 | 243.5 | 14.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,530.0 | 4,020.0 | 15.06× faster |
| squared distance | 3 elements | 1,448.2 | 96.0 | 15.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,030.0 | 4,010.0 | 15.22× faster |
| 2D vector length (norm) | pre-existing rows | 1,467.1 | 95.6 | 15.35× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,420.0 | 3,920.0 | 15.41× faster |
| 3D vector distance | pre-existing rows | 2,154.0 | 138.4 | 15.56× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,100.0 | 3,890.0 | 15.71× faster |
| linalg.norm | 3 elements | 1,486.3 | 93.7 | 15.86× faster |
| distance | 3 elements | 2,206.6 | 138.6 | 15.92× faster |
| 2D vector distance | pre-existing rows | 2,183.3 | 136.1 | 16.04× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,380.0 | 210.0 | 16.10× faster |
| 3D vector length (norm) | pre-existing rows | 1,518.8 | 94.1 | 16.14× faster |
| determinant | 3 × 3 | 2,864.4 | 174.4 | 16.42× faster |
| 3D vector squared distance | pre-existing rows | 1,465.7 | 88.7 | 16.52× faster |
| argwhere | 3 elements | 2,523.5 | 152.1 | 16.59× faster |
| linalg.det | 3 × 3 | 2,895.3 | 173.9 | 16.65× faster |
| Output reuse: mean | 8 × 3, float64 | 4,665.0 | 280.0 | 16.66× faster |
| 2D vector squared distance | pre-existing rows | 1,457.8 | 86.8 | 16.79× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,365.0 | 1,070.0 | 17.16× faster |
| random.randint | 3 elements | 5,147.0 | 295.0 | 17.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| roll | 1,024 elements | 9,692.0 | 539.0 | 17.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,450.0 | 800.0 | 18.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,550.0 | 800.0 | 18.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| Output reuse: var | 8 × 3, float64 | 10,795.0 | 580.0 | 18.61× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,290.0 | 230.0 | 18.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,550.0 | 240.0 | 18.96× faster |
| nanmin | 3 elements, finite/NaN | 3,134.0 | 164.5 | 19.05× faster |
| roll | 3 elements | 8,473.5 | 442.0 | 19.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 800.0 | 19.25× faster |
| normalize | 3 elements | 2,474.3 | 127.1 | 19.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,615.0 | 2,880.0 | 19.66× faster |
| Output reuse: any | 512 × 3, float64 | 9,330.0 | 470.0 | 19.85× faster |
| unique: return counts | 8 elements | 10,930.0 | 550.0 | 19.87× faster |
| Output reuse: std | 8 × 3, float64 | 11,415.0 | 570.0 | 20.03× faster |
| 3D vector normalization | pre-existing rows | 2,551.4 | 127.1 | 20.07× faster |
| 2D vector normalization | pre-existing rows | 2,528.2 | 125.0 | 20.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,550.0 | 750.0 | 20.73× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,720.0 | 270.0 | 21.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 700.0 | 21.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,060.0 | 2,590.0 | 21.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,330.0 | 2,550.0 | 21.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| linspace | 3 elements | 5,455.4 | 241.1 | 22.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,145.0 | 490.0 | 22.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,360.0 | 880.0 | 23.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,090.0 | 2,510.0 | 23.14× faster |
| Arguments: unique equal nan | 8 elements | 10,255.0 | 440.0 | 23.31× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,400.0 | 600.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,450.0 | 600.0 | 24.08× faster |
| Arguments: var correction | 8 × 3, float64 | 11,010.0 | 450.0 | 24.47× faster |
| Arguments: unique options | 8 elements | 18,975.0 | 770.0 | 24.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,785.6 | 70.1 | 25.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,890.0 | 420.0 | 25.93× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,005.0 | 460.0 | 26.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,690.0 | 420.0 | 27.83× faster |
| Arguments: std correction | 8 × 3, float64 | 11,450.0 | 410.0 | 27.93× faster |
| unique | 3 elements | 7,800.0 | 262.4 | 29.73× faster |
| isclose | 3 elements | 17,366.0 | 473.5 | 36.68× faster |
| std | 3 elements | 12,139.5 | 326.0 | 37.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,655.0 | 950.0 | 47.01× faster |
| unique: axis=0, return index | 8 × 2 | 35,060.0 | 640.0 | 54.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 60,825.0 | 1,060.0 | 57.38× faster |
| allclose | 3 elements | 16,711.0 | 265.0 | 63.06× faster |
| unique: axis=0, return counts | 8 × 2 | 40,565.0 | 640.0 | 63.38× faster |
| cross | 3 elements | 17,787.5 | 136.9 | 129.93× faster |
| 3D vector cross product | pre-existing rows | 18,290.0 | 137.1 | 133.41× faster |
| Array protocol: repr | 3 int64 elements | 21,999.0 | 106.3 | 206.95× faster |
| coplanar | 4 points | 23,988.0 | 69.5 | 345.15× faster |
| coplanar | 1,024 points | 1,574,476.0 | 2,625.5 | 599.69× faster |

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
