# nvarray full benchmark (amd64, windows)

**2026-12-15 20:30 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1966/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.1 | 66.5 | 1.25× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,355.0 | 1,660.0 | 1.23× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 7,620.0 | 8,745.0 | 1.15× slower |
| greater **NumPy wins** | 1,024 elements | 695.0 | 789.1 | 1.14× slower |
| less **NumPy wins** | 1,024 elements | 731.9 | 799.5 | 1.09× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,800.0 | 1.09× slower |
| greater equal **NumPy wins** | 1,024 elements | 736.3 | 799.0 | 1.09× slower |
| not equal **NumPy wins** | 1,024 elements | 715.1 | 766.6 | 1.07× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,550.0 | 3,800.0 | 1.07× slower |
| equal **NumPy wins** | 1,024 elements | 771.8 | 825.0 | 1.07× slower |
| divmod **NumPy wins** | 1,024 elements | 14,573.0 | 15,528.0 | 1.07× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,370.0 | 19,545.0 | 1.06× slower |
| power **NumPy wins** | 1,024 elements | 17,921.5 | 18,972.5 | 1.06× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 535.0 | 565.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 91.5 | 95.5 | 1.04× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 17,154.0 | 17,842.0 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 6,026.0 | 6,248.0 | 1.04× slower |
| less equal **NumPy wins** | 1,024 elements | 744.8 | 768.8 | 1.03× slower |
| arcsin **NumPy wins** | 1,024 elements | 7,336.5 | 7,563.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,860.0 | 28,660.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 91.5 | 94.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,800.0 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,980.0 | 8,155.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 9,600.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 93.0 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,045.0 | 10,205.0 | 1.02× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,075.0 | 22,360.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.8 | 53.2 | 1.01× slower |
| arcsinh **NumPy wins** | 1,024 elements | 20,831.5 | 20,918.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,900.0 | same speed |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,920.0 | 74,490.0 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 7,970.0 | 7,910.0 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,365.0 | 10,260.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,570.0 | 74,685.0 | 1.01× faster |
| random.uniform | 1,024 elements | 11,183.0 | 11,034.5 | 1.01× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,331.5 | 56,539.5 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,050.0 | 12,800.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 9,700.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,700.0 | 1.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 740.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,700.0 | 13,310.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,670.0 | 12,290.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 9,200.0 | 1.03× faster |
| arctan2 | 1,024 elements | 13,655.0 | 13,202.0 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,680.0 | 8,380.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,350.0 | 3,230.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 106.6 | 102.5 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,870.0 | 26,700.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 6,555.0 | 6,260.0 | 1.05× faster |
| sinh | 1,024 elements | 9,039.0 | 8,617.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 10,000.0 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 9,010.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 18,100.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,700.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,730.0 | 9,230.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,600.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 3,500.0 | 1.06× faster |
| log1p | 1,024 elements | 8,166.0 | 7,702.5 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,310.0 | 7,830.0 | 1.06× faster |
| pow | 1,024 elements | 18,947.0 | 17,813.0 | 1.06× faster |
| exp | 1,024 elements | 6,166.0 | 5,791.5 | 1.06× faster |
| log2 | 1,024 elements | 10,512.5 | 9,871.0 | 1.06× faster |
| Output reuse: cos | 512 × 3, float64 | 4,740.0 | 4,445.0 | 1.07× faster |
| sin out | 512 elements | 3,090.0 | 2,890.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,800.0 | 18,500.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,920.0 | 6,457.5 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,325.0 | 18,930.0 | 1.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,025.0 | 22,370.0 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,750.0 | 9,000.0 | 1.08× faster |
| log10 | 1,024 elements | 7,268.0 | 6,699.5 | 1.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,940.0 | 78,150.0 | 1.09× faster |
| tan | 1,024 elements | 6,300.9 | 5,729.4 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,225.0 | 74,510.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,539.5 | 81,870.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,637.5 | 63,737.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,650.0 | 8,700.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| interp | 1,024 elements | 7,930.5 | 7,135.0 | 1.11× faster |
| arctan | 1,024 elements | 6,263.5 | 5,629.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 339.1 | 303.8 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,182.0 | 69,084.0 | 1.12× faster |
| hypot | 1,024 elements | 5,479.4 | 4,889.2 | 1.12× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 865.0 | 1.12× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 865.0 | 1.12× faster |
| operator.divmod | 1,024 elements | 9,340.7 | 8,308.1 | 1.12× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,425.0 | 5,710.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,600.0 | 9,400.0 | 1.13× faster |
| arccos | 1,024 elements | 6,782.8 | 6,009.4 | 1.13× faster |
| Output reuse: equal | 512 × 3, float64 | 1,030.0 | 905.0 | 1.14× faster |
| cos | 1,024 elements | 4,594.0 | 4,032.4 | 1.14× faster |
| sin | 1,024 elements | 4,256.5 | 3,735.2 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,215.0 | 5,420.0 | 1.15× faster |
| integer divmod | 1,024 elements, int64 | 9,294.1 | 8,097.2 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 208.0 | 180.5 | 1.15× faster |
| logical not | 1,024 elements | 1,238.3 | 1,067.4 | 1.16× faster |
| integer equal | 1,024 elements, int64 | 784.8 | 676.4 | 1.16× faster |
| random.rand | 1,024 elements | 10,031.5 | 8,624.0 | 1.16× faster |
| Array method: tobytes | 1,024 elements | 257.6 | 221.1 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,750.0 | 3,200.0 | 1.17× faster |
| floor divide | 1,024 elements | 14,695.5 | 12,509.0 | 1.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 840.0 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 610.0 | 1.18× faster |
| left shift | 1,024 elements | 1,634.6 | 1,376.1 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 806.2 | 673.4 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,719.8 | 2,261.0 | 1.20× faster |
| Array method: transpose | 3 elements | 252.5 | 209.5 | 1.21× faster |
| logical and | 1,024 elements | 1,580.6 | 1,306.0 | 1.21× faster |
| Output reuse: sin | 512 × 3, float64 | 5,230.0 | 4,320.0 | 1.21× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 3,400.0 | 1.22× faster |
| integer greater | 1,024 elements, int64 | 888.9 | 727.6 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 880.0 | 720.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 807.3 | 660.4 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 1,580.0 | 1,290.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 4,000.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,100.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,400.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,500.0 | 1.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,170.0 | 5,020.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 780.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,400.0 | 1.24× faster |
| integer less | 1,024 elements, int64 | 802.1 | 645.8 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 660.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| integer less equal | 1,024 elements, int64 | 861.5 | 690.3 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,330.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 900.0 | 720.0 | 1.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 980.0 | 780.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 257.0 | 204.5 | 1.26× faster |
| operator.left shift | 1,024 elements | 1,706.5 | 1,349.8 | 1.26× faster |
| trunc | 1,024 elements | 820.0 | 647.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,100.0 | 4,800.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 7,300.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,270.0 | 5,660.0 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.5 | 137.0 | 1.29× faster |
| vecdot | 1,024 elements | 1,040.5 | 807.5 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 17,700.0 | 1.29× faster |
| Array method: tolist | 3 elements | 157.6 | 121.8 | 1.29× faster |
| Output reuse: trunc | 512 × 3, float64 | 855.0 | 660.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,940.0 | 12,280.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 10,700.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 530.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,700.0 | 19,700.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,550.0 | 18,800.0 | 1.31× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 16,850.0 | 12,900.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,900.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,900.0 | 1.31× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,100.0 | 17,650.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 16,020.0 | 12,240.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,800.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 868.8 | 659.9 | 1.32× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 600.0 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,100.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,100.0 | 18,200.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,350.0 | 17,600.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,500.0 | 18,400.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,400.0 | 1.33× faster |
| integer operator.not equal | 1,024 elements, int64 | 904.0 | 676.7 | 1.34× faster |
| maximum | 1,024 elements | 815.9 | 608.4 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 7,600.0 | 1.34× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 11,400.0 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 17,000.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,650.0 | 10,800.0 | 1.36× faster |
| flip | 3 elements | 580.0 | 427.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 7,200.0 | 1.36× faster |
| integer operator.equal | 1,024 elements, int64 | 900.2 | 661.3 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,300.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| bincount | 1,024 elements | 1,614.0 | 1,176.5 | 1.37× faster |
| Output reuse: invert | 512 × 3, int64 | 1,250.0 | 910.0 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 909.7 | 661.0 | 1.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 10,600.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 915.4 | 663.1 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 130.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,600.0 | 1.39× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,800.0 | 1.39× faster |
| integer operator.greater | 1,024 elements, int64 | 916.5 | 659.1 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 430.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,350.0 | 7,400.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| minimum | 1,024 elements | 839.9 | 599.2 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| Array method: reshape | 1,024 elements | 218.9 | 155.7 | 1.41× faster |
| fmin | 1,024 elements | 947.5 | 672.0 | 1.41× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 395.0 | 1.42× faster |
| isfinite | 1,024 elements | 993.5 | 700.5 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,376.0 | 2,379.9 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,650.0 | 6,800.0 | 1.42× faster |
| float64 | scalar 1,024 | 132.0 | 93.0 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 11,200.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 6,900.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 4,500.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 420.0 | 1.43× faster |
| fmax | 1,024 elements | 888.0 | 621.5 | 1.43× faster |
| divide | 1,024 elements | 1,102.0 | 768.2 | 1.43× faster |
| float64 | scalar 3 | 131.5 | 91.5 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,600.0 | 7,350.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,700.0 | 1.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 3,800.0 | 1.45× faster |
| ceil | 1,024 elements | 854.9 | 590.6 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,550.0 | 12,800.0 | 1.45× faster |
| Output reuse: rint | 512 × 3, float64 | 870.0 | 600.0 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 11,100.0 | 1.45× faster |
| iterable | 1,024 elements | 136.0 | 93.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,500.0 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,950.0 | 1.46× faster |
| copysign | 1,024 elements | 2,901.5 | 1,988.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,600.0 | 1.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 30,305.0 | 20,725.0 | 1.46× faster |
| fmin.different | 1,024 elements | 901.0 | 616.0 | 1.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,840.0 | 1,940.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,800.0 | 14,200.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,850.0 | 1,945.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 12,700.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,100.0 | 13,600.0 | 1.48× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| iterable | 3 elements | 137.5 | 92.5 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,780.0 | 3,200.0 | 1.49× faster |
| pow | 3 elements | 492.1 | 329.4 | 1.49× faster |
| subtract | 3 elements | 436.7 | 292.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 13,500.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| true divide | 1,024 elements | 1,212.3 | 807.5 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 365.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 4,500.0 | 1.51× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,250.0 | 1.51× faster |
| random.seed | seed value | 1,579.0 | 1,043.5 | 1.51× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 10,300.0 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 906.4 | 598.3 | 1.51× faster |
| power | 3 elements | 477.9 | 314.2 | 1.52× faster |
| operator.right shift | 1,024 elements | 2,121.9 | 1,394.5 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 10,900.0 | 1.52× faster |
| operator.floordiv | 1,024 elements | 8,126.7 | 5,330.3 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 4,000.0 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 840.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,900.0 | 13,600.0 | 1.54× faster |
| right shift | 1,024 elements | 2,208.4 | 1,435.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 4,400.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,100.0 | 14,250.0 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 12,300.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,400.0 | 14,400.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 6,250.0 | 4,000.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 1,030.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,350.0 | 1,500.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| sqrt | 1,024 elements | 1,182.7 | 753.5 | 1.57× faster |
| bitwise and | 1,024 elements | 1,047.0 | 666.3 | 1.57× faster |
| isinf | 3 elements | 445.0 | 283.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| Array method: ravel | 3 elements | 149.5 | 94.8 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,868.0 | 1,183.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 3,800.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 3,800.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,600.0 | 12,400.0 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 33,865.0 | 21,390.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,100.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 3,500.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 555.0 | 350.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| invert | 1,024 elements | 1,022.9 | 644.3 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,945.0 | 3,110.0 | 1.59× faster |
| Array method: reshape | 3 elements | 218.8 | 137.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,700.0 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,795.0 | 4,230.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,610.0 | 1,000.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 16,150.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 1,330.0 | 820.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,900.0 | 15,950.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,600.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 151.5 | 93.2 | 1.63× faster |
| sqrt out | 512 elements | 830.0 | 510.0 | 1.63× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,900.0 | 12,200.0 | 1.63× faster |
| atleast 1d | 3 elements | 302.0 | 185.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 302.0 | 185.0 | 1.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,920.0 | 2,400.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 16,100.0 | 1.63× faster |
| integer floor divide | 1,024 elements, int64 | 8,560.3 | 5,235.9 | 1.63× faster |
| logical xor | 1,024 elements | 2,196.4 | 1,343.4 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,650.0 | 1,620.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,650.0 | 3,450.0 | 1.64× faster |
| around.decimals | 1,024 elements | 4,153.0 | 2,534.5 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,500.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,850.0 | 16,350.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,850.0 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,650.0 | 11,900.0 | 1.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,400.0 | 12,350.0 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 460.0 | 1.65× faster |
| integer operator.invert | 1,024 elements, int64 | 1,116.3 | 675.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,720.0 | 1,040.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,200.0 | 17,050.0 | 1.65× faster |
| frombuffer.writable | 3 elements | 263.0 | 159.0 | 1.65× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,440.0 | 870.0 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 260.0 | 157.0 | 1.66× faster |
| rint | 1,024 elements | 790.0 | 477.0 | 1.66× faster |
| add | 3 elements | 433.9 | 261.6 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,500.0 | 17,750.0 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,580.0 | 950.0 | 1.66× faster |
| bitwise invert | 1,024 elements | 1,073.8 | 645.0 | 1.66× faster |
| add | 1,024 elements | 792.7 | 475.9 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 4,200.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,050.0 | 16,800.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 760.0 | 1.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,600.0 | 14,100.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,100.0 | 12,600.0 | 1.67× faster |
| mod | 3 elements | 479.2 | 285.5 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| random.randint | 1,024 elements | 14,115.5 | 8,390.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 4,100.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,350.0 | 14,450.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 3,500.0 | 1.69× faster |
| Arguments: fromiter count | 512 Python integers | 9,620.0 | 5,705.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,450.0 | 13,900.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,050.0 | 2,400.0 | 1.69× faster |
| round.decimals | 1,024 elements | 4,169.5 | 2,470.0 | 1.69× faster |
| Output reuse: isfinite | 512 × 3, float64 | 760.0 | 450.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 3,550.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,150.0 | 16,650.0 | 1.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,000.0 | 13,600.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 1,590.0 | 940.0 | 1.69× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| bitwise not | 1,024 elements | 1,091.5 | 644.2 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,200.0 | 1,880.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,700.0 | 12,100.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,900.0 | 12,800.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,850.0 | 4,000.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| remainder | 3 elements | 496.6 | 289.3 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 11,300.0 | 1.72× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| arange | 1,024 elements | 851.3 | 494.5 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 3,600.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 13,700.0 | 1.73× faster |
| frombuffer | 1,024 elements | 272.5 | 157.5 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,188.2 | 2,417.8 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,600.0 | 3,800.0 | 1.74× faster |
| frombuffer | 3 elements | 271.5 | 156.0 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,915.0 | 1,670.0 | 1.75× faster |
| integer true divide | 1,024 elements, int64 | 2,780.7 | 1,589.5 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 1,120.0 | 640.0 | 1.75× faster |
| fromiter | 1,024 elements | 21,496.0 | 12,257.5 | 1.75× faster |
| floor | 1,024 elements | 775.3 | 441.7 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,400.0 | 13,900.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| fmin | 3 elements | 460.0 | 260.5 | 1.77× faster |
| multiply | 1,024 elements | 789.7 | 446.3 | 1.77× faster |
| negative | 1,024 elements | 704.8 | 397.9 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,150.0 | 4,600.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,850.0 | 3,300.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,100.0 | 11,900.0 | 1.77× faster |
| integer remainder | 1,024 elements, int64 | 7,559.6 | 4,259.3 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 1,064.3 | 599.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 480.0 | 270.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,700.0 | 14,455.0 | 1.78× faster |
| logical or | 1,024 elements | 1,601.7 | 900.8 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,340.0 | 7,500.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,200.0 | 13,600.0 | 1.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,365.0 | 14,800.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 11,300.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,650.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 10,600.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,950.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,400.0 | 1.80× faster |
| empty | 3 elements | 190.8 | 106.1 | 1.80× faster |
| var | 1,024 elements | 12,127.0 | 6,739.0 | 1.80× faster |
| zeros | 3 elements | 190.6 | 105.9 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,080.0 | 600.0 | 1.80× faster |
| floor divide | 3 elements | 495.8 | 275.2 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,101.7 | 611.4 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| interp.periodic | 1,024 elements | 50,081.5 | 27,612.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| copysign | 3 elements | 441.5 | 242.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| sign | 1,024 elements | 1,565.7 | 856.1 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,850.0 | 1.84× faster |
| fmax | 3 elements | 457.0 | 248.5 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 2,667.0 | 1,450.1 | 1.84× faster |
| isinf | 1,024 elements | 907.0 | 493.0 | 1.84× faster |
| zeros | 1,024 elements | 331.9 | 180.4 | 1.84× faster |
| nvarray | 3 elements | 203.9 | 110.6 | 1.84× faster |
| bitwise xor | 1,024 elements | 1,262.0 | 683.6 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| flip | 1,024 elements | 541.0 | 292.5 | 1.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,800.0 | 17,190.0 | 1.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| operator.xor | 1,024 elements | 1,215.8 | 657.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 971.2 | 524.4 | 1.85× faster |
| remainder | 1,024 elements | 14,976.0 | 8,084.8 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,500.0 | 3,500.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| fabs | 3 elements | 406.0 | 218.5 | 1.86× faster |
| integer mod | 1,024 elements, int64 | 7,939.7 | 4,270.3 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,680.4 | 1,977.9 | 1.86× faster |
| divide | 3 elements | 424.4 | 227.8 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| ndim | 1,024 elements | 222.0 | 119.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 481.6 | 258.1 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,267.4 | 678.9 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,119.9 | 598.3 | 1.87× faster |
| square | 3 elements | 413.0 | 220.5 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| in-place power | 1,024 elements | 1,500.0 | 800.0 | 1.88× faster |
| multiply | 3 elements | 434.4 | 231.6 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| ndim | 3 elements | 222.0 | 118.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,350.0 | 5,500.0 | 1.88× faster |
| unique | 1,024 elements | 15,995.0 | 8,487.8 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,618.3 | 858.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| in-place mod | 1,024 elements | 10,000.0 | 5,300.0 | 1.89× faster |
| size | 1,024 elements | 267.0 | 141.5 | 1.89× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,204.9 | 4,347.5 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,735.5 | 1,448.9 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,700.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,450.0 | 13,450.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: transpose axes | 512 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| mod | 1,024 elements | 14,986.0 | 7,880.1 | 1.90× faster |
| Output reuse: abs | 512 × 3, float64 | 875.0 | 460.0 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,241.7 | 3,803.7 | 1.90× faster |
| size | 3 elements | 267.5 | 140.5 | 1.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| diagonal | 32 × 32 | 745.0 | 391.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| nvarray | 1,024 elements | 351.0 | 184.0 | 1.91× faster |
| squeeze | 1 × 3 | 393.0 | 206.0 | 1.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,200.0 | 1.91× faster |
| trunc | 3 elements | 458.5 | 240.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 670.0 | 350.0 | 1.91× faster |
| linspace: retstep=True | 512 samples | 7,525.0 | 3,930.0 | 1.91× faster |
| empty like | 3 elements | 331.5 | 173.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,600.0 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,780.0 | 7,180.0 | 1.92× faster |
| Array method: max | 1,024 elements | 910.7 | 473.6 | 1.92× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,750.0 | 910.0 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,150.0 | 3,700.0 | 1.93× faster |
| concatenate | 3 elements | 783.5 | 405.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,300.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 3,300.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 12,900.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,950.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 585.0 | 300.0 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,250.0 | 1.96× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 481.8 | 245.8 | 1.96× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,675.0 | 12,065.0 | 1.96× faster |
| isscalar | 1,024 elements | 648.0 | 330.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 3,150.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,700.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 410.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 480.5 | 243.1 | 1.98× faster |
| true divide | 3 elements | 545.2 | 275.4 | 1.98× faster |
| arcsinh | 3 elements | 498.5 | 251.5 | 1.98× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,650.0 | 830.0 | 1.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,795.0 | 900.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| isscalar | 3 elements | 648.0 | 324.0 | 2.00× faster |
| rint | 3 elements | 416.5 | 208.0 | 2.00× faster |
| sinh | 3 elements | 447.0 | 222.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 492.7 | 244.6 | 2.01× faster |
| diagonal | 1 × 3 | 785.0 | 389.5 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,795.0 | 890.0 | 2.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,230.0 | 14,910.0 | 2.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 488.3 | 240.6 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| absolute | 1,024 elements | 736.1 | 361.8 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 2,600.0 | 2.04× faster |
| subtract | 1,024 elements | 1,028.5 | 504.2 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,550.0 | 3,200.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| fmin.different | 3 elements | 434.0 | 211.5 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 985.0 | 480.0 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| var | 3 elements | 10,380.0 | 5,043.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Array method: flatten | 3 elements | 324.2 | 157.1 | 2.06× faster |
| Array method: min | 1,024 elements | 933.9 | 451.4 | 2.07× faster |
| concatenate | 1,024 elements | 1,278.0 | 617.0 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,800.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,010.0 | 970.0 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 494.9 | 238.3 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,650.0 | 3,200.0 | 2.08× faster |
| array equal | 1,024 elements | 2,340.5 | 1,124.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,300.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,300.0 | 2.09× faster |
| normalize | 1,024 elements | 3,395.0 | 1,626.2 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,700.0 | 2.09× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,910.0 | 1,870.0 | 2.09× faster |
| empty | 1,024 elements | 239.0 | 114.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| arcsin | 3 elements | 461.0 | 219.5 | 2.10× faster |
| arctan | 3 elements | 438.5 | 208.5 | 2.10× faster |
| square | 1,024 elements | 779.5 | 370.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| logical xor | 3 elements | 435.8 | 206.6 | 2.11× faster |
| exp | 3 elements | 458.0 | 217.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| expm1 | 3 elements | 461.0 | 218.0 | 2.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 12,200.0 | 2.11× faster |
| abs | 1,024 elements | 744.0 | 351.8 | 2.11× faster |
| Arguments: fromiter count | 8 Python integers | 910.0 | 430.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,400.0 | 2.12× faster |
| Array method: copy | 3 elements | 288.4 | 136.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| fromiter | 3 elements | 724.0 | 341.0 | 2.12× faster |
| bitwise or | 1,024 elements | 1,164.2 | 548.2 | 2.12× faster |
| log2 | 3 elements | 470.0 | 221.0 | 2.13× faster |
| log1p | 3 elements | 468.0 | 220.0 | 2.13× faster |
| logical or | 3 elements | 435.0 | 204.2 | 2.13× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 380.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 3,000.0 | 2.13× faster |
| ceil | 3 elements | 429.4 | 201.2 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 8,700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,450.0 | 11,900.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 441.7 | 206.0 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,630.0 | 760.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,800.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,400.0 | 11,800.0 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 6,077.3 | 2,813.2 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,850.0 | 2.16× faster |
| degrees | 3 elements | 397.4 | 183.7 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 11,600.0 | 2.16× faster |
| rad2deg | 3 elements | 389.7 | 180.1 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Output reuse: stack | 512 × 3, float64 | 9,050.0 | 4,170.0 | 2.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,575.0 | 1,185.0 | 2.17× faster |
| log | 3 elements | 460.0 | 211.5 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,800.0 | 9,100.0 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,950.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,200.0 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 1,135.0 | 520.0 | 2.18× faster |
| deg2rad | 3 elements | 415.7 | 190.2 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| array | 3 elements | 407.5 | 186.1 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,170.0 | 2,360.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,100.0 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 720.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 455.3 | 207.1 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 3,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| radians | 3 elements | 394.1 | 178.5 | 2.21× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,970.0 | 14,475.0 | 2.21× faster |
| bitwise xor | 3 elements | 427.6 | 193.5 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| signbit | 1,024 elements | 913.0 | 413.0 | 2.21× faster |
| Output reuse: take | 8 × 3, float64 | 1,950.0 | 880.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,750.0 | 2.22× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 845.0 | 380.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,750.0 | 2.23× faster |
| integer multiply | 1,024 elements, int64 | 1,158.9 | 519.8 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,100.0 | 11,700.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 392.0 | 175.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,200.0 | 12,600.0 | 2.24× faster |
| Arguments: take clip | 8 × 3, float64 | 1,410.0 | 630.0 | 2.24× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,525.0 | 680.0 | 2.24× faster |
| matmul | 1,024 elements | 1,091.5 | 486.3 | 2.24× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 690.0 | 2.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,170.0 | 1,410.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,670.0 | 740.0 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| Output reuse: floor | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.0 | 11,350.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,700.0 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 456.5 | 200.7 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,200.0 | 8,000.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 2,000.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| atleast 2d | 1,024 elements | 619.0 | 271.5 | 2.28× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,300.0 | 2,760.0 | 2.28× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,530.0 | 670.0 | 2.28× faster |
| atleast 2d | 3 elements | 620.5 | 271.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| nonzero | 3 elements | 620.5 | 271.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,700.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 550.0 | 240.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 16,020.0 | 6,980.0 | 2.30× faster |
| Output reuse: amin | 512 × 3, float64 | 15,610.0 | 6,800.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 432.0 | 188.1 | 2.30× faster |
| empty like | 1,024 elements | 382.5 | 166.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,500.0 | 12,400.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| left shift | 3 elements | 426.5 | 185.4 | 2.30× faster |
| integer less equal | 3 elements, int64 | 417.9 | 181.4 | 2.30× faster |
| integer less | 3 elements, int64 | 429.1 | 186.2 | 2.30× faster |
| arctan2 | 3 elements | 466.2 | 201.9 | 2.31× faster |
| signbit | 3 elements | 375.5 | 162.5 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| cumprod | 1,024 elements | 5,037.0 | 2,172.6 | 2.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,440.0 | 620.0 | 2.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,185.0 | 510.0 | 2.32× faster |
| less equal | 3 elements | 445.4 | 191.2 | 2.33× faster |
| array equiv | 1,024 elements | 2,916.0 | 1,250.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 240.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| greater equal | 3 elements | 441.8 | 189.1 | 2.34× faster |
| right shift | 3 elements | 432.7 | 185.1 | 2.34× faster |
| integer not equal | 3 elements, int64 | 433.3 | 185.3 | 2.34× faster |
| isnan | 1,024 elements | 1,118.0 | 478.0 | 2.34× faster |
| dot | 1,024 elements | 883.6 | 377.7 | 2.34× faster |
| not equal | 3 elements | 438.3 | 187.3 | 2.34× faster |
| bitwise and | 3 elements | 423.2 | 180.8 | 2.34× faster |
| integer mod | 3 elements, int64 | 447.4 | 191.0 | 2.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,182.0 | 504.5 | 2.34× faster |
| isfinite | 3 elements | 385.5 | 164.5 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 479.6 | 204.5 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| isnan | 3 elements | 440.0 | 187.0 | 2.35× faster |
| where(condition): 1d | 512 elements | 2,260.0 | 960.0 | 2.35× faster |
| prod | 1,024 elements | 2,540.5 | 1,079.0 | 2.35× faster |
| integer power | 3 elements, int64 | 427.8 | 181.3 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| integer greater | 3 elements, int64 | 440.8 | 186.2 | 2.37× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,187.0 | 923.2 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| integer remainder | 3 elements, int64 | 448.7 | 188.3 | 2.38× faster |
| integer pow | 3 elements, int64 | 434.2 | 182.2 | 2.38× faster |
| Array method: astype | 1,024 elements | 1,114.2 | 467.3 | 2.38× faster |
| less | 3 elements | 451.4 | 189.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,335.5 | 558.1 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| argmax | 1,024 elements | 1,325.0 | 552.0 | 2.40× faster |
| integer pow | 1,024 elements, int64 | 2,212.9 | 920.7 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 465.0 | 2.41× faster |
| equal | 3 elements | 461.8 | 191.1 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 484.2 | 200.1 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 2,600.0 | 2.42× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,660.0 | 685.0 | 2.42× faster |
| Array method: astype | 3 elements | 384.7 | 158.5 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer multiply | 3 elements, int64 | 433.4 | 178.3 | 2.43× faster |
| copy | 3 elements | 533.5 | 218.5 | 2.44× faster |
| floor | 3 elements | 406.9 | 166.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| logical and | 3 elements | 435.6 | 178.1 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,150.0 | 2,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 550.0 | 2.45× faster |
| hypot | 3 elements | 436.8 | 177.8 | 2.46× faster |
| maximum | 3 elements | 449.5 | 182.9 | 2.46× faster |
| integer subtract | 3 elements, int64 | 434.4 | 176.7 | 2.46× faster |
| minimum | 3 elements | 455.0 | 184.9 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,050.0 | 2.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,550.0 | 625.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| column stack | 1,024 elements | 3,597.0 | 1,436.5 | 2.50× faster |
| integer add | 3 elements, int64 | 428.6 | 171.1 | 2.50× faster |
| integer negative | 1,024 elements, int64 | 768.6 | 306.1 | 2.51× faster |
| operator.matmul | 1,024 elements | 1,038.0 | 412.5 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,590.0 | 630.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| bitwise or | 3 elements | 453.3 | 179.2 | 2.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,050.0 | 1,205.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,540.0 | 2,580.0 | 2.53× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| operator.divmod | 3 elements | 1,163.9 | 457.7 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,339.9 | 917.2 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,785.0 | 1,480.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| around.decimals | 3 elements | 2,750.5 | 1,072.5 | 2.56× faster |
| bitwise not | 3 elements | 397.6 | 154.9 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 4,400.0 | 2.57× faster |
| round.decimals | 3 elements | 2,658.0 | 1,034.5 | 2.57× faster |
| argmax | 3 elements | 1,055.0 | 410.5 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 2,000.0 | 2.58× faster |
| integer divmod | 3 elements, int64 | 1,090.6 | 423.2 | 2.58× faster |
| bincount | 3 elements | 496.5 | 192.5 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 600.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,050.0 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 850.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,850.0 | 2.59× faster |
| greater | 3 elements | 433.6 | 166.9 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| arange | 3 elements | 463.8 | 178.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 310.0 | 2.61× faster |
| transpose | 16 × 64 | 426.0 | 162.5 | 2.62× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,920.0 | 730.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| arccos | 3 elements | 401.7 | 152.4 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| shape | 3 elements | 246.0 | 93.0 | 2.65× faster |
| shape | 1,024 elements | 245.5 | 92.5 | 2.65× faster |
| result type | 3 elements | 234.0 | 88.0 | 2.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,700.0 | 19,800.0 | 2.66× faster |
| operator.floordiv | 3 elements | 501.5 | 188.3 | 2.66× faster |
| result type | 1,024 elements | 233.9 | 87.8 | 2.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 20,300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,550.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| Output reuse: right shift | 8 × 3, int64 | 840.0 | 310.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,900.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| indices | 32 × 32 | 4,252.0 | 1,566.0 | 2.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| count nonzero | 3 elements | 320.0 | 117.5 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| inner | 1,024 elements | 1,149.0 | 420.0 | 2.74× faster |
| Array method: copy | 1,024 elements | 552.1 | 201.8 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| where(condition): 2d | 512 × 2 | 7,355.0 | 2,680.0 | 2.74× faster |
| bitwise invert | 3 elements | 399.2 | 145.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| sin | 3 elements | 394.2 | 143.3 | 2.75× faster |
| tan | 3 elements | 402.0 | 146.1 | 2.75× faster |
| nanmin | 1,024 elements, finite/NaN | 3,440.0 | 1,250.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,961.0 | 11,932.0 | 2.76× faster |
| invert | 3 elements | 399.4 | 144.4 | 2.77× faster |
| integer absolute | 3 elements, int64 | 388.9 | 140.6 | 2.77× faster |
| Arguments: bincount weights | 8 elements | 775.0 | 280.0 | 2.77× faster |
| operator.right shift | 3 elements | 482.9 | 174.4 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| sign | 3 elements | 416.5 | 149.8 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 486.9 | 174.4 | 2.79× faster |
| nanmax | 1,024 elements, finite/NaN | 3,482.0 | 1,247.0 | 2.79× faster |
| unravel index | 3 elements | 905.0 | 324.0 | 2.79× faster |
| transpose | 1 × 3 | 437.5 | 156.5 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| integer negative | 3 elements, int64 | 409.7 | 146.1 | 2.80× faster |
| integer operator.bitwise and | 3 elements, int64 | 475.3 | 169.4 | 2.81× faster |
| operator.xor | 3 elements | 483.1 | 172.0 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| integer positive | 3 elements, int64 | 425.4 | 151.4 | 2.81× faster |
| squared distance | 1,024 elements | 2,382.7 | 846.5 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| Arguments: astype dtype | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,670.0 | 590.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 484.8 | 171.2 | 2.83× faster |
| positive | 3 elements | 396.2 | 139.9 | 2.83× faster |
| logical not | 3 elements | 404.8 | 142.9 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 483.7 | 170.1 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 485.5 | 170.4 | 2.85× faster |
| integer abs | 3 elements, int64 | 399.9 | 140.3 | 2.85× faster |
| Arguments: interp period | 512 elements | 22,745.0 | 7,975.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| integer operator.multiply | 3 elements, int64 | 443.3 | 155.1 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,660.0 | 1,980.0 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 488.1 | 170.5 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 481.6 | 168.1 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 489.2 | 170.4 | 2.87× faster |
| Array protocol: iter | 1,024 int64 elements | 32,939.0 | 11,463.0 | 2.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,750.0 | 2,000.0 | 2.88× faster |
| integer operator.negative | 1,024 elements, int64 | 758.9 | 263.8 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,100.0 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,442.2 | 499.2 | 2.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| integer maximum | 3 elements, int64 | 437.7 | 150.7 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 483.7 | 166.3 | 2.91× faster |
| integer minimum | 3 elements, int64 | 442.7 | 152.1 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 492.5 | 169.2 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,485.0 | 1,190.0 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 468.1 | 159.4 | 2.94× faster |
| Output reuse: divide | 8 × 3, float64 | 705.0 | 240.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,240.0 | 420.0 | 2.95× faster |
| Arguments: searchsorted right | 512 elements | 1,270.0 | 430.0 | 2.95× faster |
| interp.unordered | 1,024 elements | 42,863.0 | 14,489.5 | 2.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| integer operator.subtract | 3 elements, int64 | 478.2 | 160.9 | 2.97× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,770.0 | 930.0 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,110.0 | 370.0 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 409.8 | 136.5 | 3.00× faster |
| Array method: flatten | 1,024 elements | 689.7 | 229.5 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 3,950.0 | 3.01× faster |
| integer add | 1,024 elements, int64 | 1,144.4 | 379.3 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,850.0 | 2,600.0 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 412.5 | 136.2 | 3.03× faster |
| abs | 3 elements | 404.0 | 133.1 | 3.04× faster |
| squared length | 1,024 elements | 1,049.2 | 344.8 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 735.0 | 240.0 | 3.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,750.0 | 1,550.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 750.0 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,550.0 | 4,400.0 | 3.08× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| absolute | 3 elements | 413.1 | 133.3 | 3.10× faster |
| sqrt | 3 elements | 391.4 | 126.2 | 3.10× faster |
| argmin | 1,024 elements | 1,318.0 | 424.0 | 3.11× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,120.0 | 360.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| reshape | 3 elements | 785.5 | 250.5 | 3.14× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 325.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: index range | 512 × 3, float64 | 29,605.0 | 9,395.0 | 3.15× faster |
| Output reuse: positive | 512 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| negative | 3 elements | 412.6 | 130.9 | 3.15× faster |
| operator.left shift | 3 elements | 489.5 | 155.2 | 3.15× faster |
| Array method: prod | 3 elements | 706.5 | 224.0 | 3.15× faster |
| Arguments: tobytes order | 8 × 3, float64 | 505.0 | 160.0 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| in-place bitwise and | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 4,000.0 | 3.17× faster |
| copy | 1,024 elements | 911.5 | 286.5 | 3.18× faster |
| log10 | 3 elements | 674.5 | 212.0 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 7,390.0 | 2,320.0 | 3.19× faster |
| bool | scalar 1,024 | 272.5 | 85.5 | 3.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 586.0 | 183.0 | 3.20× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,710.0 | 1,470.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,730.0 | 1,160.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| intp | scalar 3 | 552.0 | 170.5 | 3.24× faster |
| flatnonzero | 3 elements | 1,151.5 | 354.5 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 568.5 | 175.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 2,210.0 | 680.0 | 3.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| take | 1,024 elements | 4,575.5 | 1,402.0 | 3.26× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 5,600.0 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,660.0 | 1,120.0 | 3.27× faster |
| Array method: all | 1,024 elements | 2,622.5 | 802.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 4,300.0 | 3.28× faster |
| bool | scalar 3 | 276.5 | 84.0 | 3.29× faster |
| cos | 3 elements | 501.6 | 152.3 | 3.29× faster |
| integer operator.positive | 3 elements, int64 | 451.1 | 136.8 | 3.30× faster |
| unique: return counts | 512 elements | 14,280.0 | 4,330.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,300.0 | 3.30× faster |
| integer subtract | 1,024 elements, int64 | 1,202.7 | 363.2 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 640.0 | 3.32× faster |
| 2D vector unary plus | pre-existing rows | 430.0 | 129.5 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,150.0 | 1,850.0 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 8,130.0 | 2,445.0 | 3.33× faster |
| 3D vector unary plus | pre-existing rows | 431.8 | 129.7 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise or | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| in-place bitwise xor | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| isclose | 1,024 elements | 20,065.5 | 6,015.0 | 3.34× faster |
| sort | 3 elements, non-monotonic | 946.5 | 283.5 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| random.rand | 3 elements | 715.5 | 214.0 | 3.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,200.0 | 3.35× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 5,200.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 4,000.0 | 3.35× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,151.8 | 343.8 | 3.35× faster |
| array equal | 3 elements | 1,651.5 | 492.5 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 4,300.0 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,085.0 | 620.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,950.0 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 4,300.0 | 3.37× faster |
| integer operator.absolute | 3 elements, int64 | 414.1 | 122.8 | 3.37× faster |
| integer operator.add | 1,024 elements, int64 | 1,143.0 | 338.8 | 3.37× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,400.0 | 5,450.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,800.0 | 3.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,025.0 | 890.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| frombuffer.offset | 3 elements | 586.5 | 172.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| where | 1,024 elements | 2,414.9 | 708.0 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,730.0 | 800.0 | 3.41× faster |
| isneginf | 1,024 elements | 2,674.0 | 783.0 | 3.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.5 | 109.5 | 3.42× faster |
| diag | 32 elements | 1,784.5 | 520.5 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 2,300.0 | 3.43× faster |
| count nonzero | 1,024 elements | 1,077.5 | 313.5 | 3.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,270.0 | 2,110.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,100.0 | 3.45× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,440.0 | 995.0 | 3.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 830.0 | 240.0 | 3.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,720.0 | 1,940.0 | 3.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,000.0 | 3.48× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| vstack | 3 elements | 2,478.5 | 711.5 | 3.48× faster |
| eye | 32 × 32 | 1,663.0 | 477.0 | 3.49× faster |
| column stack | 3 elements | 2,320.5 | 663.5 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,650.0 | 3,900.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| fliplr | 1,024 elements | 457.5 | 130.5 | 3.51× faster |
| array equiv | 3 elements | 2,141.0 | 610.5 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,300.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,700.0 | 3,900.0 | 3.51× faster |
| integer operator.invert | 3 elements, int64 | 457.1 | 129.9 | 3.52× faster |
| reshape | 1,024 elements | 948.5 | 269.5 | 3.52× faster |
| linspace: dtype=bool | 512 samples | 9,120.0 | 2,590.0 | 3.52× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| Output reuse: greater equal | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| integer operator.negative | 3 elements, int64 | 461.6 | 130.8 | 3.53× faster |
| linspace: endpoint=False | 512 samples | 5,525.0 | 1,565.0 | 3.53× faster |
| Array method: min | 3 elements | 682.2 | 192.9 | 3.54× faster |
| fliplr | 3 elements | 453.0 | 128.0 | 3.54× faster |
| vstack | 1,024 elements | 3,301.0 | 929.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 2,100.0 | 3.57× faster |
| Output reuse: less equal | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,650.0 | 4,100.0 | 3.57× faster |
| Array method: sum | 1,024 elements | 1,061.4 | 296.8 | 3.58× faster |
| distance | 1,024 elements | 2,868.8 | 801.9 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,300.0 | 3.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,800.0 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,600.0 | 4,300.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,250.0 | 4,200.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 4,100.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,000.0 | 4,400.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,400.0 | 4,500.0 | 3.64× faster |
| diag | 3 elements | 1,396.0 | 382.5 | 3.65× faster |
| linspace: dtype=int64 | 512 samples | 10,060.0 | 2,750.0 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,630.0 | 2,905.0 | 3.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,650.0 | 450.0 | 3.67× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| Array protocol: iter | 3 int64 elements | 590.1 | 160.8 | 3.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 750.0 | 3.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,210.0 | 600.0 | 3.68× faster |
| allclose | 1,024 elements | 22,261.5 | 6,035.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,400.0 | 4,150.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,050.0 | 550.0 | 3.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 5,600.0 | 3.73× faster |
| around | 1,024 elements | 1,696.5 | 454.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector negation | pre-existing rows | 447.0 | 119.1 | 3.75× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 490.0 | 3.76× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 5,400.0 | 3.76× faster |
| diff | 3 elements | 2,278.0 | 605.5 | 3.76× faster |
| 2D vector negation | pre-existing rows | 446.0 | 118.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,026.2 | 271.6 | 3.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,950.0 | 2,100.0 | 3.79× faster |
| ptp | 1,024 elements | 2,851.0 | 752.5 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,027.2 | 271.0 | 3.79× faster |
| trace | 32 × 32 | 1,266.0 | 334.0 | 3.79× faster |
| int64 | scalar 1,024 | 366.0 | 96.5 | 3.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,030.9 | 270.7 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 5,400.0 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,032.9 | 270.7 | 3.82× faster |
| stack | 1,024 elements | 3,274.9 | 858.2 | 3.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,043.3 | 273.2 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,068.2 | 279.3 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,040.4 | 271.9 | 3.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,465.0 | 4,560.0 | 3.83× faster |
| round | 1,024 elements | 1,599.8 | 416.8 | 3.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,070.0 | 1,060.0 | 3.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 810.0 | 210.0 | 3.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,500.0 | 3.87× faster |
| Array method: any | 3 elements | 1,429.0 | 369.5 | 3.87× faster |
| Array method: max | 3 elements | 719.7 | 185.8 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| moveaxis | 16 × 64 | 2,651.5 | 684.0 | 3.88× faster |
| moveaxis | 1 × 3 | 2,641.5 | 680.5 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,069.4 | 275.4 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,400.0 | 3.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,062.4 | 273.0 | 3.89× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,880.0 | 740.0 | 3.89× faster |
| unique: return index | 512 elements | 16,250.0 | 4,175.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,850.0 | 5,350.0 | 3.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,590.0 | 1,690.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 2,000.0 | 3.90× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,990.0 | 510.0 | 3.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,605.0 | 1,180.0 | 3.90× faster |
| intp | scalar 1,024 | 324.0 | 83.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,250.0 | 1,600.0 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,800.0 | 4,300.0 | 3.91× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,895.0 | 740.0 | 3.91× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,835.0 | 3,530.0 | 3.92× faster |
| isposinf | 1,024 elements | 3,265.0 | 833.0 | 3.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,140.0 | 1,055.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 4,200.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,070.2 | 272.3 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,089.5 | 277.0 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,084.0 | 275.6 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 1,900.0 | 3.95× faster |
| trace | 1 × 3 | 1,242.0 | 314.5 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,054.8 | 266.8 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,350.0 | 1,600.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,100.0 | 4,300.0 | 3.98× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,000.0 | 2,010.0 | 3.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.0 | 3,300.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 2,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,400.0 | 600.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,071.1 | 267.0 | 4.01× faster |
| eye | 2 × 2 | 1,475.5 | 367.5 | 4.01× faster |
| divmod | 3 elements | 1,281.7 | 318.8 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,500.0 | 4,100.0 | 4.02× faster |
| positive | 1,024 elements | 844.2 | 208.5 | 4.05× faster |
| Arguments: index range | 8 × 3, float64 | 2,720.0 | 670.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 410.0 | 4.07× faster |
| diff | 1,024 elements | 3,274.5 | 802.5 | 4.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,390.0 | 1,075.0 | 4.08× faster |
| Output reuse: take | 512 × 3, float64 | 6,210.0 | 1,520.0 | 4.09× faster |
| broadcast arrays | 1,024 elements | 1,534.0 | 375.0 | 4.09× faster |
| amax | 1,024 elements | 1,701.2 | 415.7 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,005.0 | 2,440.0 | 4.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,210.0 | 1,025.0 | 4.11× faster |
| ix  | 1,024 elements | 2,215.4 | 537.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| ix  | 3 elements | 2,202.1 | 526.7 | 4.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 877.8 | 209.7 | 4.19× faster |
| Output reuse: stack | 8 × 3, float64 | 2,975.0 | 710.0 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 750.0 | 4.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 6,000.0 | 4.22× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,290.0 | 780.0 | 4.22× faster |
| identity | 2 × 2 | 1,714.5 | 405.5 | 4.23× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,230.0 | 760.0 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,114.7 | 260.9 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 1,600.0 | 4.28× faster |
| ravel multi index | 3 elements | 1,132.5 | 264.5 | 4.28× faster |
| cross | 1,024 × 3 | 27,261.5 | 6,362.6 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,705.0 | 1,795.0 | 4.29× faster |
| identity | 32 × 32 | 2,260.5 | 526.0 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,900.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| broadcast arrays | 3 elements | 1,536.0 | 355.5 | 4.32× faster |
| searchsorted | 1,024 elements | 15,804.5 | 3,652.5 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 798.7 | 184.4 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,470.0 | 570.0 | 4.33× faster |
| rollaxis | 16 × 64 | 832.5 | 192.0 | 4.34× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 5,600.0 | 4.34× faster |
| rollaxis | 1 × 3 | 827.5 | 190.5 | 4.34× faster |
| Output reuse: std | 512 × 3, float64 | 28,045.0 | 6,445.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.0 | 1,020.0 | 4.36× faster |
| clip | 1,024 elements | 3,046.0 | 696.9 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| meshgrid | two 32-element vectors | 14,142.5 | 3,214.0 | 4.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 530.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| rad2deg | 1,024 elements | 2,051.1 | 463.6 | 4.42× faster |
| linalg.det | 32 × 32 | 12,113.0 | 2,736.1 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| take | 3 elements | 1,145.5 | 258.5 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 845.8 | 190.8 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 2,900.0 | 4.45× faster |
| all | 1,024 elements | 3,366.6 | 756.5 | 4.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 838.0 | 188.3 | 4.45× faster |
| Array protocol: contains | 1,024 int64 elements | 2,440.4 | 548.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,850.0 | 3,100.0 | 4.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,229.3 | 275.0 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 843.6 | 188.5 | 4.48× faster |
| degrees | 1,024 elements | 2,144.6 | 478.5 | 4.48× faster |
| Arguments: searchsorted right | 8 elements | 1,300.0 | 290.0 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 796.7 | 177.4 | 4.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,755.0 | 835.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,990.0 | 1,775.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,700.0 | 4.51× faster |
| 2D vector addition | existing row, tuple as right operand | 830.7 | 184.1 | 4.51× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 833.0 | 183.9 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,895.0 | 2,180.0 | 4.54× faster |
| integer positive | 1,024 elements, int64 | 972.0 | 213.8 | 4.55× faster |
| 2D vector subtraction | existing row, tuple as left operand | 850.1 | 186.4 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 837.9 | 183.1 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 1,450.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| integer divide | 3 elements, int64 | 998.4 | 216.1 | 4.62× faster |
| ravel multi index | 1,024 elements | 6,376.0 | 1,380.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| Output reuse: var | 512 × 3, float64 | 29,750.0 | 6,430.0 | 4.63× faster |
| Arguments: take clip | 512 × 3, float64 | 7,050.0 | 1,520.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 844.8 | 182.0 | 4.64× faster |
| full like | 3 elements | 1,176.0 | 252.5 | 4.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 470.0 | 4.66× faster |
| Arguments: var correction | 512 × 3, float64 | 29,415.0 | 6,310.0 | 4.66× faster |
| amin | 1,024 elements | 1,709.9 | 366.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,400.0 | 1,800.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| int64 | scalar 3 | 448.0 | 96.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 859.3 | 184.1 | 4.67× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,280.0 | 6,270.0 | 4.67× faster |
| integer true divide | 3 elements, int64 | 999.3 | 213.8 | 4.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,965.0 | 420.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,700.0 | 4.68× faster |
| stack | 3 elements | 2,512.2 | 535.9 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,700.0 | 4.71× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,930.0 | 410.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 1,200.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| full | 3 elements | 910.5 | 193.0 | 4.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,500.0 | 5,600.0 | 4.73× faster |
| 3D vector addition | existing row, tuple as right operand | 883.5 | 186.6 | 4.73× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 230.0 | 4.74× faster |
| flatnonzero | 1,024 elements | 5,147.0 | 1,086.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,650.0 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 904.9 | 190.1 | 4.76× faster |
| expand dims | 1,024 elements | 1,657.0 | 348.0 | 4.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,770.0 | 790.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,150.0 | 4.78× faster |
| expand dims | 3 elements | 1,659.0 | 345.5 | 4.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,690.0 | 350.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,140.0 | 1,470.0 | 4.86× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,965.0 | 6,340.0 | 4.88× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,570.0 | 320.0 | 4.91× faster |
| broadcast shapes | 1,024 elements | 1,449.5 | 294.5 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 944.9 | 191.4 | 4.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,250.0 | 4.94× faster |
| determinant | 32 × 32 | 11,901.0 | 2,406.3 | 4.95× faster |
| cumsum | 1,024 elements | 6,017.0 | 1,214.5 | 4.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,180.0 | 440.0 | 4.95× faster |
| Output reuse: mean | 512 × 3, float64 | 10,785.0 | 2,170.0 | 4.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,535.0 | 710.0 | 4.98× faster |
| broadcast shapes | 3 elements | 1,461.5 | 293.0 | 4.99× faster |
| Output reuse: radians | 512 × 3, float64 | 2,695.0 | 540.0 | 4.99× faster |
| full like | 1,024 elements | 1,526.0 | 305.5 | 5.00× faster |
| interp.unordered | 3 elements | 1,122.0 | 224.5 | 5.00× faster |
| Arguments: std correction | 512 × 3, float64 | 30,795.0 | 6,160.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 946.9 | 189.4 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| in-place left shift | 1,024 elements | 2,000.0 | 400.0 | 5.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,855.0 | 6,370.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,300.0 | 5.01× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,875.0 | 6,160.0 | 5.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,280.0 | 650.0 | 5.05× faster |
| integer operator.positive | 1,024 elements, int64 | 1,059.0 | 209.7 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,895.0 | 1,560.0 | 5.06× faster |
| matmul | 3 elements | 945.3 | 186.7 | 5.06× faster |
| nonzero | 1,024 elements | 4,817.5 | 951.0 | 5.07× faster |
| vecdot | 3 elements | 892.0 | 176.0 | 5.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,850.0 | 4,100.0 | 5.09× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,500.0 | 5,000.0 | 5.10× faster |
| where | 3 elements | 1,048.1 | 204.9 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,300.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,200.0 | 5.14× faster |
| outer | 1,024 elements | 18,133.0 | 3,519.5 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| broadcast to | 3 elements | 2,540.0 | 492.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 971.4 | 188.0 | 5.17× faster |
| broadcast to | 1,024 elements | 2,569.0 | 497.0 | 5.17× faster |
| interp | 3 elements | 1,073.0 | 206.5 | 5.20× faster |
| full | 1,024 elements | 1,254.5 | 240.5 | 5.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,450.0 | 4,100.0 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,880.0 | 740.0 | 5.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,945.0 | 750.0 | 5.26× faster |
| hstack | 1,024 elements | 2,422.6 | 460.3 | 5.26× faster |
| Array protocol: repr | 1,024 int64 elements | 33,164.0 | 6,285.3 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,845.0 | 1,840.0 | 5.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,770.0 | 330.0 | 5.36× faster |
| fabs | 1,024 elements | 2,827.0 | 526.5 | 5.37× faster |
| integer operator.true divide | 3 elements, int64 | 1,058.1 | 196.4 | 5.39× faster |
| searchsorted | 3 elements | 1,130.0 | 209.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,700.0 | 1,400.0 | 5.50× faster |
| Arguments: unique equal nan | 512 elements | 14,915.0 | 2,695.0 | 5.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,220.0 | 760.0 | 5.55× faster |
| repeat | 3 elements | 1,199.0 | 215.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| integer operator.matmul | 3 elements, int64 | 960.7 | 170.4 | 5.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,980.0 | 700.0 | 5.69× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,635.0 | 2,220.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,200.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,345.0 | 410.0 | 5.72× faster |
| sum | 1,024 elements | 1,844.5 | 321.2 | 5.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| repeat | 1,024 elements | 7,139.0 | 1,240.5 | 5.75× faster |
| argmin | 3 elements | 1,091.0 | 188.0 | 5.80× faster |
| Array method: mean | 1,024 elements | 2,991.5 | 514.5 | 5.81× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,670.0 | 630.0 | 5.83× faster |
| Output reuse: prod | 512 × 3, float64 | 6,585.0 | 1,130.0 | 5.83× faster |
| Array method: sum | 3 elements | 668.6 | 114.7 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| zeros like: dtype=bool | 8 elements | 1,400.0 | 240.0 | 5.83× faster |
| 2D vector cross product | pre-existing rows | 497.1 | 85.2 | 5.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,200.0 | 5.92× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,555.0 | 12,820.0 | 5.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,265.0 | 12,390.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,965.0 | 490.0 | 6.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,855.0 | 3,260.0 | 6.09× faster |
| argsort | 3 elements, non-monotonic | 1,302.0 | 212.0 | 6.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 680.0 | 6.15× faster |
| Output reuse: amin | 8 × 3, float64 | 2,240.0 | 360.0 | 6.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,480.0 | 10,510.0 | 6.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,000.0 | 1,600.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| meshgrid | two 3-element vectors | 12,647.5 | 2,016.5 | 6.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,565.0 | 1,990.0 | 6.31× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,020.0 | 1,110.0 | 6.32× faster |
| zeros like: dtype=bool | 512 elements | 1,520.0 | 240.0 | 6.33× faster |
| array split | 1,024 elements | 7,898.0 | 1,244.5 | 6.35× faster |
| Output reuse: amax | 8 × 3, float64 | 2,290.0 | 360.0 | 6.36× faster |
| cumsum | 3 elements | 1,559.0 | 244.5 | 6.38× faster |
| around | 3 elements | 1,166.0 | 182.5 | 6.39× faster |
| zeros like: dtype=int | 8 elements | 1,410.0 | 220.0 | 6.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,020.0 | 470.0 | 6.43× faster |
| zeros like: dtype=float | 8 elements | 1,420.0 | 220.0 | 6.45× faster |
| radians | 1,024 elements | 2,045.6 | 316.9 | 6.46× faster |
| ones | 1,024 elements | 1,235.8 | 190.5 | 6.49× faster |
| zeros like: dtype=float | 512 elements | 1,690.0 | 260.0 | 6.50× faster |
| in-place bitwise and | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place bitwise or | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place right shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,640.0 | 10,615.0 | 6.56× faster |
| array | 1,024 elements | 38,385.0 | 5,848.1 | 6.56× faster |
| split | 3 elements | 7,553.0 | 1,150.0 | 6.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,945.0 | 3,030.0 | 6.58× faster |
| split | 1,024 elements | 8,730.5 | 1,320.0 | 6.61× faster |
| Array method: all | 3 elements | 1,354.1 | 203.3 | 6.66× faster |
| zeros like: dtype=int | 512 elements | 1,670.0 | 250.0 | 6.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,760.0 | 260.0 | 6.77× faster |
| array split | 3 elements | 6,956.0 | 1,022.0 | 6.81× faster |
| operator.matmul | 3 elements | 959.0 | 140.5 | 6.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 2,100.0 | 7.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,370.0 | 480.0 | 7.02× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,910.0 | 980.0 | 7.05× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,405.0 | 1,050.0 | 7.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,750.0 | 3,900.0 | 7.12× faster |
| Array method: any | 1,024 elements | 2,631.5 | 368.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| prod | 3 elements | 1,301.5 | 181.5 | 7.17× faster |
| Array method: mean | 3 elements | 2,490.0 | 344.5 | 7.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,400.0 | 470.0 | 7.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 37,770.0 | 5,185.0 | 7.28× faster |
| argwhere | 1,024 elements | 7,627.5 | 1,044.3 | 7.30× faster |
| deg2rad | 1,024 elements | 2,245.4 | 306.6 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,450.0 | 600.0 | 7.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,260.5 | 3,397.5 | 7.44× faster |
| zeros like | 1,024 elements | 1,393.2 | 186.4 | 7.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,945.0 | 260.0 | 7.48× faster |
| std | 1,024 elements | 13,231.5 | 1,768.5 | 7.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,020.0 | 670.0 | 7.49× faster |
| ones like | 3 elements | 1,394.0 | 186.0 | 7.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,000.0 | 2,000.0 | 7.50× faster |
| nansum | 1,024 elements, finite/NaN | 10,324.5 | 1,362.0 | 7.58× faster |
| inner | 3 elements | 1,032.5 | 136.0 | 7.59× faster |
| Output reuse: sum | 8 × 3, float64 | 2,050.0 | 270.0 | 7.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,980.0 | 260.0 | 7.62× faster |
| ones like | 1,024 elements | 1,775.5 | 232.5 | 7.64× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,700.0 | 480.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: unique options | 512 elements | 37,180.0 | 4,780.0 | 7.78× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,665.0 | 470.0 | 7.80× faster |
| Output reuse: prod | 8 × 3, float64 | 2,030.0 | 260.0 | 7.81× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,895.0 | 1,010.0 | 7.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,500.0 | 3,900.0 | 7.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,110.0 | 650.0 | 7.86× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,050.0 | 260.0 | 7.88× faster |
| round | 3 elements | 1,114.7 | 140.4 | 7.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,457.5 | 2,699.5 | 7.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| sum | 3 elements | 1,540.4 | 189.6 | 8.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,060.0 | 615.0 | 8.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 327,110.0 | 39,420.0 | 8.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,495.0 | 900.0 | 8.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,020.0 | 360.0 | 8.39× faster |
| ones | 3 elements | 998.1 | 118.4 | 8.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| indices | 2 × 2 | 2,879.5 | 338.5 | 8.51× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,540.0 | 180.0 | 8.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,060.0 | 590.0 | 8.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,485.0 | 280.0 | 8.88× faster |
| outer | 3 elements | 2,468.0 | 277.5 | 8.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,960.0 | 220.0 | 8.91× faster |
| isneginf | 3 elements | 1,528.5 | 171.0 | 8.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,850.0 | 430.0 | 8.95× faster |
| any | 3 elements | 2,187.5 | 244.0 | 8.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,980.0 | 220.0 | 9.00× faster |
| mean | 1,024 elements | 3,056.5 | 338.5 | 9.03× faster |
| Output reuse: all | 8 × 3, float64 | 2,275.0 | 250.0 | 9.10× faster |
| zeros like | 3 elements | 1,140.3 | 125.2 | 9.11× faster |
| linspace | 1,024 elements | 6,686.4 | 734.0 | 9.11× faster |
| hstack | 3 elements | 1,785.4 | 194.8 | 9.17× faster |
| unique: return index | 8 elements | 5,975.0 | 650.0 | 9.19× faster |
| clip | 3 elements | 2,253.7 | 245.1 | 9.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,575.0 | 600.0 | 9.29× faster |
| linspace: dtype=int64 | 8 samples | 8,015.0 | 860.0 | 9.32× faster |
| 3D vector dot product | pre-existing rows | 786.9 | 83.2 | 9.46× faster |
| Arguments: interp period | 8 elements | 13,250.0 | 1,400.0 | 9.46× faster |
| dot | 3 elements | 773.7 | 81.6 | 9.48× faster |
| 2D vector dot product | pre-existing rows | 784.9 | 82.4 | 9.53× faster |
| interp.periodic | 3 elements | 11,809.0 | 1,239.0 | 9.53× faster |
| Output reuse: any | 8 × 3, float64 | 2,290.0 | 240.0 | 9.54× faster |
| amin | 3 elements | 1,365.9 | 142.3 | 9.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,670.0 | 590.0 | 9.61× faster |
| diagflat | 32 elements | 5,543.5 | 571.0 | 9.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,960.0 | 200.0 | 9.80× faster |
| ptp | 3 elements | 2,224.5 | 226.5 | 9.82× faster |
| tile | 1,024 elements | 3,747.0 | 380.0 | 9.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,640.0 | 570.0 | 9.89× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,495.0 | 250.0 | 9.98× faster |
| unique: axis=0, return counts | 512 × 2 | 251,965.0 | 25,015.0 | 10.07× faster |
| cumprod | 3 elements | 1,474.4 | 144.7 | 10.19× faster |
| Output reuse: all | 512 × 3, float64 | 9,585.0 | 940.0 | 10.20× faster |
| amax | 3 elements | 1,427.4 | 139.6 | 10.22× faster |
| linspace: dtype=float64 | 8 samples | 6,895.0 | 670.0 | 10.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,480.0 | 240.0 | 10.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,110.0 | 590.0 | 10.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,645.0 | 2,370.0 | 10.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,945.0 | 1,900.0 | 10.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,890.0 | 180.0 | 10.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,600.0 | 10.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,275.0 | 1,900.0 | 10.67× faster |
| unique: axis=0, return index | 512 × 2 | 267,070.0 | 24,985.0 | 10.69× faster |
| diagflat | 3 elements | 4,956.0 | 463.0 | 10.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,600.0 | 10.75× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,190.0 | 570.0 | 10.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,300.0 | 210.0 | 10.95× faster |
| random.uniform | 3 elements | 3,069.5 | 278.5 | 11.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,960.0 | 5,060.0 | 11.06× faster |
| isposinf | 3 elements | 1,900.0 | 171.5 | 11.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,260.0 | 5,020.0 | 11.21× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,365.0 | 5,320.0 | 11.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,810.0 | 5,420.0 | 11.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,780.0 | 23,710.0 | 11.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,640.0 | 5,205.0 | 11.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,845.0 | 1,800.0 | 11.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,230.0 | 5,165.0 | 11.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,965.0 | 5,085.0 | 11.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,265.0 | 440.0 | 11.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,745.0 | 5,065.0 | 11.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,490.0 | 290.0 | 12.03× faster |
| linspace: dtype=bool | 8 samples | 7,485.0 | 620.0 | 12.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,030.0 | 250.0 | 12.12× faster |
| 3D vector squared length | pre-existing rows | 874.0 | 72.1 | 12.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,250.0 | 430.0 | 12.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 300.0 | 12.33× faster |
| 2D vector squared length | pre-existing rows | 877.1 | 71.1 | 12.34× faster |
| squared length | 3 elements | 934.8 | 75.3 | 12.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,490.0 | 280.0 | 12.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,950.0 | 1,100.0 | 12.68× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,650.0 | 2,400.0 | 12.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| linspace: endpoint=False | 8 samples | 5,040.0 | 390.0 | 12.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,600.0 | 2,200.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| nansum | 3 elements, finite/NaN | 4,261.5 | 322.5 | 13.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,300.0 | 13.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,300.0 | 13.38× faster |
| random.randint | 3 elements | 5,758.0 | 429.5 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 1,100.0 | 13.59× faster |
| mean | 3 elements | 2,696.5 | 198.0 | 13.62× faster |
| unravel index | 1,024 elements | 15,387.5 | 1,121.0 | 13.73× faster |
| linspace: retstep=True | 8 samples | 6,330.0 | 455.0 | 13.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 1,000.0 | 14.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| tile | 3 elements | 3,124.5 | 208.5 | 14.99× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,275.0 | 4,120.0 | 15.12× faster |
| all | 3 elements | 2,298.3 | 151.8 | 15.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,150.0 | 3,960.0 | 15.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,005.0 | 3,915.0 | 15.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,150.0 | 1,100.0 | 15.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,090.0 | 3,850.0 | 15.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 1,000.0 | 15.70× faster |
| 3D vector distance | pre-existing rows | 2,270.9 | 142.0 | 15.99× faster |
| 2D vector distance | pre-existing rows | 2,231.2 | 139.0 | 16.05× faster |
| distance | 3 elements | 2,212.0 | 137.7 | 16.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,470.0 | 215.0 | 16.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,370.0 | 270.0 | 16.19× faster |
| any | 1,024 elements | 3,611.0 | 221.5 | 16.30× faster |
| argwhere | 3 elements | 2,517.2 | 152.6 | 16.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,405.0 | 1,170.0 | 16.59× faster |
| squared distance | 3 elements | 1,675.8 | 100.8 | 16.62× faster |
| linalg.norm | 3 elements | 1,512.7 | 90.4 | 16.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,519.3 | 90.4 | 16.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| 3D vector squared distance | pre-existing rows | 1,522.3 | 89.6 | 16.99× faster |
| 2D vector length (norm) | pre-existing rows | 1,520.7 | 89.5 | 16.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,350.0 | 900.0 | 17.06× faster |
| roll | 1,024 elements | 9,160.5 | 536.5 | 17.07× faster |
| 2D vector squared distance | pre-existing rows | 1,498.1 | 87.6 | 17.10× faster |
| determinant | 3 × 3 | 3,327.8 | 191.5 | 17.38× faster |
| Output reuse: mean | 8 × 3, float64 | 4,740.0 | 270.0 | 17.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,250.0 | 850.0 | 17.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,320.0 | 240.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| linalg.det | 3 × 3 | 3,562.0 | 193.6 | 18.40× faster |
| Output reuse: any | 512 × 3, float64 | 9,040.0 | 490.0 | 18.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 300.0 | 18.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 750.0 | 18.80× faster |
| nanmax | 3 elements, finite/NaN | 2,966.5 | 156.5 | 18.96× faster |
| nanmin | 3 elements, finite/NaN | 3,095.0 | 159.0 | 19.47× faster |
| Output reuse: var | 8 × 3, float64 | 11,820.0 | 600.0 | 19.70× faster |
| normalize | 3 elements | 2,536.5 | 128.5 | 19.74× faster |
| Output reuse: std | 8 × 3, float64 | 11,750.0 | 590.0 | 19.92× faster |
| unique: return counts | 8 elements | 10,975.0 | 550.0 | 19.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,790.0 | 240.0 | 19.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,635.0 | 2,870.0 | 20.08× faster |
| roll | 3 elements | 7,762.0 | 384.0 | 20.21× faster |
| 3D vector normalization | pre-existing rows | 2,623.1 | 129.2 | 20.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,300.0 | 800.0 | 20.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,400.0 | 700.0 | 20.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 700.0 | 20.57× faster |
| 2D vector normalization | pre-existing rows | 2,612.1 | 126.2 | 20.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 700.0 | 20.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,600.0 | 800.0 | 20.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,850.0 | 600.0 | 21.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,010.0 | 280.0 | 21.46× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,130.0 | 930.0 | 21.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,760.0 | 2,565.0 | 21.74× faster |
| linspace | 3 elements | 5,401.4 | 248.1 | 21.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,855.0 | 2,490.0 | 22.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,550.0 | 600.0 | 22.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,550.0 | 600.0 | 22.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,100.0 | 700.0 | 23.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,150.0 | 700.0 | 23.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,845.0 | 2,480.0 | 23.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Array protocol: contains | 3 int64 elements | 1,810.0 | 70.2 | 25.78× faster |
| Arguments: unique equal nan | 8 elements | 12,240.0 | 460.0 | 26.61× faster |
| unique | 3 elements | 9,600.0 | 338.3 | 28.38× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,775.0 | 480.0 | 28.70× faster |
| Arguments: var correction | 8 × 3, float64 | 12,865.0 | 445.0 | 28.91× faster |
| Arguments: unique options | 8 elements | 23,745.0 | 815.0 | 29.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,955.0 | 460.0 | 30.34× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,275.0 | 430.0 | 30.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,695.0 | 420.0 | 32.61× faster |
| Arguments: std correction | 8 × 3, float64 | 13,520.0 | 400.0 | 33.80× faster |
| isclose | 3 elements | 15,210.5 | 422.5 | 36.00× faster |
| std | 3 elements | 10,871.0 | 295.5 | 36.79× faster |
| unique: axis=0, return index | 8 × 2 | 36,735.0 | 740.0 | 49.64× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 53,450.0 | 960.0 | 55.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 61,275.0 | 1,010.0 | 60.67× faster |
| unique: axis=0, return counts | 8 × 2 | 47,705.0 | 760.0 | 62.77× faster |
| allclose | 3 elements | 17,516.5 | 260.5 | 67.24× faster |
| cross | 3 elements | 17,926.0 | 135.7 | 132.10× faster |
| 3D vector cross product | pre-existing rows | 18,739.0 | 139.7 | 134.14× faster |
| Array protocol: repr | 3 int64 elements | 21,735.5 | 108.2 | 200.88× faster |
| coplanar | 4 points | 26,819.5 | 80.0 | 335.24× faster |
| coplanar | 1,024 points | 1,525,337.5 | 2,118.0 | 720.18× faster |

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
