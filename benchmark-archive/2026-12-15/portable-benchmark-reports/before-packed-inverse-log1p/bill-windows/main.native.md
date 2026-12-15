# nvarray full benchmark (amd64, windows)

**2026-12-14 16:46 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1966/1997**
Median nvarray vs NumPy: **2.59× faster** · Average nvarray vs NumPy: **4.63× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,430.0 | 1,835.0 | 1.28× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 4,000.0 | 1.18× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 6,290.0 | 7,360.0 | 1.17× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 28,365.0 | 32,450.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,395.0 | 24,775.0 | 1.11× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 4,300.0 | 1.10× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 22,697.0 | 24,749.5 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 1,011.5 | 1,101.1 | 1.09× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,890.0 | 11,815.0 | 1.08× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,930.0 | 20,375.0 | 1.08× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 24,150.0 | 25,970.0 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 1,008.8 | 1,076.9 | 1.07× slower |
| isfinite **NumPy wins** | 1,024 elements | 764.5 | 814.5 | 1.07× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,850.0 | 4,100.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 4,450.0 | 1.06× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,750.0 | 8,180.0 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,600.0 | 14,200.0 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 76,000.0 | 78,885.0 | 1.04× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,030.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 96.5 | 99.0 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,700.0 | 9,925.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 29,485.0 | 29,945.0 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 770.0 | 780.0 | 1.01× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,520.0 | 7,617.0 | 1.01× slower |
| log2 **NumPy wins** | 1,024 elements | 9,944.5 | 10,065.0 | 1.01× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 77,925.0 | 78,805.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 97.5 | 98.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 98.5 | 99.5 | 1.01× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,140.0 | 8,210.0 | 1.01× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,960.0 | 4,990.0 | 1.01× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,950.0 | 14,000.0 | 1.00× slower |
| arcsinh | 1,024 elements | 20,546.0 | 20,479.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.1 | 52.9 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,700.0 | 20,600.0 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 14,400.0 | 14,300.0 | 1.01× faster |
| log1p | 1,024 elements | 7,726.0 | 7,659.5 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 10,100.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,100.0 | 10,000.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,590.0 | 9,485.0 | 1.01× faster |
| pow | 1,024 elements | 17,524.5 | 17,269.5 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,440.0 | 3,380.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,120.0 | 12,875.0 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 7,020.0 | 6,880.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 4,100.0 | 1.02× faster |
| ascontiguousarray | 3 elements | 100.5 | 98.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 3,900.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 19,400.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,195.0 | 9,920.0 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 54.5 | 53.0 | 1.03× faster |
| exp | 1,024 elements | 5,836.0 | 5,672.5 | 1.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,400.0 | 1.03× faster |
| power | 1,024 elements | 17,888.5 | 17,282.5 | 1.04× faster |
| log | 1,024 elements | 6,060.5 | 5,838.5 | 1.04× faster |
| equal | 1,024 elements | 704.1 | 676.9 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 9,800.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 9,700.0 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,000.0 | 8,640.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 99.3 | 95.3 | 1.04× faster |
| greater | 1,024 elements | 697.6 | 669.4 | 1.04× faster |
| Array method: tolist | 3 elements | 134.5 | 129.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 336.1 | 322.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| less equal | 1,024 elements | 698.2 | 665.4 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,840.0 | 19,845.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,340.0 | 5,085.0 | 1.05× faster |
| arcsin | 1,024 elements | 7,238.0 | 6,892.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 9,800.0 | 1.05× faster |
| sin out | 512 elements | 3,230.0 | 3,070.0 | 1.05× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 930.0 | 1.05× faster |
| less | 1,024 elements | 709.2 | 672.7 | 1.05× faster |
| arctan2 | 1,024 elements | 13,588.0 | 12,876.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,200.0 | 10,600.0 | 1.06× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,385.0 | 78,770.0 | 1.06× faster |
| log10 | 1,024 elements | 6,304.5 | 5,952.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 263.2 | 247.5 | 1.06× faster |
| not equal | 1,024 elements | 704.1 | 661.4 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| bincount | 1,024 elements | 1,614.0 | 1,512.5 | 1.07× faster |
| greater equal | 1,024 elements | 704.8 | 659.2 | 1.07× faster |
| integer equal | 1,024 elements, int64 | 729.0 | 679.0 | 1.07× faster |
| Output reuse: less | 512 × 3, float64 | 990.0 | 920.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,900.0 | 1.08× faster |
| sinh | 1,024 elements | 9,305.5 | 8,634.0 | 1.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,800.0 | 1.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 85,170.0 | 78,575.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,872.5 | 6,337.5 | 1.08× faster |
| tan | 1,024 elements | 6,322.2 | 5,818.0 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,740.0 | 8,015.0 | 1.09× faster |
| logical not | 1,024 elements | 1,186.4 | 1,087.1 | 1.09× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 650.0 | 1.09× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,130.0 | 7,440.0 | 1.09× faster |
| divmod | 1,024 elements | 14,119.0 | 12,868.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,900.0 | 1.10× faster |
| arccos | 1,024 elements | 6,687.3 | 6,058.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 17,203.0 | 15,536.5 | 1.11× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 650.0 | 1.11× faster |
| hypot | 1,024 elements | 5,345.8 | 4,817.8 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 10,700.0 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,970.5 | 25,121.0 | 1.11× faster |
| integer divmod | 1,024 elements, int64 | 9,049.1 | 8,124.4 | 1.11× faster |
| cos | 1,024 elements | 4,262.1 | 3,785.2 | 1.13× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,010.0 | 895.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| operator.divmod | 1,024 elements | 9,283.8 | 8,154.4 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,785.0 | 1,560.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 81,745.0 | 71,069.5 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 95,239.5 | 82,426.5 | 1.16× faster |
| interp | 1,024 elements | 8,743.0 | 7,512.0 | 1.16× faster |
| right shift | 1,024 elements | 1,919.4 | 1,649.0 | 1.16× faster |
| vecdot | 1,024 elements | 1,025.5 | 880.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,024.5 | 2,596.5 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 772.1 | 662.1 | 1.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 980.0 | 840.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,315.0 | 62,423.5 | 1.17× faster |
| left shift | 1,024 elements | 1,617.4 | 1,373.8 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 840.0 | 1.18× faster |
| Output reuse: sign | 512 × 3, float64 | 1,630.0 | 1,380.0 | 1.18× faster |
| integer less | 1,024 elements, int64 | 781.5 | 661.4 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 9,300.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 4,200.0 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 786.6 | 660.6 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,095.5 | 49,590.5 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 790.6 | 662.7 | 1.19× faster |
| integer less equal | 1,024 elements, int64 | 794.3 | 660.1 | 1.20× faster |
| logical and | 1,024 elements | 1,544.9 | 1,283.1 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,400.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 3,800.0 | 1.21× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,720.0 | 5,510.0 | 1.22× faster |
| sin | 1,024 elements | 4,251.7 | 3,482.7 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,000.0 | 4,900.0 | 1.22× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,580.0 | 1,290.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,400.0 | 1.23× faster |
| Array method: transpose | 3 elements | 269.5 | 218.5 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 4,200.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,690.0 | 1,355.0 | 1.25× faster |
| random.uniform | 1,024 elements | 9,501.5 | 7,616.0 | 1.25× faster |
| operator.left shift | 1,024 elements | 1,674.7 | 1,339.9 | 1.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,400.0 | 1.25× faster |
| operator.floordiv | 1,024 elements | 7,855.6 | 6,271.5 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,670.0 | 11,705.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 710.0 | 1.25× faster |
| arctan | 1,024 elements | 6,648.5 | 5,294.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,500.0 | 19,500.0 | 1.26× faster |
| integer floor divide | 1,024 elements, int64 | 8,021.9 | 6,381.8 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,675.0 | 11,660.0 | 1.26× faster |
| integer operator.not equal | 1,024 elements, int64 | 856.1 | 678.2 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,800.0 | 1.26× faster |
| Array method: tolist.rows | 3 × 3 float64 | 237.0 | 187.5 | 1.26× faster |
| floor divide | 1,024 elements | 14,905.0 | 11,790.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,050.0 | 19,800.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 7,900.0 | 1.27× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,530.0 | 3,575.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 4,300.0 | 1.27× faster |
| operator.right shift | 1,024 elements | 2,067.4 | 1,630.9 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,850.0 | 18,800.0 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 12,000.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,100.0 | 18,850.0 | 1.28× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 680.0 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 960.0 | 1.28× faster |
| Array method: transpose | 1,024 elements | 278.5 | 217.0 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 140.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,900.0 | 19,250.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,650.0 | 1,275.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,850.0 | 2,200.0 | 1.30× faster |
| integer operator.greater equal | 1,024 elements, int64 | 877.0 | 676.9 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,300.0 | 18,750.0 | 1.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,700.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,900.0 | 19,200.0 | 1.30× faster |
| Output reuse: round | 512 × 3, float64 | 1,700.0 | 1,305.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,000.0 | 18,400.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,500.0 | 4,200.0 | 1.31× faster |
| integer operator.less | 1,024 elements, int64 | 884.5 | 674.9 | 1.31× faster |
| fmin.different | 1,024 elements | 873.5 | 666.5 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 891.0 | 679.0 | 1.31× faster |
| minimum | 1,024 elements | 791.3 | 602.6 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,000.0 | 7,600.0 | 1.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 3,800.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.0 | 7,800.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,600.0 | 8,000.0 | 1.32× faster |
| fmax | 1,024 elements | 913.0 | 688.5 | 1.33× faster |
| isinf | 1,024 elements | 769.0 | 577.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 8,100.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,800.0 | 8,100.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 3,000.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 134.5 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,750.0 | 8,000.0 | 1.34× faster |
| Output reuse: rint | 512 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,900.0 | 11,800.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,000.0 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,540.0 | 1,140.0 | 1.35× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,850.0 | 1.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,720.0 | 1,270.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,652.9 | 2,684.4 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,250.0 | 3,850.0 | 1.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 919.9 | 672.7 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 7,500.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 12,300.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 3,850.0 | 1.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 3,700.0 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,410.0 | 4,650.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 936.3 | 676.4 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 890.0 | 640.0 | 1.39× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,930.0 | 4,980.0 | 1.39× faster |
| rint | 1,024 elements | 803.0 | 576.5 | 1.39× faster |
| isnan | 3 elements | 456.5 | 327.5 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,300.0 | 3,800.0 | 1.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,455.0 | 19,650.0 | 1.40× faster |
| fmin | 1,024 elements | 956.5 | 684.5 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 4,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,600.0 | 13,950.0 | 1.41× faster |
| copysign | 1,024 elements | 2,915.0 | 2,074.0 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 900.0 | 640.0 | 1.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 11,300.0 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,405.0 | 5,250.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,250.0 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 460.0 | 1.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,400.0 | 990.0 | 1.41× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 430.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,300.0 | 14,300.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,450.0 | 13,700.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 5,000.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,050.0 | 4,950.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,250.0 | 14,200.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,600.0 | 12,300.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 3,800.0 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 724.4 | 504.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,200.0 | 1.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 11,750.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 214.4 | 148.9 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,400.0 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 2,030.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,500.0 | 1.44× faster |
| float64 | scalar 3 | 139.5 | 96.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,500.0 | 3,800.0 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 380.0 | 1.45× faster |
| maximum | 1,024 elements | 847.2 | 584.0 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,340.0 | 920.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,210.0 | 2,200.0 | 1.46× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 410.0 | 1.46× faster |
| integer maximum | 1,024 elements, int64 | 790.1 | 538.2 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 3,700.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,450.0 | 15,200.0 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,700.0 | 11,300.0 | 1.48× faster |
| Output reuse: expm1 | 8 × 3, float64 | 580.0 | 390.0 | 1.49× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 840.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,350.0 | 15,000.0 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 775.2 | 519.7 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,650.0 | 14,500.0 | 1.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,585.0 | 20,400.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 4,200.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| count nonzero | 1,024 elements | 1,102.0 | 731.5 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 9,590.0 | 6,360.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,900.0 | 14,500.0 | 1.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 13,550.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| iterable | 3 elements | 139.5 | 92.0 | 1.52× faster |
| pow | 3 elements | 474.5 | 312.8 | 1.52× faster |
| random.seed | seed value | 1,585.5 | 1,045.0 | 1.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 4,200.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 4,200.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 505.0 | 1.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 11,600.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.0 | 3,700.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 3,300.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,700.0 | 1.53× faster |
| iterable | 1,024 elements | 139.5 | 91.0 | 1.53× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| isnan | 1,024 elements | 741.5 | 483.5 | 1.53× faster |
| power | 3 elements | 480.1 | 312.8 | 1.53× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| trunc | 1,024 elements | 814.5 | 528.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 12,300.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 4,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,350.0 | 1.55× faster |
| sqrt out | 512 elements | 870.0 | 560.0 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 4,100.0 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 757.5 | 484.7 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,580.0 | 1,010.0 | 1.56× faster |
| bitwise and | 1,024 elements | 1,075.0 | 687.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 4,600.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 3,700.0 | 1.57× faster |
| Array method: prod | 1,024 elements | 1,948.0 | 1,241.5 | 1.57× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 21,400.0 | 13,600.0 | 1.57× faster |
| round.decimals | 1,024 elements | 4,589.5 | 2,914.5 | 1.57× faster |
| logical xor | 1,024 elements | 2,114.3 | 1,342.2 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| arange | 1,024 elements | 735.6 | 465.4 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,410.0 | 890.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 2,650.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,100.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,460.0 | 1,550.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 3,300.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,300.0 | 2,700.0 | 1.59× faster |
| float64 | scalar 1,024 | 154.5 | 97.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 3,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 3,700.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,310.0 | 3,330.0 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| fromiter | 1,024 elements | 18,891.0 | 11,793.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,800.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Array method: reshape | 3 elements | 214.6 | 133.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| bitwise xor | 1,024 elements | 1,084.1 | 673.4 | 1.61× faster |
| transpose | 1 × 3 | 423.0 | 262.0 | 1.61× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,890.0 | 1,790.0 | 1.61× faster |
| Array method: ravel | 3 elements | 149.4 | 92.5 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,900.0 | 12,300.0 | 1.62× faster |
| flip | 1,024 elements | 493.5 | 305.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,100.0 | 1.62× faster |
| atleast 1d | 3 elements | 316.0 | 195.0 | 1.62× faster |
| random.randint | 1,024 elements | 13,878.0 | 8,556.5 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,400.0 | 17,500.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 316.5 | 195.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,850.0 | 3,600.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,600.0 | 17,600.0 | 1.62× faster |
| sqrt | 1,024 elements | 1,280.4 | 785.2 | 1.63× faster |
| subtract | 3 elements | 414.7 | 254.3 | 1.63× faster |
| multiply | 3 elements | 415.4 | 254.7 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,800.0 | 15,200.0 | 1.63× faster |
| Output reuse: clip | 512 × 3, float64 | 3,035.0 | 1,860.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,600.0 | 16,900.0 | 1.63× faster |
| Output reuse: stack | 512 × 3, float64 | 7,715.0 | 4,720.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,800.0 | 17,000.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 148.5 | 90.8 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,550.0 | 15,000.0 | 1.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,260.0 | 2,600.0 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| around.decimals | 1,024 elements | 4,459.5 | 2,718.5 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,900.0 | 17,600.0 | 1.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,900.0 | 4,200.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.0 | 14,400.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,800.0 | 17,450.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,900.0 | 16,900.0 | 1.65× faster |
| add | 3 elements | 429.0 | 259.4 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,950.0 | 16,900.0 | 1.65× faster |
| floor | 1,024 elements | 721.1 | 435.9 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,600.0 | 13,000.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 3,600.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,000.0 | 12,600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,500.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 480.0 | 1.67× faster |
| var | 1,024 elements | 12,202.5 | 7,299.0 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,049.8 | 2,418.8 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,050.0 | 14,350.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 470.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,500.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,770.0 | 1,050.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.0 | 5,100.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,250.0 | 12,600.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,800.0 | 14,700.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,250.0 | 12,000.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 12,000.0 | 1.69× faster |
| signbit | 1,024 elements | 730.5 | 431.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,900.0 | 14,100.0 | 1.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,620.0 | 16,270.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 284.5 | 167.5 | 1.70× faster |
| remainder | 3 elements | 471.5 | 277.5 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 1,300.0 | 765.0 | 1.70× faster |
| ceil | 1,024 elements | 739.0 | 434.8 | 1.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: power | 8 × 3, float64 | 1,190.0 | 700.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,350.0 | 4,900.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,050.0 | 14,700.0 | 1.70× faster |
| operator.xor | 1,024 elements | 1,103.0 | 647.2 | 1.70× faster |
| mod | 3 elements | 467.9 | 274.5 | 1.70× faster |
| flip | 3 elements | 496.0 | 290.5 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 15,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,800.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,167.2 | 681.2 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,865.0 | 16,210.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 3,600.0 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 510.0 | 1.73× faster |
| diagonal | 32 × 32 | 751.5 | 435.5 | 1.73× faster |
| nvarray | 3 elements | 188.1 | 109.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,300.0 | 12,900.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 3,400.0 | 1.74× faster |
| logical or | 1,024 elements | 1,547.6 | 891.6 | 1.74× faster |
| diagonal | 1 × 3 | 752.5 | 433.5 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,451.7 | 833.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,853.9 | 3,933.2 | 1.74× faster |
| add | 1,024 elements | 768.8 | 439.9 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,093.6 | 625.7 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,500.0 | 14,000.0 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,735.0 | 16,420.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 294.5 | 168.0 | 1.75× faster |
| zeros | 3 elements | 192.7 | 109.8 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 3,100.0 | 1.76× faster |
| empty | 3 elements | 178.8 | 101.7 | 1.76× faster |
| frombuffer | 3 elements | 294.5 | 167.5 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,655.0 | 7,765.0 | 1.76× faster |
| negative | 1,024 elements | 686.6 | 390.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 3,800.0 | 1.76× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,875.0 | 1,060.0 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,100.0 | 15,300.0 | 1.77× faster |
| frombuffer | 1,024 elements | 295.0 | 166.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,571.8 | 1,449.3 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,200.0 | 1.78× faster |
| Arguments: transpose axes | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| interp.periodic | 1,024 elements | 55,031.0 | 30,893.5 | 1.78× faster |
| sign | 1,024 elements | 1,536.3 | 859.3 | 1.79× faster |
| multiply | 1,024 elements | 790.0 | 441.6 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,400.0 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,178.9 | 656.6 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,602.2 | 1,448.2 | 1.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,815.9 | 1,566.1 | 1.80× faster |
| subtract | 1,024 elements | 774.4 | 430.4 | 1.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 450.0 | 250.0 | 1.80× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,140.0 | 7,840.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,120.0 | 620.0 | 1.81× faster |
| zeros | 1,024 elements | 335.8 | 185.8 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| trunc | 3 elements | 443.0 | 245.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,700.0 | 5,900.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 492.4 | 270.7 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| isscalar | 3 elements | 683.5 | 374.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,600.0 | 5,800.0 | 1.83× faster |
| isscalar | 1,024 elements | 677.0 | 370.0 | 1.83× faster |
| absolute | 1,024 elements | 713.3 | 389.2 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| copysign | 3 elements | 466.0 | 253.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 440.0 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.0 | 5,800.0 | 1.84× faster |
| unique | 1,024 elements | 13,951.0 | 7,560.7 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| size | 1,024 elements | 261.0 | 141.0 | 1.85× faster |
| floor divide | 3 elements | 472.3 | 255.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,450.0 | 1.86× faster |
| ndim | 3 elements | 219.0 | 118.0 | 1.86× faster |
| true divide | 3 elements | 410.0 | 220.8 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,800.0 | 1.86× faster |
| Output reuse: sin | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,600.9 | 1,935.3 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,050.0 | 3,250.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,800.0 | 5,800.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 490.3 | 263.1 | 1.86× faster |
| ndim | 1,024 elements | 220.0 | 118.0 | 1.86× faster |
| Array method: min | 1,024 elements | 894.5 | 478.8 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,100.0 | 3,800.0 | 1.87× faster |
| squeeze | 1 × 3 | 384.5 | 205.5 | 1.87× faster |
| divide | 3 elements | 415.4 | 221.8 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| fabs | 3 elements | 429.5 | 227.5 | 1.89× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: take clip | 8 × 3, float64 | 1,360.0 | 720.0 | 1.89× faster |
| normalize | 1,024 elements | 3,495.1 | 1,847.4 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,117.8 | 1,119.3 | 1.89× faster |
| fmax | 3 elements | 497.5 | 262.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,950.0 | 2,600.0 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,159.0 | 608.4 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,128.1 | 1,116.6 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,050.0 | 14,650.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,600.0 | 1.92× faster |
| var | 3 elements | 10,343.5 | 5,396.5 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,250.0 | 1.92× faster |
| Array method: max | 1,024 elements | 877.6 | 456.8 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,700.0 | 4,000.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,560.0 | 810.0 | 1.93× faster |
| fmin | 3 elements | 498.0 | 258.5 | 1.93× faster |
| bincount | 3 elements | 446.5 | 231.5 | 1.93× faster |
| abs | 1,024 elements | 746.8 | 386.9 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 850.0 | 440.0 | 1.93× faster |
| empty like | 3 elements | 347.5 | 179.5 | 1.94× faster |
| fromiter | 3 elements | 661.5 | 341.5 | 1.94× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| concatenate | 3 elements | 817.5 | 420.5 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| square | 3 elements | 441.0 | 226.5 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 760.0 | 390.0 | 1.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 4,100.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,000.0 | 4,100.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,050.0 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,580.0 | 1,320.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 860.0 | 440.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,400.0 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 484.6 | 247.3 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 530.0 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,900.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,295.0 | 2,690.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 4,000.0 | 1.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,100.0 | 15,240.0 | 1.98× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,770.0 | 2,920.0 | 1.98× faster |
| nvarray | 1,024 elements | 331.0 | 167.1 | 1.98× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 535.0 | 270.0 | 1.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,070.0 | 3,060.0 | 1.98× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,660.0 | 11,905.0 | 1.99× faster |
| arcsinh | 3 elements | 490.0 | 246.5 | 1.99× faster |
| integer mod | 1,024 elements, int64 | 7,992.4 | 4,010.3 | 1.99× faster |
| remainder | 1,024 elements | 14,855.0 | 7,428.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,950.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| sin out | 8 elements | 480.0 | 240.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,340.0 | 670.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 530.0 | 265.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| mod | 1,024 elements | 14,767.5 | 7,370.1 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 2,324.3 | 1,155.4 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,610.0 | 800.0 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,500.0 | 13,600.0 | 2.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,900.0 | 2.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,925.0 | 950.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 3,600.0 | 2.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,015.0 | 1,980.0 | 2.03× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,440.0 | 710.0 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,000.4 | 3,942.4 | 2.03× faster |
| empty | 1,024 elements | 227.1 | 111.9 | 2.03× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,530.0 | 1,245.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,900.0 | 2.03× faster |
| atleast 2d | 1,024 elements | 587.0 | 288.5 | 2.03× faster |
| array | 3 elements | 363.6 | 178.2 | 2.04× faster |
| atleast 2d | 3 elements | 585.5 | 286.5 | 2.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,250.0 | 14,800.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,800.0 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 530.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,570.0 | 760.0 | 2.07× faster |
| 3D vector addition | pre-existing rows | 504.4 | 243.7 | 2.07× faster |
| arctan | 3 elements | 444.5 | 214.5 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,900.0 | 9,600.0 | 2.07× faster |
| sinh | 3 elements | 451.0 | 217.5 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,641.9 | 4,166.4 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 2,000.0 | 2.08× faster |
| Array method: flatten | 3 elements | 278.3 | 133.9 | 2.08× faster |
| bitwise or | 1,024 elements | 1,137.8 | 547.1 | 2.08× faster |
| 2D vector addition | pre-existing rows | 505.9 | 243.2 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,200.0 | 9,700.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 3,550.0 | 2.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,350.0 | 13,600.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 9,300.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,875.3 | 2,813.7 | 2.09× faster |
| rad2deg | 3 elements | 381.7 | 182.7 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,700.0 | 13,250.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 448.0 | 214.1 | 2.09× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 530.0 | 2.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 500.1 | 238.6 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 3,500.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| rint | 3 elements | 425.5 | 202.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,100.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,700.0 | 2.11× faster |
| logical xor | 3 elements | 429.0 | 203.2 | 2.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,670.0 | 790.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| logical or | 3 elements | 423.3 | 200.1 | 2.12× faster |
| degrees | 3 elements | 387.3 | 183.0 | 2.12× faster |
| arcsin | 3 elements | 456.5 | 215.5 | 2.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,780.0 | 840.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,550.0 | 730.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,800.0 | 3,200.0 | 2.12× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 1,190.0 | 560.0 | 2.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,285.0 | 1,540.0 | 2.13× faster |
| bitwise not | 1,024 elements | 1,022.5 | 479.3 | 2.13× faster |
| radians | 3 elements | 383.5 | 179.7 | 2.13× faster |
| log1p | 3 elements | 448.5 | 210.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 3,300.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,200.0 | 2.14× faster |
| deg2rad | 3 elements | 384.2 | 179.7 | 2.14× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 720.0 | 2.14× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 215.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| expm1 | 3 elements | 456.5 | 213.0 | 2.14× faster |
| bitwise invert | 1,024 elements | 1,026.1 | 478.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,550.0 | 720.0 | 2.15× faster |
| integer multiply | 1,024 elements, int64 | 1,122.6 | 520.7 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 3,500.0 | 2.16× faster |
| log | 3 elements | 444.5 | 206.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| exp | 3 elements | 461.0 | 212.5 | 2.17× faster |
| Array method: copy | 3 elements | 279.5 | 128.8 | 2.17× faster |
| log2 | 3 elements | 463.5 | 213.5 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 437.2 | 200.8 | 2.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,130.0 | 14,750.0 | 2.18× faster |
| fmin.different | 3 elements | 463.0 | 212.5 | 2.18× faster |
| integer operator.invert | 1,024 elements, int64 | 1,094.2 | 502.1 | 2.18× faster |
| invert | 1,024 elements | 1,031.7 | 473.1 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,400.0 | 13,000.0 | 2.18× faster |
| prod | 1,024 elements | 2,740.5 | 1,254.0 | 2.19× faster |
| concatenate | 1,024 elements | 1,374.0 | 628.5 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,236.7 | 564.9 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,350.0 | 12,900.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,600.0 | 13,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,600.0 | 13,000.0 | 2.20× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 473.6 | 215.0 | 2.20× faster |
| matmul | 1,024 elements | 1,020.0 | 462.4 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,600.0 | 2.22× faster |
| log10 | 3 elements | 481.0 | 216.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| right shift | 3 elements | 414.6 | 186.4 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,580.0 | 710.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 3,400.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,250.0 | 1,900.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,800.0 | 12,400.0 | 2.24× faster |
| isinf | 3 elements | 443.0 | 197.5 | 2.24× faster |
| 3D vector component-wise division | pre-existing rows | 486.0 | 216.3 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,900.0 | 12,400.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 360.0 | 2.25× faster |
| cumprod | 1,024 elements | 5,612.5 | 2,486.4 | 2.26× faster |
| isfinite | 3 elements | 443.0 | 196.0 | 2.26× faster |
| dot | 1,024 elements | 796.6 | 352.3 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| left shift | 3 elements | 415.2 | 183.3 | 2.27× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 300.0 | 2.27× faster |
| square | 1,024 elements | 825.0 | 363.5 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,950.0 | 12,300.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 2,000.0 | 2.27× faster |
| where(condition): 1d | 512 elements | 2,140.0 | 940.0 | 2.28× faster |
| less equal | 3 elements | 434.2 | 190.3 | 2.28× faster |
| integer not equal | 3 elements, int64 | 422.4 | 185.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| arctan2 | 3 elements | 461.1 | 201.7 | 2.29× faster |
| integer equal | 3 elements, int64 | 422.0 | 184.2 | 2.29× faster |
| bitwise and | 3 elements | 419.2 | 182.9 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| not equal | 3 elements | 435.8 | 189.5 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| greater equal | 3 elements | 432.1 | 187.6 | 2.30× faster |
| less | 3 elements | 434.0 | 188.3 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| integer less | 3 elements, int64 | 422.8 | 182.9 | 2.31× faster |
| integer pow | 3 elements, int64 | 417.0 | 180.3 | 2.31× faster |
| integer power | 3 elements, int64 | 418.3 | 180.6 | 2.32× faster |
| bitwise xor | 3 elements | 420.9 | 181.7 | 2.32× faster |
| integer less equal | 3 elements, int64 | 428.1 | 184.7 | 2.32× faster |
| Array method: astype | 1,024 elements | 1,052.0 | 453.8 | 2.32× faster |
| integer remainder | 3 elements, int64 | 438.3 | 189.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 436.2 | 187.4 | 2.33× faster |
| equal | 3 elements | 436.1 | 187.3 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 900.0 | 2.33× faster |
| array split | 1,024 elements | 7,425.5 | 3,179.5 | 2.34× faster |
| operator.matmul | 1,024 elements | 1,034.5 | 442.5 | 2.34× faster |
| integer greater | 3 elements, int64 | 426.6 | 182.4 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 2,950.0 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 434.9 | 185.8 | 2.34× faster |
| in-place mod | 1,024 elements | 10,300.0 | 4,400.0 | 2.34× faster |
| greater | 3 elements | 437.4 | 186.5 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,100.0 | 2,600.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| signbit | 3 elements | 436.0 | 185.0 | 2.36× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,560.0 | 660.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 2,050.0 | 2.37× faster |
| argmax | 1,024 elements | 1,391.0 | 587.5 | 2.37× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,294.6 | 546.3 | 2.37× faster |
| bitwise or | 3 elements | 433.9 | 182.6 | 2.38× faster |
| integer add | 3 elements, int64 | 416.9 | 174.7 | 2.39× faster |
| Arguments: interp period | 512 elements | 21,890.0 | 9,160.0 | 2.39× faster |
| integer subtract | 3 elements, int64 | 421.8 | 176.5 | 2.39× faster |
| maximum | 3 elements | 443.2 | 185.4 | 2.39× faster |
| minimum | 3 elements | 432.7 | 180.8 | 2.39× faster |
| array equal | 1,024 elements | 2,515.0 | 1,050.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| arange | 3 elements | 400.5 | 166.7 | 2.40× faster |
| Output reuse: right shift | 8 × 3, int64 | 865.0 | 360.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,500.0 | 5,200.0 | 2.40× faster |
| round.decimals | 3 elements | 2,973.0 | 1,235.5 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,950.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| Array method: astype | 3 elements | 373.2 | 154.2 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 490.0 | 2.43× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| hypot | 3 elements | 419.5 | 172.3 | 2.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,190.0 | 1,310.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| logical and | 3 elements | 426.0 | 174.7 | 2.44× faster |
| Output reuse: amin | 512 × 3, float64 | 16,420.0 | 6,720.0 | 2.44× faster |
| ceil | 3 elements | 391.8 | 160.3 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 2,700.0 | 2.44× faster |
| copy | 3 elements | 543.0 | 222.0 | 2.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,130.0 | 460.0 | 2.46× faster |
| integer divmod | 3 elements, int64 | 1,083.5 | 440.7 | 2.46× faster |
| column stack | 1,024 elements | 3,668.0 | 1,491.5 | 2.46× faster |
| floor | 3 elements | 395.7 | 160.7 | 2.46× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| integer multiply | 3 elements, int64 | 427.0 | 173.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,850.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,168.4 | 465.7 | 2.51× faster |
| inner | 1,024 elements | 1,109.0 | 441.0 | 2.51× faster |
| split | 1,024 elements | 8,402.0 | 3,338.5 | 2.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,060.0 | 1,610.0 | 2.52× faster |
| Output reuse: amax | 512 × 3, float64 | 16,530.0 | 6,555.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,550.0 | 2,200.0 | 2.52× faster |
| squared distance | 1,024 elements | 1,811.9 | 717.9 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| around.decimals | 3 elements | 2,943.5 | 1,163.5 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,900.0 | 3,100.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,900.0 | 3,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 4,900.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| squared length | 1,024 elements | 891.0 | 348.1 | 2.56× faster |
| transpose | 16 × 64 | 425.5 | 166.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,150.0 | 1,600.0 | 2.59× faster |
| array equiv | 1,024 elements | 3,088.0 | 1,188.5 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| nanmax | 1,024 elements, finite/NaN | 3,444.5 | 1,321.5 | 2.61× faster |
| indices | 32 × 32 | 4,314.0 | 1,654.0 | 2.61× faster |
| operator.floordiv | 3 elements | 499.7 | 191.4 | 2.61× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,940.0 | 1,890.0 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 3,508.0 | 1,341.0 | 2.62× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,180.0 | 450.0 | 2.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.0 | 320.0 | 2.62× faster |
| array split | 3 elements | 6,543.0 | 2,492.5 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 5,200.0 | 2.63× faster |
| reshape | 1,024 elements | 753.0 | 285.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 850.0 | 2.65× faster |
| Array method: flatten | 1,024 elements | 545.6 | 205.4 | 2.66× faster |
| tan | 3 elements | 389.5 | 146.5 | 2.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 58,550.0 | 22,000.0 | 2.66× faster |
| nonzero | 1,024 elements | 4,727.5 | 1,773.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 428.5 | 160.5 | 2.67× faster |
| shape | 1,024 elements | 244.5 | 91.5 | 2.67× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| Array method: copy | 1,024 elements | 527.2 | 196.6 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,200.0 | 2.68× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| arccos | 3 elements | 402.9 | 149.9 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 2,100.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| sin | 3 elements | 390.5 | 144.4 | 2.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 59,350.0 | 21,900.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: round | 8 × 3, float64 | 1,195.0 | 440.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| nonzero | 3 elements | 621.0 | 228.0 | 2.72× faster |
| shape | 3 elements | 246.5 | 90.5 | 2.72× faster |
| operator.right shift | 3 elements | 467.5 | 171.6 | 2.72× faster |
| count nonzero | 3 elements | 321.5 | 118.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 2,200.0 | 2.73× faster |
| integer positive | 3 elements, int64 | 403.2 | 147.7 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,600.0 | 2.73× faster |
| bitwise not | 3 elements | 384.9 | 140.9 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,300.0 | 2.74× faster |
| unravel index | 3 elements | 942.5 | 344.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| positive | 3 elements | 386.6 | 140.4 | 2.75× faster |
| invert | 3 elements | 389.5 | 141.2 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 489.4 | 177.4 | 2.76× faster |
| integer operator.power | 3 elements, int64 | 464.9 | 168.4 | 2.76× faster |
| bitwise invert | 3 elements | 389.8 | 141.0 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 650.0 | 2.77× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,494.0 | 12,088.0 | 2.77× faster |
| Array protocol: iter | 1,024 int64 elements | 32,941.0 | 11,846.5 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 500.5 | 179.9 | 2.78× faster |
| cos | 3 elements | 390.3 | 140.2 | 2.78× faster |
| integer operator.greater equal | 3 elements, int64 | 484.4 | 173.7 | 2.79× faster |
| integer negative | 3 elements, int64 | 406.1 | 145.6 | 2.79× faster |
| integer abs | 3 elements, int64 | 416.6 | 149.0 | 2.80× faster |
| integer operator.equal | 3 elements, int64 | 485.2 | 173.2 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 479.4 | 171.0 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,468.1 | 523.4 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 7,380.0 | 2,630.0 | 2.81× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| Output reuse: subtract | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| result type | 1,024 elements | 231.1 | 82.3 | 2.81× faster |
| split | 3 elements | 7,528.0 | 2,680.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 484.3 | 172.2 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 481.3 | 171.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,900.0 | 2.82× faster |
| integer maximum | 3 elements, int64 | 424.0 | 150.2 | 2.82× faster |
| result type | 3 elements | 232.2 | 82.2 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| sign | 3 elements | 405.8 | 142.9 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer minimum | 3 elements, int64 | 427.1 | 150.1 | 2.85× faster |
| operator.left shift | 3 elements | 474.6 | 166.6 | 2.85× faster |
| logical not | 3 elements | 393.7 | 138.1 | 2.85× faster |
| flatnonzero | 1,024 elements | 5,258.5 | 1,837.0 | 2.86× faster |
| operator.xor | 3 elements | 464.0 | 161.7 | 2.87× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,120.0 | 1,085.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 484.6 | 168.1 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,000.0 | 4,500.0 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 990.0 | 2.90× faster |
| linspace: dtype=float64 | 512 samples | 6,640.0 | 2,290.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: divide | 8 × 3, float64 | 760.0 | 260.0 | 2.92× faster |
| Output reuse: copysign | 8 × 3, float64 | 760.0 | 260.0 | 2.92× faster |
| sqrt | 3 elements | 389.0 | 132.9 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,200.0 | 2,800.0 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 501.2 | 171.1 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| integer absolute | 3 elements, int64 | 417.3 | 141.7 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,180.0 | 400.0 | 2.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| interp.unordered | 1,024 elements | 46,524.0 | 15,603.5 | 2.98× faster |
| abs | 3 elements | 405.5 | 135.4 | 2.99× faster |
| size | 3 elements | 421.0 | 140.5 | 3.00× faster |
| where | 1,024 elements | 2,224.9 | 742.5 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| argmin | 1,024 elements | 1,351.5 | 449.0 | 3.01× faster |
| absolute | 3 elements | 399.1 | 132.2 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 411.9 | 136.3 | 3.02× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,840.0 | 1,270.0 | 3.02× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,600.0 | 1,190.0 | 3.03× faster |
| empty like | 1,024 elements | 523.5 | 173.0 | 3.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,450.0 | 1,800.0 | 3.03× faster |
| linspace: dtype=bool | 512 samples | 7,600.0 | 2,510.0 | 3.03× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,240.0 | 1,400.0 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 2,300.0 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 491.5 | 161.3 | 3.05× faster |
| integer operator.multiply | 3 elements, int64 | 489.1 | 160.4 | 3.05× faster |
| round | 1,024 elements | 1,544.8 | 505.5 | 3.06× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,070.0 | 350.0 | 3.06× faster |
| array equal | 3 elements | 1,577.5 | 515.5 | 3.06× faster |
| frombuffer.offset | 3 elements | 635.0 | 207.5 | 3.06× faster |
| around | 1,024 elements | 1,817.0 | 593.5 | 3.06× faster |
| integer operator.subtract | 3 elements, int64 | 495.3 | 160.9 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| integer subtract | 1,024 elements, int64 | 1,173.9 | 380.4 | 3.09× faster |
| integer add | 1,024 elements, int64 | 1,125.2 | 364.4 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,300.0 | 5,600.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| diag | 3 elements | 1,310.5 | 421.5 | 3.11× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 5,850.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,150.0 | 5,500.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,100.0 | 5,800.0 | 3.12× faster |
| Output reuse: positive | 512 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| 3D vector absolute value | pre-existing rows | 424.5 | 135.7 | 3.13× faster |
| Output reuse: clip | 8 × 3, float64 | 2,290.0 | 730.0 | 3.14× faster |
| Array method: prod | 3 elements | 732.0 | 233.0 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.0 | 690.0 | 3.14× faster |
| negative | 3 elements | 419.5 | 133.2 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,150.0 | 4,800.0 | 3.16× faster |
| linspace: dtype=int64 | 512 samples | 8,260.0 | 2,615.0 | 3.16× faster |
| linspace: retstep=True | 512 samples | 5,600.0 | 1,770.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 3D vector unary plus | pre-existing rows | 432.3 | 136.4 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,700.0 | 4,950.0 | 3.17× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,900.0 | 3,120.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,500.0 | 4,250.0 | 3.18× faster |
| unique: return counts | 512 elements | 14,730.0 | 4,610.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,430.0 | 760.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,450.0 | 4,200.0 | 3.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,240.0 | 1,010.0 | 3.21× faster |
| Arguments: index range | 512 × 3, float64 | 30,315.0 | 9,450.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D vector unary plus | pre-existing rows | 443.9 | 137.5 | 3.23× faster |
| linspace: endpoint=False | 512 samples | 5,590.0 | 1,730.0 | 3.23× faster |
| squeeze | 1 × 16 × 64 | 511.5 | 157.5 | 3.25× faster |
| bool | scalar 3 | 294.0 | 90.5 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,850.0 | 1,800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,950.0 | 4,600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,800.0 | 4,550.0 | 3.25× faster |
| take | 1,024 elements | 4,613.0 | 1,416.5 | 3.26× faster |
| copy | 1,024 elements | 966.5 | 296.5 | 3.26× faster |
| Output reuse: equal | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,110.0 | 340.0 | 3.26× faster |
| Array method: all | 1,024 elements | 2,540.9 | 777.6 | 3.27× faster |
| reshape | 3 elements | 822.5 | 251.5 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| frombuffer.offset | 1,024 elements | 641.0 | 194.5 | 3.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| bool | scalar 1,024 | 304.5 | 92.0 | 3.31× faster |
| integer operator.positive | 3 elements, int64 | 431.0 | 130.1 | 3.31× faster |
| eye | 32 × 32 | 1,756.5 | 530.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,100.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 1,399.0 | 421.5 | 3.32× faster |
| integer operator.negative | 3 elements, int64 | 436.5 | 131.1 | 3.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| fliplr | 1,024 elements | 422.0 | 126.5 | 3.34× faster |
| moveaxis | 16 × 64 | 2,512.0 | 750.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,750.0 | 4,100.0 | 3.35× faster |
| integer operator.invert | 3 elements, int64 | 437.5 | 129.3 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,320.0 | 390.0 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,390.0 | 2,180.0 | 3.39× faster |
| Output reuse: greater | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| diff | 1,024 elements | 2,952.5 | 869.5 | 3.40× faster |
| vstack | 1,024 elements | 3,214.5 | 946.5 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,015.0 | 2,060.0 | 3.41× faster |
| isneginf | 1,024 elements | 2,881.0 | 846.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,700.0 | 3.41× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,294.7 | 378.2 | 3.42× faster |
| moveaxis | 1 × 3 | 2,502.5 | 731.0 | 3.42× faster |
| fliplr | 3 elements | 419.5 | 122.5 | 3.42× faster |
| sort | 3 elements, non-monotonic | 1,046.5 | 305.5 | 3.43× faster |
| integer operator.add | 1,024 elements, int64 | 1,273.3 | 371.2 | 3.43× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 230.0 | 3.43× faster |
| diag | 32 elements | 1,766.0 | 514.0 | 3.44× faster |
| array equiv | 3 elements | 1,984.0 | 577.0 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,800.0 | 3.44× faster |
| broadcast arrays | 3 elements | 1,470.0 | 426.5 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,620.0 | 760.0 | 3.45× faster |
| column stack | 3 elements | 2,267.5 | 657.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,250.0 | 2,100.0 | 3.45× faster |
| integer operator.absolute | 3 elements, int64 | 443.0 | 128.3 | 3.45× faster |
| Output reuse: less | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,950.0 | 850.0 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,295.0 | 660.0 | 3.48× faster |
| Array method: sum | 1,024 elements | 962.3 | 275.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 4,500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 2,520.0 | 720.0 | 3.50× faster |
| Array method: min | 3 elements | 694.8 | 198.5 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,500.0 | 3.51× faster |
| Output reuse: sum | 512 × 3, float64 | 7,655.0 | 2,180.0 | 3.51× faster |
| ptp | 1,024 elements | 3,051.5 | 868.0 | 3.52× faster |
| Array method: max | 3 elements | 698.6 | 198.7 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,200.0 | 4,600.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,012.0 | 286.4 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 995.8 | 281.6 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,300.0 | 4,600.0 | 3.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,990.0 | 560.0 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,700.0 | 3.57× faster |
| Arguments: take clip | 512 × 3, float64 | 6,645.0 | 1,860.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,750.0 | 3.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,895.0 | 810.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,850.0 | 4,150.0 | 3.58× faster |
| Output reuse: stack | 8 × 3, float64 | 2,865.0 | 800.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| distance | 1,024 elements | 2,909.9 | 808.4 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| vstack | 3 elements | 2,493.0 | 691.0 | 3.61× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,930.0 | 3,855.0 | 3.61× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,750.0 | 760.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,027.9 | 283.4 | 3.63× faster |
| diff | 3 elements | 2,180.0 | 601.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,450.0 | 3,700.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,031.0 | 283.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,950.0 | 4,100.0 | 3.65× faster |
| 2D vector negation | pre-existing rows | 457.9 | 125.4 | 3.65× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,775.0 | 1,850.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,850.0 | 4,050.0 | 3.67× faster |
| rollaxis | 1 × 3 | 745.0 | 203.0 | 3.67× faster |
| random.rand | 3 elements | 735.5 | 200.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,650.0 | 4,250.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,051.5 | 285.3 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: take | 512 × 3, float64 | 6,235.0 | 1,690.0 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,077.7 | 290.9 | 3.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 389.0 | 105.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,052.6 | 284.1 | 3.71× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 310.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,059.2 | 285.2 | 3.71× faster |
| 3D vector negation | pre-existing rows | 458.9 | 123.5 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,058.9 | 284.8 | 3.72× faster |
| divmod | 3 elements | 1,166.6 | 313.5 | 3.72× faster |
| isclose | 1,024 elements | 21,221.5 | 5,701.5 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,014.5 | 272.3 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,870.0 | 770.0 | 3.73× faster |
| unique: return index | 512 elements | 17,260.0 | 4,625.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,045.7 | 279.3 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| int64 | scalar 1,024 | 337.5 | 90.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,083.4 | 288.3 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 2,100.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,077.5 | 286.4 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,080.8 | 287.1 | 3.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| isposinf | 1,024 elements | 3,355.5 | 889.0 | 3.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,775.0 | 1,000.0 | 3.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,850.0 | 490.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,077.6 | 285.1 | 3.78× faster |
| intp | scalar 1,024 | 338.5 | 89.5 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 622.9 | 164.6 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 4,200.0 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,440.0 | 1,965.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| int64 | scalar 3 | 337.5 | 89.0 | 3.79× faster |
| clip | 1,024 elements | 2,658.8 | 700.4 | 3.80× faster |
| intp | scalar 3 | 338.0 | 89.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,845.0 | 1,010.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,097.6 | 286.6 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,450.0 | 3,500.0 | 3.84× faster |
| cumsum | 1,024 elements | 4,525.0 | 1,177.5 | 3.84× faster |
| amin | 1,024 elements | 1,613.4 | 418.4 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,500.0 | 3.87× faster |
| flatnonzero | 3 elements | 1,214.0 | 313.5 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,550.0 | 400.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 1,900.0 | 3.89× faster |
| stack | 1,024 elements | 3,088.7 | 792.7 | 3.90× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 5,800.0 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,100.0 | 4,100.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| trace | 32 × 32 | 1,336.0 | 340.0 | 3.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,400.0 | 5,700.0 | 3.93× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,400.0 | 5,700.0 | 3.93× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,845.0 | 1,990.0 | 3.94× faster |
| eye | 2 × 2 | 1,523.5 | 385.0 | 3.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 5,700.0 | 3.96× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 5,800.0 | 3.97× faster |
| rollaxis | 16 × 64 | 784.0 | 197.5 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,550.0 | 1,900.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 4,000.0 | 3.98× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,700.0 | 5,700.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 8,800.0 | 2,200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| positive | 1,024 elements | 827.4 | 206.7 | 4.00× faster |
| identity | 32 × 32 | 2,342.0 | 582.5 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,250.0 | 1,800.0 | 4.03× faster |
| take | 3 elements | 1,048.0 | 260.0 | 4.03× faster |
| Array protocol: contains | 1,024 int64 elements | 2,215.9 | 547.9 | 4.04× faster |
| identity | 2 × 2 | 1,735.5 | 429.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,200.0 | 4,000.0 | 4.05× faster |
| Array method: any | 3 elements | 1,530.0 | 377.5 | 4.05× faster |
| amax | 1,024 elements | 1,607.0 | 396.2 | 4.06× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,520.0 | 620.0 | 4.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,840.0 | 1,190.0 | 4.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,550.0 | 380.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,430.0 | 350.0 | 4.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,800.0 | 1,170.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.0 | 3,200.0 | 4.11× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,850.0 | 450.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,885.0 | 2,400.0 | 4.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 580.0 | 4.12× faster |
| ix  | 1,024 elements | 2,041.5 | 495.2 | 4.12× faster |
| allclose | 1,024 elements | 23,310.0 | 5,652.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 5,500.0 | 4.13× faster |
| searchsorted | 1,024 elements | 16,616.5 | 4,013.0 | 4.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 912.6 | 220.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| ravel multi index | 3 elements | 1,150.5 | 277.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,030.0 | 1,210.0 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 5,500.0 | 4.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,840.0 | 440.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,350.0 | 800.0 | 4.19× faster |
| ix  | 3 elements | 2,036.8 | 484.7 | 4.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 832.6 | 197.4 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,900.0 | 450.0 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,280.0 | 540.0 | 4.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 6,100.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as right operand | 818.4 | 192.4 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 819.1 | 192.4 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 1,800.0 | 4.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 1,800.0 | 4.28× faster |
| meshgrid | two 32-element vectors | 14,451.0 | 3,376.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,260.0 | 2,390.0 | 4.29× faster |
| cross | 1,024 × 3 | 25,793.0 | 6,007.9 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 811.9 | 189.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 830.2 | 193.2 | 4.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,510.0 | 1,980.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 845.8 | 196.2 | 4.31× faster |
| Output reuse: var | 512 × 3, float64 | 29,615.0 | 6,860.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| trace | 1 × 3 | 1,324.5 | 305.5 | 4.34× faster |
| rad2deg | 1,024 elements | 2,036.2 | 469.5 | 4.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,910.0 | 440.0 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,520.0 | 350.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| degrees | 1,024 elements | 2,026.3 | 465.1 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,050.0 | 700.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 850.5 | 195.1 | 4.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,530.0 | 350.0 | 4.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 852.5 | 194.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,035.0 | 1,150.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 1,550.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 857.0 | 194.8 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 861.1 | 195.6 | 4.40× faster |
| integer positive | 1,024 elements, int64 | 942.8 | 213.7 | 4.41× faster |
| expand dims | 1,024 elements | 1,563.0 | 353.5 | 4.42× faster |
| expand dims | 3 elements | 1,560.0 | 352.5 | 4.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,900.0 | 5,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,000.0 | 4.43× faster |
| determinant | 32 × 32 | 10,713.0 | 2,415.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| matmul | 3 elements | 906.8 | 203.9 | 4.45× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,350.0 | 750.0 | 4.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,110.0 | 920.0 | 4.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,280.0 | 510.0 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,105.0 | 1,810.0 | 4.48× faster |
| Output reuse: std | 512 × 3, float64 | 30,640.0 | 6,835.0 | 4.48× faster |
| full | 3 elements | 882.0 | 196.5 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 890.6 | 198.4 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 864.4 | 191.9 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 857.2 | 190.0 | 4.51× faster |
| integer true divide | 3 elements, int64 | 978.4 | 216.4 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| stack | 3 elements | 2,273.5 | 501.2 | 4.54× faster |
| integer divide | 3 elements, int64 | 981.4 | 216.3 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,650.0 | 800.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,995.0 | 6,560.0 | 4.57× faster |
| 3D vector subtraction | existing row, tuple as right operand | 911.2 | 199.1 | 4.58× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 811.8 | 176.8 | 4.59× faster |
| full like | 3 elements | 1,205.0 | 262.0 | 4.60× faster |
| in-place right shift | 3 elements | 1,150.0 | 250.0 | 4.60× faster |
| broadcast to | 1,024 elements | 2,596.5 | 562.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,200.0 | 4.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,825.0 | 2,120.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,500.0 | 5,050.0 | 4.65× faster |
| full like | 1,024 elements | 1,547.0 | 332.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| outer | 1,024 elements | 17,778.5 | 3,788.5 | 4.69× faster |
| broadcast to | 3 elements | 2,651.0 | 563.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,550.0 | 5,000.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| linalg.det | 32 × 32 | 10,969.0 | 2,325.8 | 4.72× faster |
| all | 1,024 elements | 3,345.6 | 709.1 | 4.72× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,650.0 | 5,000.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| broadcast shapes | 1,024 elements | 1,473.0 | 311.0 | 4.74× faster |
| Arguments: var correction | 512 × 3, float64 | 29,680.0 | 6,260.0 | 4.74× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,105.0 | 6,550.0 | 4.75× faster |
| vecdot | 3 elements | 871.5 | 183.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.0 | 1,500.0 | 4.77× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,115.0 | 6,310.0 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 862.3 | 180.5 | 4.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,800.0 | 5,400.0 | 4.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,180.0 | 1,710.0 | 4.78× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,145.0 | 6,510.0 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 13,040.0 | 2,720.0 | 4.79× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,115.0 | 440.0 | 4.81× faster |
| interp.unordered | 3 elements | 1,134.5 | 235.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| integer operator.positive | 1,024 elements, int64 | 972.4 | 199.4 | 4.88× faster |
| broadcast shapes | 3 elements | 1,509.5 | 309.5 | 4.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,710.0 | 760.0 | 4.88× faster |
| hstack | 1,024 elements | 2,248.0 | 457.9 | 4.91× faster |
| Array method: mean | 1,024 elements | 2,841.0 | 576.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| Output reuse: radians | 512 × 3, float64 | 2,880.0 | 580.0 | 4.97× faster |
| Arguments: std correction | 512 × 3, float64 | 30,985.0 | 6,220.0 | 4.98× faster |
| Arguments: unique equal nan | 512 elements | 14,595.0 | 2,920.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,500.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,550.0 | 710.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,220.0 | 640.0 | 5.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,900.0 | 4,750.0 | 5.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,590.0 | 710.0 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,000.0 | 4,500.0 | 5.11× faster |
| searchsorted | 3 elements | 1,064.5 | 208.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,550.0 | 4,600.0 | 5.12× faster |
| interp | 3 elements | 1,135.5 | 221.5 | 5.13× faster |
| Output reuse: mean | 512 × 3, float64 | 10,875.0 | 2,120.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,200.0 | 4,500.0 | 5.16× faster |
| where | 3 elements | 965.6 | 187.2 | 5.16× faster |
| repeat | 3 elements | 1,135.0 | 220.0 | 5.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,400.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 4,450.0 | 5.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,000.0 | 4,400.0 | 5.23× faster |
| Array protocol: repr | 1,024 int64 elements | 33,004.0 | 6,287.6 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,200.0 | 800.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,350.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,715.0 | 890.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,180.0 | 220.0 | 5.36× faster |
| fabs | 1,024 elements | 2,694.0 | 500.0 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| integer operator.true divide | 3 elements, int64 | 1,078.8 | 198.9 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,330.0 | 610.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,545.0 | 830.0 | 5.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,430.0 | 1,170.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 1,300.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| array | 1,024 elements | 35,071.0 | 6,351.8 | 5.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,760.0 | 860.0 | 5.53× faster |
| argmax | 3 elements | 1,110.5 | 199.5 | 5.57× faster |
| Output reuse: prod | 512 × 3, float64 | 6,795.0 | 1,220.0 | 5.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,855.0 | 510.0 | 5.60× faster |
| 2D vector cross product | pre-existing rows | 497.4 | 88.5 | 5.62× faster |
| integer operator.matmul | 3 elements, int64 | 950.0 | 168.9 | 5.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,510.0 | 800.0 | 5.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,120.0 | 550.0 | 5.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,420.0 | 3,560.0 | 5.74× faster |
| zeros like: dtype=int | 8 elements | 1,210.0 | 210.0 | 5.76× faster |
| argsort | 3 elements, non-monotonic | 1,328.5 | 230.0 | 5.78× faster |
| repeat | 1,024 elements | 7,577.5 | 1,309.0 | 5.79× faster |
| meshgrid | two 3-element vectors | 13,002.0 | 2,219.5 | 5.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,700.0 | 290.0 | 5.86× faster |
| full | 1,024 elements | 1,451.0 | 247.5 | 5.86× faster |
| Array method: sum | 3 elements | 642.2 | 109.2 | 5.88× faster |
| argmin | 3 elements | 1,150.0 | 194.5 | 5.91× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,690.0 | 2,140.0 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 79,425.0 | 13,325.0 | 5.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 450.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,310.0 | 3,380.0 | 6.01× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,740.0 | 1,110.0 | 6.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,455.0 | 11,200.0 | 6.11× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,650.0 | 1,250.0 | 6.12× faster |
| sum | 1,024 elements | 1,789.2 | 292.1 | 6.13× faster |
| deg2rad | 1,024 elements | 2,021.9 | 329.4 | 6.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 700.0 | 6.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 78,830.0 | 12,765.0 | 6.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,150.0 | 1,800.0 | 6.19× faster |
| radians | 1,024 elements | 2,016.7 | 324.9 | 6.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,005.0 | 320.0 | 6.27× faster |
| around | 3 elements | 1,254.5 | 200.0 | 6.27× faster |
| Array method: mean | 3 elements | 2,415.5 | 384.0 | 6.29× faster |
| operator.matmul | 3 elements | 945.5 | 148.5 | 6.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,430.0 | 1,160.0 | 6.41× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,360.0 | 520.0 | 6.46× faster |
| Output reuse: amin | 8 × 3, float64 | 2,405.0 | 370.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 2,405.0 | 370.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,350.0 | 10,820.0 | 6.50× faster |
| ravel multi index | 1,024 elements | 6,457.5 | 992.0 | 6.51× faster |
| std | 1,024 elements | 12,845.5 | 1,961.0 | 6.55× faster |
| Array method: all | 3 elements | 1,335.4 | 203.3 | 6.57× faster |
| nansum | 1,024 elements, finite/NaN | 10,926.0 | 1,662.0 | 6.57× faster |
| zeros like: dtype=bool | 512 elements | 1,450.0 | 220.0 | 6.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,030.0 | 760.0 | 6.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,600.0 | 4,000.0 | 6.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,425.0 | 510.0 | 6.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,335.0 | 5,250.0 | 6.73× faster |
| diagflat | 32 elements | 5,012.0 | 743.5 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,560.0 | 230.0 | 6.78× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,480.0 | 510.0 | 6.82× faster |
| ones | 1,024 elements | 1,221.5 | 177.9 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| Arguments: unique options | 512 elements | 35,995.0 | 5,215.0 | 6.90× faster |
| argwhere | 1,024 elements | 7,106.7 | 1,027.2 | 6.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,010.0 | 290.0 | 6.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,710.0 | 390.0 | 6.95× faster |
| zeros like: dtype=bool | 8 elements | 1,325.0 | 190.0 | 6.97× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 205.0 | 7.02× faster |
| tile | 1,024 elements | 3,630.5 | 516.5 | 7.03× faster |
| Array method: any | 1,024 elements | 2,689.0 | 379.5 | 7.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,275.0 | 740.0 | 7.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,393.5 | 192.0 | 7.26× faster |
| indices | 2 × 2 | 2,609.0 | 357.0 | 7.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,730.0 | 920.0 | 7.32× faster |
| Output reuse: sum | 8 × 3, float64 | 2,195.0 | 300.0 | 7.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,830.0 | 250.0 | 7.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,540.0 | 210.0 | 7.33× faster |
| inner | 3 elements | 973.0 | 132.5 | 7.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 2,150.0 | 7.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,310.0 | 450.0 | 7.36× faster |
| zeros like | 1,024 elements | 1,430.2 | 192.9 | 7.41× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,700.0 | 4,000.0 | 7.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,200.0 | 690.0 | 7.54× faster |
| Output reuse: prod | 8 × 3, float64 | 2,120.0 | 280.0 | 7.57× faster |
| prod | 3 elements | 1,492.5 | 197.0 | 7.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,240.0 | 690.0 | 7.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 334,775.0 | 44,045.0 | 7.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,830.0 | 1,030.0 | 7.60× faster |
| Arguments: interp period | 8 elements | 11,585.0 | 1,515.0 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,210.0 | 670.0 | 7.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,190.0 | 280.0 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 600.0 | 7.83× faster |
| ones like | 1,024 elements | 1,925.0 | 245.5 | 7.84× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,360.0 | 300.0 | 7.87× faster |
| round | 3 elements | 1,096.8 | 139.2 | 7.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,850.0 | 2,000.0 | 7.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| mean | 1,024 elements | 3,403.5 | 424.0 | 8.03× faster |
| random.uniform | 3 elements | 2,048.0 | 255.0 | 8.03× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,640.0 | 450.0 | 8.09× faster |
| linspace: dtype=int64 | 8 samples | 6,710.0 | 820.0 | 8.18× faster |
| cumsum | 3 elements | 1,713.0 | 209.0 | 8.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| linspace | 1,024 elements | 5,884.1 | 700.3 | 8.40× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,770.0 | 210.0 | 8.43× faster |
| outer | 3 elements | 2,251.0 | 265.5 | 8.48× faster |
| unique: return index | 8 elements | 5,860.0 | 690.0 | 8.49× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,040.0 | 240.0 | 8.50× faster |
| hstack | 3 elements | 1,604.7 | 188.0 | 8.54× faster |
| 2D vector dot product | pre-existing rows | 744.3 | 86.8 | 8.57× faster |
| isneginf | 3 elements | 1,543.5 | 179.5 | 8.60× faster |
| ones | 3 elements | 998.9 | 115.4 | 8.66× faster |
| diagflat | 3 elements | 4,607.0 | 530.5 | 8.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,030.0 | 690.0 | 8.74× faster |
| clip | 3 elements | 2,031.6 | 231.2 | 8.79× faster |
| 3D vector dot product | pre-existing rows | 744.0 | 84.2 | 8.84× faster |
| Output reuse: all | 8 × 3, float64 | 2,390.0 | 270.0 | 8.85× faster |
| ptp | 3 elements | 2,554.5 | 285.0 | 8.96× faster |
| any | 3 elements | 2,280.5 | 251.5 | 9.07× faster |
| zeros like | 3 elements | 1,171.6 | 126.8 | 9.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,440.0 | 260.0 | 9.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,195.0 | 660.0 | 9.39× faster |
| dot | 3 elements | 736.0 | 77.7 | 9.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,990.0 | 210.0 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| linspace: dtype=float64 | 8 samples | 5,780.0 | 600.0 | 9.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,860.0 | 190.0 | 9.79× faster |
| interp.periodic | 3 elements | 12,393.5 | 1,263.0 | 9.81× faster |
| amax | 3 elements | 1,357.5 | 136.9 | 9.92× faster |
| amin | 3 elements | 1,347.0 | 135.3 | 9.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,705.0 | 570.0 | 10.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,915.0 | 590.0 | 10.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,875.0 | 2,165.0 | 10.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,935.0 | 2,260.0 | 10.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,235.0 | 220.0 | 10.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,115.0 | 2,170.0 | 10.19× faster |
| nanmax | 3 elements, finite/NaN | 3,058.0 | 298.5 | 10.24× faster |
| Output reuse: all | 512 × 3, float64 | 10,570.0 | 1,030.0 | 10.26× faster |
| cumprod | 3 elements | 1,504.9 | 145.9 | 10.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,555.0 | 5,450.0 | 10.56× faster |
| isposinf | 3 elements | 1,986.0 | 187.5 | 10.59× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,460.0 | 230.0 | 10.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,500.0 | 420.0 | 10.71× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,815.0 | 5,395.0 | 10.72× faster |
| sum | 3 elements | 1,392.8 | 129.1 | 10.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,470.0 | 410.0 | 10.90× faster |
| unique: axis=0, return counts | 512 × 2 | 242,030.0 | 22,170.0 | 10.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,600.0 | 1,700.0 | 10.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,600.0 | 1,700.0 | 10.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,685.0 | 5,515.0 | 11.00× faster |
| linspace: dtype=bool | 8 samples | 6,095.0 | 550.0 | 11.08× faster |
| 3D vector squared length | pre-existing rows | 827.9 | 74.4 | 11.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,515.0 | 5,410.0 | 11.19× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,490.0 | 5,400.0 | 11.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,590.0 | 5,315.0 | 11.21× faster |
| 2D vector squared length | pre-existing rows | 838.2 | 74.0 | 11.33× faster |
| squared length | 3 elements | 793.1 | 69.7 | 11.38× faster |
| mean | 3 elements | 2,829.0 | 246.5 | 11.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,770.0 | 1,630.0 | 11.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,275.0 | 5,665.0 | 11.52× faster |
| nansum | 3 elements, finite/NaN | 4,434.0 | 383.5 | 11.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,590.0 | 310.0 | 11.58× faster |
| unique: axis=0, return index | 512 × 2 | 257,315.0 | 22,180.0 | 11.60× faster |
| linspace: endpoint=False | 8 samples | 4,790.0 | 410.0 | 11.68× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,410.0 | 5,580.0 | 11.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,635.0 | 310.0 | 11.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,740.0 | 230.0 | 11.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,655.0 | 22,600.0 | 12.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,850.0 | 1,200.0 | 12.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,600.0 | 1,500.0 | 12.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,600.0 | 1,500.0 | 12.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 1,200.0 | 13.25× faster |
| linspace: retstep=True | 8 samples | 5,435.0 | 410.0 | 13.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.0 | 1,100.0 | 13.45× faster |
| tile | 3 elements | 2,947.5 | 218.5 | 13.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,900.0 | 1,100.0 | 13.55× faster |
| unravel index | 1,024 elements | 16,508.5 | 1,194.5 | 13.82× faster |
| distance | 3 elements | 1,930.4 | 138.7 | 13.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,750.0 | 1,100.0 | 14.32× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,010.0 | 280.0 | 14.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 1,100.0 | 14.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,270.0 | 4,225.0 | 14.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,000.0 | 1,100.0 | 14.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,660.0 | 4,440.0 | 14.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,905.0 | 4,315.0 | 14.58× faster |
| 3D vector squared distance | pre-existing rows | 1,361.1 | 93.2 | 14.60× faster |
| 3D vector distance | pre-existing rows | 2,148.8 | 147.0 | 14.62× faster |
| roll | 1,024 elements | 8,628.0 | 584.0 | 14.77× faster |
| squared distance | 3 elements | 1,286.7 | 86.4 | 14.89× faster |
| any | 1,024 elements | 3,763.5 | 252.5 | 14.90× faster |
| all | 3 elements | 2,127.8 | 142.2 | 14.96× faster |
| linalg.norm | 3 elements | 1,322.3 | 87.6 | 15.09× faster |
| 3D vector length (norm) | pre-existing rows | 1,460.6 | 96.3 | 15.17× faster |
| argwhere | 3 elements | 2,221.6 | 146.4 | 15.17× faster |
| 2D vector distance | pre-existing rows | 2,190.0 | 144.0 | 15.21× faster |
| 2D vector squared distance | pre-existing rows | 1,377.9 | 90.5 | 15.23× faster |
| 2D vector length (norm) | pre-existing rows | 1,451.2 | 95.0 | 15.28× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,030.0 | 4,120.0 | 15.30× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,080.0 | 200.0 | 15.40× faster |
| determinant | 3 × 3 | 2,888.3 | 182.7 | 15.81× faster |
| Output reuse: mean | 8 × 3, float64 | 4,940.0 | 300.0 | 16.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,800.0 | 230.0 | 16.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,050.0 | 900.0 | 16.72× faster |
| normalize | 3 elements | 2,231.1 | 133.4 | 16.72× faster |
| Output reuse: var | 8 × 3, float64 | 11,840.0 | 700.0 | 16.91× faster |
| linalg.det | 3 × 3 | 3,116.6 | 180.9 | 17.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,920.0 | 1,090.0 | 17.36× faster |
| unique: return counts | 8 elements | 10,490.0 | 600.0 | 17.48× faster |
| nanmin | 3 elements, finite/NaN | 3,048.0 | 170.0 | 17.93× faster |
| 3D vector normalization | pre-existing rows | 2,394.5 | 133.5 | 17.94× faster |
| random.randint | 3 elements | 5,790.5 | 319.5 | 18.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: std | 8 × 3, float64 | 12,370.0 | 680.0 | 18.19× faster |
| roll | 3 elements | 7,926.0 | 435.5 | 18.20× faster |
| 2D vector normalization | pre-existing rows | 2,417.7 | 132.0 | 18.32× faster |
| Output reuse: any | 512 × 3, float64 | 9,840.0 | 530.0 | 18.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,200.0 | 800.0 | 19.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,890.0 | 250.0 | 19.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,650.0 | 800.0 | 19.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 800.0 | 19.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,965.0 | 300.0 | 19.88× faster |
| linspace | 3 elements | 4,728.6 | 237.3 | 19.93× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,355.0 | 1,015.0 | 20.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,050.0 | 800.0 | 20.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,700.0 | 650.0 | 21.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,165.0 | 2,675.0 | 21.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,050.0 | 700.0 | 21.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,325.0 | 2,690.0 | 21.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,050.0 | 600.0 | 21.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,300.0 | 700.0 | 21.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,570.0 | 2,630.0 | 21.89× faster |
| Arguments: unique equal nan | 8 elements | 10,535.0 | 480.0 | 21.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,250.0 | 600.0 | 22.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,600.0 | 600.0 | 22.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,950.0 | 2,560.0 | 23.03× faster |
| Arguments: unique options | 8 elements | 19,915.0 | 860.0 | 23.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,605.0 | 530.0 | 23.78× faster |
| Arguments: var correction | 8 × 3, float64 | 11,710.0 | 480.0 | 24.40× faster |
| Array protocol: contains | 3 int64 elements | 1,710.0 | 68.7 | 24.89× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,235.0 | 515.0 | 25.70× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,910.0 | 460.0 | 25.89× faster |
| isclose | 3 elements | 15,940.0 | 596.0 | 26.74× faster |
| unique | 3 elements | 7,500.0 | 276.0 | 27.17× faster |
| Arguments: std correction | 8 × 3, float64 | 12,515.0 | 460.0 | 27.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,545.0 | 450.0 | 27.88× faster |
| std | 3 elements | 10,762.0 | 315.0 | 34.17× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 47,680.0 | 1,070.0 | 44.56× faster |
| unique: axis=0, return index | 8 × 2 | 36,625.0 | 720.0 | 50.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 55,750.0 | 1,030.0 | 54.13× faster |
| unique: axis=0, return counts | 8 × 2 | 43,800.0 | 725.0 | 60.41× faster |
| allclose | 3 elements | 18,626.5 | 279.0 | 66.76× faster |
| cross | 3 elements | 16,721.0 | 131.6 | 127.06× faster |
| 3D vector cross product | pre-existing rows | 18,792.0 | 144.8 | 129.78× faster |
| Array protocol: repr | 3 int64 elements | 22,126.5 | 106.8 | 207.18× faster |
| coplanar | 4 points | 26,859.0 | 77.5 | 346.57× faster |
| coplanar | 1,024 points | 1,475,982.0 | 2,329.0 | 633.74× faster |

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
