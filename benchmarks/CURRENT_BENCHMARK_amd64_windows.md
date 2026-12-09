# nvarray full benchmark (amd64, windows)

**2026-12-09 14:25 Mountain Standard Time** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **1914/2009**
Median nvarray vs NumPy: **2.47× faster** · Average nvarray vs NumPy: **3.82× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,800.0 | 1.80× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,050.0 | 40,350.0 | 1.61× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 3,910.0 | 6,100.0 | 1.56× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,650.0 | 1.50× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 1,150.0 | 1,700.0 | 1.48× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 6,800.0 | 1.45× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 4,400.0 | 6,300.0 | 1.43× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 6,640.0 | 9,500.0 | 1.43× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 1,065.0 | 1,485.0 | 1.39× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,360.0 | 1,830.0 | 1.35× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,510.0 | 2,030.0 | 1.34× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 710.0 | 950.0 | 1.34× slower |
| Arguments: fromiter count **NumPy wins** | 8 Python integers | 865.0 | 1,145.0 | 1.32× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 6,750.0 | 1.32× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 660.0 | 870.0 | 1.32× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 10,270.0 | 13,525.0 | 1.32× slower |
| isfinite **NumPy wins** | 1,024 elements | 754.0 | 977.0 | 1.30× slower |
| Arguments: meshgrid sparse **NumPy wins** | 512-element and 2-element vectors | 1,415.0 | 1,830.0 | 1.29× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 1,110.0 | 1,425.0 | 1.28× slower |
| add **NumPy wins** | 3 elements | 448.9 | 569.7 | 1.27× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 710.0 | 900.0 | 1.27× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 22,831.0 | 28,496.5 | 1.25× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 8 × 3, float64 | 690.0 | 860.0 | 1.25× slower |
| float64 **NumPy wins** | scalar 1,024 | 154.0 | 190.0 | 1.23× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 650.0 | 800.0 | 1.23× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 750.0 | 920.0 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 7,600.0 | 1.23× slower |
| Arguments: fromiter count **NumPy wins** | 512 Python integers | 10,095.0 | 12,250.0 | 1.21× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 630.0 | 760.0 | 1.21× slower |
| operator.xor **NumPy wins** | 1,024 elements | 1,271.3 | 1,529.8 | 1.20× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,200.0 | 13,300.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,300.0 | 29,700.0 | 1.17× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 20,020.0 | 23,480.0 | 1.17× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 23,525.0 | 27,355.0 | 1.16× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,800.0 | 3,250.0 | 1.16× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 670.0 | 775.0 | 1.16× slower |
| Arguments: meshgrid sparse **NumPy wins** | 8-element and 2-element vectors | 1,510.0 | 1,740.0 | 1.15× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,300.0 | 17,500.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 25,800.0 | 29,050.0 | 1.13× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,500.0 | 6,175.0 | 1.12× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 1,370.6 | 1,537.4 | 1.12× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,700.0 | 1,900.0 | 1.12× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 650.0 | 720.0 | 1.11× slower |
| Arguments: take wrap **NumPy wins** | 8 × 3, float64 | 1,360.0 | 1,505.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 25,400.0 | 28,000.0 | 1.10× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 26,442.5 | 29,088.0 | 1.10× slower |
| not equal **NumPy wins** | 1,024 elements | 746.7 | 819.5 | 1.10× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,700.0 | 1.09× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,800.0 | 8,500.0 | 1.09× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 5,400.0 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 1,144.2 | 1,224.8 | 1.07× slower |
| divmod **NumPy wins** | 1,024 elements | 15,386.5 | 16,374.5 | 1.06× slower |
| true divide **NumPy wins** | 1,024 elements | 1,151.4 | 1,224.8 | 1.06× slower |
| less equal **NumPy wins** | 1,024 elements | 764.6 | 811.8 | 1.06× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,900.0 | 23,250.0 | 1.06× slower |
| greater **NumPy wins** | 1,024 elements | 758.6 | 803.9 | 1.06× slower |
| less **NumPy wins** | 1,024 elements | 767.0 | 811.3 | 1.06× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 6,450.0 | 1.06× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,565.0 | 9,020.0 | 1.05× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 106.5 | 111.7 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,700.0 | 26,850.0 | 1.04× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 947.3 | 987.0 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 79,035.0 | 82,275.0 | 1.04× slower |
| Arguments: transpose axes **NumPy wins** | 8 × 3, float64 | 620.0 | 645.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 96.0 | 99.5 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 6,600.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, reversed | 3,350.0 | 3,450.0 | 1.03× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 7,070.0 | 7,280.0 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,518.0 | 7,724.5 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 10,515.0 | 10,785.0 | 1.03× slower |
| 2D equal with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 4,100.0 | 4,200.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,965.0 | 9,160.0 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 4,700.0 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,885.0 | 11,115.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 97.0 | 99.0 | 1.02× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 1,040.0 | 1,060.0 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 81,150.0 | 82,620.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 286.4 | 291.5 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 30,715.0 | 31,235.0 | 1.02× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 7,820.0 | 7,950.0 | 1.02× slower |
| equal **NumPy wins** | 1,024 elements | 784.7 | 797.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.5 | 98.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 11,350.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 98.0 | 99.0 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,100.0 | 21,300.0 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,900.0 | 12,000.0 | 1.01× slower |
| arctan **NumPy wins** | 1,024 elements | 6,430.5 | 6,465.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.2 | 55.4 | 1.00× slower |
| vecdot **NumPy wins** | 1,024 elements | 1,036.5 | 1,039.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 19,966.0 | 20,004.0 | 1.00× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 739.5 | 740.6 | 1.00× slower |
| greater equal **NumPy wins** | 1,024 elements | 808.5 | 808.6 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 11,200.0 | same speed |
| Array protocol: len | 3 int64 elements | 55.2 | 55.2 | same speed |
| Arguments: asarray dtype | 8 × 3, float64 | 720.0 | 720.0 | same speed |
| power | 1,024 elements | 19,338.0 | 19,284.0 | 1.00× faster |
| sin out | 512 elements | 5,230.0 | 5,210.0 | 1.00× faster |
| sinh | 1,024 elements | 9,006.5 | 8,956.0 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 806.3 | 800.5 | 1.01× faster |
| logical not | 1,024 elements | 1,281.3 | 1,272.0 | 1.01× faster |
| Output reuse: equal | 512 × 3, float64 | 1,085.0 | 1,075.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 30,165.0 | 29,880.0 | 1.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,850.0 | 30,500.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,785.0 | 13,560.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,600.0 | 4,500.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,300.0 | 11,050.0 | 1.02× faster |
| pow | 1,024 elements | 19,801.5 | 19,302.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 14,950.0 | 14,550.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,100.0 | 10,800.0 | 1.03× faster |
| arcsin | 1,024 elements | 7,218.0 | 7,010.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,100.0 | 11,700.0 | 1.03× faster |
| exp | 1,024 elements | 5,922.5 | 5,724.0 | 1.03× faster |
| arctan2 | 1,024 elements | 14,967.5 | 14,462.5 | 1.03× faster |
| log2 | 1,024 elements | 10,034.0 | 9,657.0 | 1.04× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 4,800.0 | 1.04× faster |
| expm1 | 1,024 elements | 6,818.0 | 6,543.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 15,310.0 | 14,690.0 | 1.04× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,640.0 | 1,570.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 10,500.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,030.0 | 21,000.0 | 1.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 520.0 | 495.0 | 1.05× faster |
| bincount | 1,024 elements | 1,668.0 | 1,587.0 | 1.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 3,800.0 | 1.05× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,900.0 | 1.05× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,115.0 | 1,055.0 | 1.06× faster |
| Output reuse: radians | 8 × 3, float64 | 520.0 | 490.0 | 1.06× faster |
| integer divmod | 1,024 elements, int64 | 10,254.0 | 9,653.0 | 1.06× faster |
| tan | 1,024 elements | 6,949.7 | 6,541.9 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 3,400.0 | 3,200.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,950.0 | 31,000.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 10,900.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 4,500.0 | 1.07× faster |
| arccos | 1,024 elements | 7,052.8 | 6,610.9 | 1.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 87,735.0 | 81,975.0 | 1.07× faster |
| Output reuse: sin | 512 × 3, float64 | 5,920.0 | 5,530.0 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 530.0 | 495.0 | 1.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 4,100.0 | 1.07× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 4,000.0 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 9,375.0 | 8,705.0 | 1.08× faster |
| integer greater | 1,024 elements, int64 | 862.7 | 800.9 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,650.0 | 7,100.0 | 1.08× faster |
| integer greater equal | 1,024 elements, int64 | 864.0 | 801.7 | 1.08× faster |
| operator.divmod | 1,024 elements | 10,509.5 | 9,721.0 | 1.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 31,600.0 | 29,050.0 | 1.09× faster |
| integer operator.negative | 1,024 elements, int64 | 793.1 | 727.6 | 1.09× faster |
| left shift | 1,024 elements | 1,736.0 | 1,582.9 | 1.10× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,620.0 | 7,850.0 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,945.0 | 9,030.0 | 1.10× faster |
| Array method: tolist | 3 elements | 143.8 | 130.3 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 11,850.0 | 1.11× faster |
| cos | 1,024 elements | 4,560.0 | 4,110.5 | 1.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 32,750.0 | 29,500.0 | 1.11× faster |
| Output reuse: sign | 512 × 3, float64 | 1,810.0 | 1,630.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 356.3 | 320.3 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,242.5 | 82,752.0 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 11,200.0 | 1.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,150.0 | 5,500.0 | 1.12× faster |
| isinf | 1,024 elements | 745.0 | 665.0 | 1.12× faster |
| logical and | 1,024 elements | 1,696.4 | 1,513.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,350.0 | 21,650.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| log10 | 1,024 elements | 6,729.0 | 5,971.0 | 1.13× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,780.0 | 11,340.0 | 1.13× faster |
| hypot | 3 elements | 451.0 | 400.1 | 1.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 620.0 | 550.0 | 1.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 93,205.0 | 82,570.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 24,800.0 | 21,950.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 18,385.5 | 16,204.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,885.0 | 69,146.5 | 1.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 4,900.0 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 893.4 | 780.2 | 1.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,440.0 | 5,595.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,150.0 | 21,800.0 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,300.0 | 1.15× faster |
| sin | 1,024 elements | 4,530.5 | 3,920.9 | 1.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,200.0 | 17,400.0 | 1.16× faster |
| Output reuse: rint | 8 × 3, float64 | 500.0 | 430.0 | 1.16× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 630.0 | 540.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 25,700.0 | 21,900.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| operator.left shift | 1,024 elements | 1,858.8 | 1,581.4 | 1.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,100.0 | 22,150.0 | 1.18× faster |
| log | 1,024 elements | 6,687.0 | 5,666.0 | 1.18× faster |
| integer operator.equal | 1,024 elements, int64 | 920.8 | 779.7 | 1.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 4,900.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.0 | 198.5 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,220.0 | 59,268.5 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,350.0 | 22,200.0 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 160.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 160.0 | 1.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,750.0 | 22,500.0 | 1.19× faster |
| integer operator.less | 1,024 elements, int64 | 927.0 | 778.7 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,193.5 | 46,914.0 | 1.20× faster |
| minimum | 1,024 elements | 868.5 | 724.9 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 4,500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: trunc | 512 × 3, float64 | 960.0 | 800.0 | 1.20× faster |
| zeros | 1,024 elements | 364.8 | 303.8 | 1.20× faster |
| integer operator.greater equal | 1,024 elements, int64 | 933.9 | 777.7 | 1.20× faster |
| in-place floor divide | 1,024 elements | 4,450.0 | 3,700.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 845.0 | 700.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 7,700.0 | 1.21× faster |
| log1p | 1,024 elements | 8,901.5 | 7,352.5 | 1.21× faster |
| integer operator.power | 1,024 elements, int64 | 2,493.3 | 2,054.7 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,875.0 | 1,545.0 | 1.21× faster |
| Arguments: empty like shape | 8 × 3, float64 | 510.0 | 420.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,800.0 | 6,400.0 | 1.22× faster |
| fmin.different | 1,024 elements | 926.5 | 760.0 | 1.22× faster |
| Output reuse: invert | 512 × 3, int64 | 1,445.0 | 1,185.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,600.0 | 5,400.0 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 931.8 | 761.1 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,100.0 | 21,300.0 | 1.23× faster |
| floor divide | 1,024 elements | 15,771.5 | 12,853.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,700.0 | 8,700.0 | 1.23× faster |
| fmax | 1,024 elements | 1,000.0 | 812.5 | 1.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,650.0 | 21,650.0 | 1.23× faster |
| maximum | 1,024 elements | 876.6 | 711.3 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,700.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,380.0 | 12,435.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 965.0 | 780.0 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,410.0 | 12,440.0 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,050.0 | 21,000.0 | 1.24× faster |
| Output reuse: floor | 8 × 3, float64 | 510.0 | 410.0 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,620.0 | 1,300.0 | 1.25× faster |
| random.uniform | 1,024 elements | 9,701.0 | 7,782.5 | 1.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 47,700.0 | 38,250.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 259.0 | 207.5 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| Array method: transpose | 3 elements | 261.5 | 209.0 | 1.25× faster |
| integer operator.less equal | 1,024 elements, int64 | 973.3 | 777.7 | 1.25× faster |
| integer not equal | 1,024 elements, int64 | 1,120.5 | 894.6 | 1.25× faster |
| empty | 1,024 elements | 250.7 | 199.8 | 1.25× faster |
| integer operator.greater | 1,024 elements, int64 | 976.3 | 777.5 | 1.26× faster |
| integer pow | 1,024 elements, int64 | 2,355.4 | 1,875.4 | 1.26× faster |
| interp | 1,024 elements | 8,384.0 | 6,675.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 8,000.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,950.0 | 21,450.0 | 1.26× faster |
| Output reuse: round | 512 × 3, float64 | 1,850.0 | 1,465.0 | 1.26× faster |
| integer power | 1,024 elements, int64 | 2,361.9 | 1,869.5 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 27,050.0 | 21,400.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 150.0 | 1.27× faster |
| fmin | 1,024 elements | 1,021.5 | 804.0 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,000.0 | 1.27× faster |
| Output reuse: ceil | 8 × 3, float64 | 510.0 | 400.0 | 1.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,240.0 | 970.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 4,300.0 | 1.28× faster |
| integer minimum | 1,024 elements, int64 | 930.4 | 725.4 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,800.0 | 5,300.0 | 1.28× faster |
| isnan | 1,024 elements | 707.0 | 551.0 | 1.28× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 18,250.0 | 14,200.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,400.0 | 1.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 18,850.0 | 14,650.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 9,300.0 | 1.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1,020.0 | 790.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,500.0 | 13,500.0 | 1.30× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 400.0 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 4,600.0 | 1.30× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,750.0 | 3,620.0 | 1.31× faster |
| nvarray | 1,024 elements | 360.6 | 274.2 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 4,600.0 | 1.32× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 410.0 | 1.32× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 4,400.0 | 1.32× faster |
| trunc | 1,024 elements | 814.0 | 616.5 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 8,700.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.5 | 133.5 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 9,000.0 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 3,700.0 | 1.32× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,220.0 | 920.0 | 1.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,300.0 | 5,500.0 | 1.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,300.0 | 5,500.0 | 1.33× faster |
| integer multiply | 1,024 elements, int64 | 1,126.4 | 845.4 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,760.0 | 2,070.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 9,050.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,000.0 | 8,950.0 | 1.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,350.0 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,755.0 | 2,050.0 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 13,100.0 | 1.35× faster |
| Output reuse: clip | 512 × 3, float64 | 3,150.0 | 2,330.0 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 4,600.0 | 3,400.0 | 1.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 3,400.0 | 1.35× faster |
| right shift | 1,024 elements | 2,138.8 | 1,580.7 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 19,250.0 | 14,200.0 | 1.36× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,355.0 | 2,470.0 | 1.36× faster |
| Output reuse: rint | 512 × 3, float64 | 980.0 | 720.0 | 1.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,400.0 | 15,700.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,150.0 | 8,900.0 | 1.37× faster |
| count nonzero | 1,024 elements | 1,141.0 | 834.0 | 1.37× faster |
| rint | 1,024 elements | 861.0 | 628.0 | 1.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,950.0 | 16,000.0 | 1.37× faster |
| copysign | 1,024 elements | 3,112.5 | 2,268.5 | 1.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 29,480.0 | 21,470.0 | 1.37× faster |
| Output reuse: right shift | 512 × 3, int64 | 2,090.0 | 1,520.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,570.0 | 5,500.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,160.1 | 2,293.8 | 1.38× faster |
| floor | 1,024 elements | 774.2 | 561.2 | 1.38× faster |
| fmin | 3 elements | 539.0 | 390.0 | 1.38× faster |
| sqrt | 1,024 elements | 1,354.0 | 976.7 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 4,400.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,300.0 | 3,100.0 | 1.39× faster |
| subtract | 1,024 elements | 844.7 | 607.9 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 19,500.0 | 14,000.0 | 1.39× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,775.0 | 1,270.0 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,750.0 | 17,700.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,961.0 | 6,406.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 4,000.0 | 1.40× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 150.0 | 1.40× faster |
| arange | 1,024 elements | 870.6 | 621.6 | 1.40× faster |
| operator.floordiv | 1,024 elements | 9,139.0 | 6,507.7 | 1.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 3,200.0 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,135.0 | 5,070.0 | 1.41× faster |
| negative | 1,024 elements | 751.4 | 533.5 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 4,400.0 | 1.41× faster |
| bitwise xor | 1,024 elements | 1,156.6 | 819.5 | 1.41× faster |
| empty like | 1,024 elements | 523.5 | 370.5 | 1.41× faster |
| signbit | 1,024 elements | 720.5 | 509.5 | 1.41× faster |
| power | 3 elements | 506.4 | 357.4 | 1.42× faster |
| pow | 3 elements | 507.5 | 357.9 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,100.0 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,870.0 | 2,720.3 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,200.0 | 17,000.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 8,900.0 | 6,250.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,425.0 | 2,405.0 | 1.42× faster |
| integer operator.invert | 1,024 elements, int64 | 1,140.0 | 800.3 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 4,000.0 | 1.43× faster |
| iterable | 3 elements | 135.5 | 95.0 | 1.43× faster |
| Output reuse: amin | 512 × 3, float64 | 17,340.0 | 12,150.0 | 1.43× faster |
| bitwise and | 1,024 elements | 1,136.3 | 794.9 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,900.0 | 4,100.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 620.0 | 430.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 3,800.0 | 1.45× faster |
| float64 | scalar 3 | 147.0 | 101.5 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 35,800.0 | 24,700.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,850.0 | 16,400.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 4,400.0 | 1.45× faster |
| multiply | 1,024 elements | 854.3 | 587.1 | 1.46× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,435.0 | 2,360.0 | 1.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,645.0 | 3,875.0 | 1.46× faster |
| Array method: reshape | 1,024 elements | 231.2 | 158.7 | 1.46× faster |
| where(condition): 1d | 8 elements | 510.0 | 350.0 | 1.46× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 5,400.0 | 1.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,055.0 | 21,890.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 3,000.0 | 1.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,530.0 | 20,745.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 3,800.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,750.0 | 15,400.0 | 1.48× faster |
| ceil | 1,024 elements | 793.5 | 536.5 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 18,500.0 | 12,500.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 5,600.0 | 1.48× faster |
| diagonal | 32 × 32 | 839.0 | 566.0 | 1.48× faster |
| bitwise invert | 1,024 elements | 1,098.3 | 740.6 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 23,600.0 | 15,900.0 | 1.48× faster |
| invert | 1,024 elements | 1,099.0 | 739.7 | 1.49× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 4,500.0 | 1.49× faster |
| bitwise not | 1,024 elements | 1,101.9 | 740.0 | 1.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,695.0 | 22,540.0 | 1.49× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,495.0 | 1,000.0 | 1.50× faster |
| normalize | 1,024 elements | 4,233.3 | 2,829.3 | 1.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 4,200.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 37,350.0 | 24,900.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Array method: flatten | 1,024 elements | 585.6 | 389.8 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 47,050.0 | 31,250.0 | 1.51× faster |
| zeros | 3 elements | 206.0 | 136.8 | 1.51× faster |
| operator.right shift | 1,024 elements | 2,374.2 | 1,575.1 | 1.51× faster |
| empty | 3 elements | 201.5 | 133.6 | 1.51× faster |
| multiply | 3 elements | 445.5 | 294.9 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,750.0 | 3,800.0 | 1.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 3,700.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,500.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| around.decimals | 1,024 elements | 4,242.5 | 2,791.5 | 1.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 3,650.0 | 1.52× faster |
| random.seed | seed value | 1,510.5 | 991.5 | 1.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 800.0 | 525.0 | 1.52× faster |
| round.decimals | 1,024 elements | 4,229.5 | 2,773.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,950.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,750.0 | 16,200.0 | 1.53× faster |
| subtract | 3 elements | 450.0 | 294.5 | 1.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,000.0 | 20,250.0 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 21,600.0 | 14,100.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,900.0 | 4,500.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,900.0 | 4,500.0 | 1.53× faster |
| add | 1,024 elements | 917.9 | 597.5 | 1.54× faster |
| remainder | 3 elements | 501.0 | 325.7 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,000.0 | 5,200.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 3,900.0 | 1.54× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,700.0 | 5,000.0 | 1.54× faster |
| bitwise or | 1,024 elements | 1,234.5 | 801.1 | 1.54× faster |
| integer abs | 1,024 elements, int64 | 1,138.1 | 738.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,950.0 | 5,150.0 | 1.54× faster |
| absolute | 1,024 elements | 787.6 | 509.1 | 1.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 19,650.0 | 12,700.0 | 1.55× faster |
| sign | 1,024 elements | 1,680.3 | 1,084.2 | 1.55× faster |
| iterable | 1,024 elements | 149.0 | 96.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 3,600.0 | 1.56× faster |
| mod | 3 elements | 490.0 | 315.0 | 1.56× faster |
| fromiter | 1,024 elements | 18,165.5 | 11,652.5 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 270.5 | 173.5 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,600.0 | 17,650.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,900.0 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 2,035.0 | 1,300.0 | 1.57× faster |
| logical xor | 1,024 elements | 2,314.7 | 1,478.4 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,500.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,650.0 | 3,600.0 | 1.57× faster |
| Array method: prod | 1,024 elements | 1,934.5 | 1,232.5 | 1.57× faster |
| frombuffer | 3 elements | 281.0 | 179.0 | 1.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 30,300.0 | 19,300.0 | 1.57× faster |
| frombuffer.writable | 3 elements | 271.0 | 172.5 | 1.57× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 30,400.0 | 19,350.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 4,000.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 4,000.0 | 1.58× faster |
| random.randint | 1,024 elements | 12,954.0 | 8,210.0 | 1.58× faster |
| integer absolute | 1,024 elements, int64 | 1,160.1 | 735.2 | 1.58× faster |
| Output reuse: floor divide | 512 × 3, float64 | 34,305.0 | 21,740.0 | 1.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 790.0 | 500.0 | 1.58× faster |
| sqrt out | 512 elements | 980.0 | 620.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,800.0 | 4,300.0 | 1.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 800.0 | 505.0 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,650.0 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 920.0 | 580.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,700.0 | 14,300.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,950.0 | 16,950.0 | 1.59× faster |
| Output reuse: invert | 8 × 3, int64 | 510.0 | 320.0 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 31,000.0 | 19,450.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,100.0 | 19,500.0 | 1.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,230.0 | 2,650.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,500.0 | 16,600.0 | 1.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,306.4 | 817.7 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 4,000.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,200.0 | 4,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,450.0 | 19,000.0 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,125.0 | 1,325.0 | 1.60× faster |
| logical or | 1,024 elements | 1,673.0 | 1,042.2 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,850.0 | 16,100.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 31,150.0 | 19,400.0 | 1.61× faster |
| imag | 1,024 elements | 512.5 | 319.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,750.0 | 4,200.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,650.0 | 14,700.0 | 1.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,900.0 | 19,200.0 | 1.61× faster |
| Output reuse: arccos | 8 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 3,600.0 | 1.61× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 2,000.0 | 1,235.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 990.0 | 610.0 | 1.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 473.4 | 291.6 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 7,150.0 | 4,400.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,350.0 | 15,600.0 | 1.62× faster |
| atleast 1d | 3 elements | 315.5 | 194.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,950.0 | 14,100.0 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 7,900.0 | 4,850.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,850.0 | 4,200.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 3,800.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 3,800.0 | 1.63× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,100.0 | 1,900.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 316.0 | 193.5 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,300.0 | 16,650.0 | 1.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,500.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,500.0 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 2,260.0 | 1,375.0 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,465.0 | 890.0 | 1.65× faster |
| Array method: reshape | 3 elements | 236.4 | 143.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,250.0 | 16,500.0 | 1.65× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,389.1 | 841.1 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,800.0 | 2,900.0 | 1.66× faster |
| indices | 32 × 32 | 4,390.0 | 2,652.0 | 1.66× faster |
| interp.periodic | 1,024 elements | 50,876.0 | 30,689.5 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 3,800.0 | 1.66× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,191.8 | 718.7 | 1.66× faster |
| Arguments: take clip | 8 × 3, float64 | 1,360.0 | 820.0 | 1.66× faster |
| integer divide | 1,024 elements, int64 | 2,910.9 | 1,750.4 | 1.66× faster |
| nvarray | 3 elements | 211.8 | 127.2 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,522.2 | 2,715.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,350.0 | 3,800.0 | 1.67× faster |
| frombuffer | 1,024 elements | 284.5 | 170.0 | 1.67× faster |
| flip | 1,024 elements | 497.5 | 297.0 | 1.68× faster |
| unique: return index | 512 elements | 18,185.0 | 10,850.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,650.0 | 13,500.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,050.0 | 4,200.0 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| flip | 3 elements | 497.5 | 296.0 | 1.68× faster |
| Array method: ravel | 1,024 elements | 161.6 | 96.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 3,800.0 | 1.68× faster |
| Array method: ravel | 3 elements | 159.8 | 94.8 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,400.0 | 16,250.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 7,100.0 | 4,200.0 | 1.69× faster |
| divide | 3 elements | 438.2 | 258.9 | 1.69× faster |
| integer true divide | 1,024 elements, int64 | 2,965.5 | 1,750.9 | 1.69× faster |
| true divide | 3 elements | 438.2 | 258.6 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,450.0 | 3,800.0 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,975.0 | 1,160.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 4,100.0 | 1.71× faster |
| Output reuse: isinf | 512 × 3, float64 | 1,575.0 | 920.0 | 1.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,090.0 | 16,990.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 350.0 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 910.0 | 530.0 | 1.72× faster |
| concatenate | 3 elements | 823.5 | 479.5 | 1.72× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 3,350.0 | 1,950.0 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,700.0 | 6,800.0 | 1.72× faster |
| diagonal | 1 × 3 | 1,000.0 | 581.0 | 1.72× faster |
| linalg.norm | 1,024 elements | 1,623.1 | 941.3 | 1.72× faster |
| square | 1,024 elements | 817.5 | 474.0 | 1.72× faster |
| Output reuse: tan | 8 × 3, float64 | 630.0 | 365.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,464.0 | 4,322.0 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 3,700.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,750.0 | 3,900.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,490.0 | 17,010.0 | 1.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 790.0 | 455.0 | 1.74× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,006.9 | 1,730.6 | 1.74× faster |
| floor divide | 3 elements | 493.9 | 283.7 | 1.74× faster |
| square | 3 elements | 448.5 | 257.5 | 1.74× faster |
| determinant | 32 × 32 | 11,750.0 | 6,730.2 | 1.75× faster |
| copysign | 3 elements | 493.5 | 282.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,400.0 | 1.75× faster |
| fromiter | 3 elements | 613.5 | 350.5 | 1.75× faster |
| trunc | 3 elements | 436.5 | 248.0 | 1.76× faster |
| concatenate | 1,024 elements | 1,545.5 | 878.0 | 1.76× faster |
| Array method: copy | 1,024 elements | 588.3 | 334.2 | 1.76× faster |
| Output reuse: stack | 512 × 3, float64 | 8,850.0 | 5,020.0 | 1.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 28,600.0 | 16,200.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 2,120.0 | 1,200.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,900.0 | 1.77× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,380.0 | 1,910.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,800.0 | 4,400.0 | 1.77× faster |
| Array method: astype | 1,024 elements | 1,091.0 | 615.0 | 1.77× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,895.0 | 2,750.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 19,950.0 | 11,200.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 24,800.0 | 13,900.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,800.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 9,300.0 | 5,200.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,400.0 | 1.79× faster |
| ndim | 3 elements | 225.0 | 125.5 | 1.79× faster |
| 3D vector addition | pre-existing rows | 496.8 | 276.9 | 1.79× faster |
| unique | 1,024 elements | 15,688.5 | 8,743.0 | 1.79× faster |
| linalg.det | 32 × 32 | 12,076.5 | 6,725.7 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.0 | 5,400.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,150.0 | 2,300.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,550.0 | 8,050.0 | 1.81× faster |
| isscalar | 1,024 elements | 698.0 | 385.5 | 1.81× faster |
| fabs | 3 elements | 429.5 | 237.0 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| empty like | 3 elements | 348.5 | 192.0 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 511.0 | 281.4 | 1.82× faster |
| fmax | 3 elements | 521.5 | 287.0 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| mod | 1,024 elements | 15,654.5 | 8,607.0 | 1.82× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 50,800.0 | 27,900.0 | 1.82× faster |
| remainder | 1,024 elements | 15,722.0 | 8,622.0 | 1.82× faster |
| var | 1,024 elements | 13,059.0 | 7,159.5 | 1.82× faster |
| 2D vector addition | pre-existing rows | 495.9 | 271.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 4,050.0 | 1.83× faster |
| diff | 1,024 elements | 3,426.5 | 1,873.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,990.0 | 1,630.0 | 1.83× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 900.0 | 490.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,800.0 | 3,700.0 | 1.84× faster |
| Output reuse: equal | 8 × 3, float64 | 800.0 | 435.0 | 1.84× faster |
| 2D vector subtraction | pre-existing rows | 503.7 | 273.7 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,100.0 | 4,400.0 | 1.84× faster |
| arcsinh | 3 elements | 475.5 | 258.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 7,750.0 | 4,200.0 | 1.85× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 30,500.0 | 16,500.0 | 1.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 503.1 | 271.4 | 1.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,300.0 | 1,775.0 | 1.86× faster |
| squeeze | 1 × 3 | 380.5 | 204.5 | 1.86× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,960.0 | 1,590.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 8,500.0 | 4,550.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,300.0 | 1.87× faster |
| array equal | 1,024 elements | 2,510.0 | 1,342.0 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,500.0 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,530.0 | 2,940.0 | 1.88× faster |
| size | 3 elements | 257.0 | 136.5 | 1.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,740.0 | 1,455.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,800.0 | 3,600.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| sin out | 8 elements | 510.0 | 270.0 | 1.89× faster |
| Output reuse: negative | 512 × 3, float64 | 1,020.0 | 540.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,700.0 | 4,600.0 | 1.89× faster |
| Array protocol: unpickle | 3 int64 elements | 3,982.7 | 2,103.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,550.0 | 2,400.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 740.0 | 390.0 | 1.90× faster |
| size | 1,024 elements | 260.0 | 137.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 950.0 | 500.0 | 1.90× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,940.0 | 1,020.0 | 1.90× faster |
| ndim | 1,024 elements | 223.5 | 117.5 | 1.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| linspace: retstep=True | 512 samples | 6,865.0 | 3,600.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,250.0 | 1.91× faster |
| exp | 3 elements | 438.0 | 229.5 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 2,100.0 | 1,100.0 | 1.91× faster |
| Array method: min | 1,024 elements | 980.7 | 513.5 | 1.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: add | 512 × 3, float64 | 1,225.0 | 640.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,620.0 | 16,510.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: abs | 512 × 3, float64 | 1,035.0 | 540.0 | 1.92× faster |
| array | 3 elements | 406.1 | 211.8 | 1.92× faster |
| where(condition): 1d | 512 elements | 2,420.0 | 1,260.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 7,900.0 | 4,100.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 5,650.0 | 1.93× faster |
| Array method: max | 1,024 elements | 967.1 | 500.2 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,200.0 | 620.0 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,950.0 | 4,100.0 | 1.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,370.0 | 1,220.0 | 1.94× faster |
| Arguments: argsort descending | 512 × 3, float64 | 15,580.0 | 8,010.0 | 1.95× faster |
| fmin.different | 3 elements | 467.0 | 240.0 | 1.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,400.0 | 7,400.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 3,900.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| rad2deg | 3 elements | 407.8 | 208.9 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,000.0 | 4,600.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,300.0 | 1.96× faster |
| var | 3 elements | 10,907.0 | 5,559.5 | 1.96× faster |
| logical xor | 3 elements | 451.8 | 229.5 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,100.0 | 10,700.0 | 1.97× faster |
| in-place mod | 1,024 elements | 16,700.0 | 8,450.0 | 1.98× faster |
| Array method: flatten | 3 elements | 304.1 | 153.4 | 1.98× faster |
| Arguments: stack axis | 512 × 3, float64 | 9,675.0 | 4,870.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,950.0 | 4,000.0 | 1.99× faster |
| hypot | 1,024 elements | 10,655.0 | 5,357.5 | 1.99× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 975.0 | 490.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,300.0 | 11,200.0 | 1.99× faster |
| arcsin | 3 elements | 441.5 | 221.5 | 1.99× faster |
| sinh | 3 elements | 456.5 | 229.0 | 1.99× faster |
| degrees | 3 elements | 410.6 | 205.8 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,905.0 | 7,470.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,950.0 | 11,000.0 | 2.00× faster |
| arctan | 3 elements | 441.0 | 221.0 | 2.00× faster |
| array equiv | 1,024 elements | 2,929.5 | 1,466.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,200.0 | 4,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| integer remainder | 1,024 elements, int64 | 9,004.5 | 4,491.0 | 2.01× faster |
| log | 3 elements | 441.5 | 220.0 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,050.0 | 5,500.0 | 2.01× faster |
| deg2rad | 3 elements | 408.7 | 202.7 | 2.02× faster |
| integer mod | 1,024 elements, int64 | 9,072.0 | 4,498.2 | 2.02× faster |
| logical or | 3 elements | 457.2 | 226.6 | 2.02× faster |
| atleast 2d | 3 elements | 580.5 | 287.5 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,950.0 | 2,450.0 | 2.02× faster |
| radians | 3 elements | 410.7 | 203.2 | 2.02× faster |
| bincount | 3 elements | 461.0 | 228.0 | 2.02× faster |
| rint | 3 elements | 448.0 | 221.5 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 4,250.0 | 2,100.0 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 2,100.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,300.0 | 4,100.0 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,376.3 | 679.6 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 3,800.0 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 7,400.0 | 3,650.0 | 2.03× faster |
| expm1 | 3 elements | 443.0 | 218.5 | 2.03× faster |
| conjugate | 3 elements | 428.0 | 211.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,800.0 | 5,800.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,350.0 | 4,100.0 | 2.04× faster |
| Array method: copy | 3 elements | 304.1 | 149.3 | 2.04× faster |
| split | 3 elements | 14,686.5 | 7,201.0 | 2.04× faster |
| log2 | 3 elements | 453.0 | 222.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,100.0 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 471.6 | 230.3 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,400.0 | 4,100.0 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,665.0 | 810.0 | 2.06× faster |
| iscomplexobj | 3 elements | 275.5 | 134.0 | 2.06× faster |
| iscomplexobj | 1,024 elements | 275.5 | 134.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 9,050.0 | 4,400.0 | 2.06× faster |
| log1p | 3 elements | 459.5 | 223.0 | 2.06× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 765.0 | 370.0 | 2.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 910.0 | 440.0 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,250.0 | 3,500.0 | 2.07× faster |
| log10 | 3 elements | 443.5 | 214.0 | 2.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 31,400.0 | 15,150.0 | 2.07× faster |
| atleast 2d | 1,024 elements | 599.5 | 289.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 3,800.0 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,690.0 | 810.0 | 2.09× faster |
| imag | 3 elements | 357.0 | 171.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.0 | 1,100.0 | 2.09× faster |
| sqrt out | 8 elements | 460.0 | 220.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 6,900.0 | 3,300.0 | 2.09× faster |
| arctan2 | 3 elements | 481.9 | 229.7 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 12,600.0 | 6,000.0 | 2.10× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,680.0 | 800.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 498.3 | 237.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 46,450.0 | 22,000.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 2,100.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,700.0 | 4,100.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 11,050.0 | 5,200.0 | 2.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,700.0 | 14,900.0 | 2.13× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,640.0 | 770.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,200.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 11,550.0 | 5,400.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 6,363.0 | 2,970.6 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,800.0 | 4,100.0 | 2.15× faster |
| integer pow | 3 elements, int64 | 444.1 | 206.8 | 2.15× faster |
| unique: return counts | 512 elements | 15,195.0 | 7,070.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 465.2 | 216.4 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| integer power | 3 elements, int64 | 445.0 | 206.9 | 2.15× faster |
| integer subtract | 1,024 elements, int64 | 1,138.7 | 528.8 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,450.0 | 14,600.0 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 905.0 | 420.0 | 2.15× faster |
| integer add | 3 elements, int64 | 450.3 | 208.8 | 2.16× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,715.0 | 795.0 | 2.16× faster |
| linspace | 1,024 elements | 7,005.2 | 3,246.2 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 452.5 | 209.6 | 2.16× faster |
| 2D vector addition | existing row, tuple as left operand | 824.1 | 380.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 3,600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 9,100.0 | 4,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,350.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,900.0 | 14,200.0 | 2.18× faster |
| equal | 3 elements | 464.8 | 213.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,500.0 | 2.18× faster |
| prod | 1,024 elements | 2,719.0 | 1,248.0 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 498.0 | 228.5 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 12,100.0 | 5,550.0 | 2.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,690.0 | 1,690.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 3,800.0 | 2.18× faster |
| integer equal | 3 elements, int64 | 460.8 | 210.7 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 31,500.0 | 14,400.0 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,100.0 | 14,200.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 31,550.0 | 14,400.0 | 2.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,550.0 | 2.19× faster |
| not equal | 3 elements | 466.3 | 212.2 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.0 | 5,800.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,350.0 | 13,800.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place mod | 3 elements | 2,200.0 | 1,000.0 | 2.20× faster |
| greater equal | 3 elements | 465.1 | 211.3 | 2.20× faster |
| integer mod | 3 elements, int64 | 476.2 | 216.2 | 2.20× faster |
| column stack | 1,024 elements | 3,676.5 | 1,668.5 | 2.20× faster |
| left shift | 3 elements | 449.7 | 203.9 | 2.21× faster |
| bitwise and | 3 elements | 446.3 | 202.2 | 2.21× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,855.0 | 840.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 3,100.0 | 2.21× faster |
| copy | 1,024 elements | 917.5 | 415.0 | 2.21× faster |
| cumprod | 1,024 elements | 5,937.9 | 2,684.5 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 3,100.0 | 1,400.0 | 2.21× faster |
| bitwise xor | 3 elements | 450.4 | 203.4 | 2.21× faster |
| isinf | 3 elements | 443.0 | 200.0 | 2.21× faster |
| Output reuse: signbit | 512 × 3, float64 | 1,440.0 | 650.0 | 2.22× faster |
| Output reuse: conjugate | 8 × 3, float64 | 920.0 | 415.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,400.0 | 13,250.0 | 2.22× faster |
| Array method: astype | 3 elements | 399.5 | 179.6 | 2.22× faster |
| greater | 3 elements | 470.1 | 211.1 | 2.23× faster |
| matmul | 1,024 elements | 1,143.1 | 513.2 | 2.23× faster |
| right shift | 3 elements | 454.7 | 204.1 | 2.23× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,805.0 | 810.0 | 2.23× faster |
| where(condition): 2d | 512 × 2 | 7,980.0 | 3,580.0 | 2.23× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,360.0 | 610.0 | 2.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 40,050.0 | 17,900.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| isnan | 3 elements | 446.5 | 199.5 | 2.24× faster |
| integer less equal | 3 elements, int64 | 537.0 | 239.9 | 2.24× faster |
| Output reuse: amax | 512 × 3, float64 | 17,340.0 | 7,745.0 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| less equal | 3 elements | 469.3 | 209.5 | 2.24× faster |
| Output reuse: divide | 512 × 3, float64 | 2,510.0 | 1,120.0 | 2.24× faster |
| signbit | 3 elements | 448.5 | 199.5 | 2.25× faster |
| isfinite | 3 elements | 451.0 | 200.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place power | 1,024 elements | 2,250.0 | 1,000.0 | 2.25× faster |
| less | 3 elements | 476.2 | 211.1 | 2.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,320.8 | 584.9 | 2.26× faster |
| integer multiply | 3 elements, int64 | 447.6 | 198.0 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| Output reuse: isfinite | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,380.0 | 2,815.0 | 2.27× faster |
| integer greater | 3 elements, int64 | 472.9 | 208.4 | 2.27× faster |
| Output reuse: remainder | 512 × 3, float64 | 28,655.0 | 12,625.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,820.0 | 800.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,650.0 | 3,800.0 | 2.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| dot | 1,024 elements | 905.1 | 395.9 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,035.0 | 890.0 | 2.29× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,465.0 | 2,390.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,400.0 | 2.29× faster |
| logical and | 3 elements | 459.5 | 200.2 | 2.30× faster |
| floor | 3 elements | 420.6 | 182.9 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 3,000.0 | 1,300.0 | 2.31× faster |
| ceil | 3 elements | 420.6 | 181.8 | 2.31× faster |
| integer less | 3 elements, int64 | 557.7 | 240.5 | 2.32× faster |
| bitwise or | 3 elements | 471.6 | 203.2 | 2.32× faster |
| real | 1,024 elements | 233.5 | 100.5 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 6,050.0 | 2,600.0 | 2.33× faster |
| isscalar | 3 elements | 1,395.5 | 598.5 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| real | 3 elements | 234.5 | 100.0 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 6,100.0 | 2,600.0 | 2.35× faster |
| array split | 1,024 elements | 10,204.0 | 4,348.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 2,350.0 | 1,000.0 | 2.35× faster |
| Output reuse: round | 8 × 3, float64 | 1,340.0 | 570.0 | 2.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 850.0 | 2.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,790.0 | 760.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,300.0 | 12,400.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,200.0 | 2.36× faster |
| Output reuse: abs | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| operator.matmul | 1,024 elements | 1,095.0 | 463.0 | 2.37× faster |
| copy | 3 elements | 540.5 | 228.5 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 3,800.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 2,300.0 | 2.37× faster |
| argmax | 1,024 elements | 1,432.0 | 604.0 | 2.37× faster |
| Arguments: interp period | 512 elements | 23,010.0 | 9,690.0 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| linspace: dtype=int64 | 512 samples | 9,385.0 | 3,940.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 2,150.0 | 900.0 | 2.39× faster |
| conjugate | 1,024 elements | 924.0 | 385.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| minimum | 3 elements | 464.4 | 193.1 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 3,900.0 | 2.41× faster |
| Arguments: searchsorted right | 512 elements | 1,230.0 | 510.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.0 | 2,300.0 | 2.41× faster |
| maximum | 3 elements | 471.3 | 195.3 | 2.41× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,525.0 | 1,455.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer subtract | 3 elements, int64 | 482.7 | 198.7 | 2.43× faster |
| iscomplex | 1,024 elements | 772.5 | 317.5 | 2.43× faster |
| squared distance | 1,024 elements | 2,233.4 | 917.6 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| integer operator.add | 1,024 elements, int64 | 1,336.9 | 548.5 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| Output reuse: left shift | 8 × 3, int64 | 1,000.0 | 410.0 | 2.44× faster |
| integer not equal | 3 elements, int64 | 725.9 | 297.6 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,700.0 | 2.45× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,150.0 | 470.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| arccos | 3 elements | 424.2 | 172.5 | 2.46× faster |
| unravel index | 3 elements | 1,007.5 | 409.5 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: unique options | 512 elements | 37,660.0 | 15,295.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 3,450.0 | 1,400.0 | 2.46× faster |
| around.decimals | 3 elements | 2,743.0 | 1,112.0 | 2.47× faster |
| round.decimals | 3 elements | 2,723.5 | 1,103.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,620.0 | 13,952.0 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,450.0 | 2.49× faster |
| squared length | 1,024 elements | 965.5 | 387.7 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 384.5 | 154.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,000.0 | 5,600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 800.0 | 2.50× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,470.0 | 12,955.0 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,150.0 | 2,450.0 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 8,800.0 | 3,500.0 | 2.51× faster |
| inner | 1,024 elements | 1,164.0 | 462.5 | 2.52× faster |
| integer positive | 3 elements, int64 | 409.3 | 162.0 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,200.0 | 2,450.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,200.0 | 2,450.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,100.0 | 3,200.0 | 2.53× faster |
| tan | 3 elements | 418.8 | 165.4 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| Output reuse: add | 8 × 3, float64 | 1,445.0 | 570.0 | 2.54× faster |
| integer negative | 3 elements, int64 | 416.1 | 164.1 | 2.54× faster |
| Array protocol: iter | 1,024 int64 elements | 34,719.0 | 13,690.0 | 2.54× faster |
| operator.floordiv | 3 elements | 542.1 | 213.6 | 2.54× faster |
| bitwise not | 3 elements | 409.1 | 160.8 | 2.54× faster |
| nanmax | 1,024 elements, finite/NaN | 3,603.5 | 1,412.0 | 2.55× faster |
| sin | 3 elements | 412.4 | 161.5 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| in-place right shift | 1,024 elements | 2,300.0 | 900.0 | 2.56× faster |
| positive | 3 elements | 415.4 | 162.1 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,300.0 | 2.57× faster |
| bitwise invert | 3 elements | 410.7 | 160.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 15,150.0 | 5,900.0 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 3,600.0 | 1,400.0 | 2.57× faster |
| cos | 3 elements | 417.7 | 162.3 | 2.57× faster |
| integer operator.power | 3 elements, int64 | 491.9 | 189.7 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 515.6 | 198.5 | 2.60× faster |
| nanmin | 1,024 elements, finite/NaN | 3,794.0 | 1,459.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 2,500.0 | 2.60× faster |
| sign | 3 elements | 421.2 | 162.0 | 2.60× faster |
| invert | 3 elements | 415.9 | 159.8 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,700.0 | 1,805.0 | 2.60× faster |
| operator.divmod | 3 elements | 1,305.3 | 501.1 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 434.0 | 166.5 | 2.61× faster |
| Output reuse: positive | 512 × 3, float64 | 1,160.0 | 445.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| iscomplex | 3 elements | 655.0 | 251.0 | 2.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 2,950.0 | 2.61× faster |
| integer divmod | 3 elements, int64 | 1,227.0 | 469.7 | 2.61× faster |
| integer absolute | 3 elements, int64 | 411.4 | 157.2 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,900.0 | 3,400.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 411.6 | 157.2 | 2.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,635.0 | 1,770.0 | 2.62× faster |
| eye | 32 × 32 | 1,745.0 | 666.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 800.0 | 2.62× faster |
| operator.right shift | 3 elements | 512.6 | 195.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 2,300.0 | 2.63× faster |
| positive | 1,024 elements | 897.3 | 341.0 | 2.63× faster |
| integer maximum | 3 elements, int64 | 454.2 | 172.6 | 2.63× faster |
| flatnonzero | 1,024 elements | 6,080.0 | 2,306.5 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| transpose | 16 × 64 | 423.5 | 160.5 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| transpose | 1 × 3 | 425.5 | 161.0 | 2.64× faster |
| logical not | 3 elements | 427.5 | 161.4 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 31,675.0 | 11,935.0 | 2.65× faster |
| vstack | 1,024 elements | 3,141.0 | 1,180.0 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 507.4 | 190.5 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,100.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 452.6 | 169.5 | 2.67× faster |
| integer operator.greater | 3 elements, int64 | 506.5 | 189.5 | 2.67× faster |
| operator.xor | 3 elements | 509.9 | 190.7 | 2.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 509.3 | 190.2 | 2.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,750.0 | 1,400.0 | 2.68× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,340.0 | 500.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| integer operator.less | 3 elements, int64 | 510.7 | 190.4 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,650.0 | 2,100.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,900.0 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 511.7 | 189.7 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 3,550.0 | 2.70× faster |
| abs | 1,024 elements | 1,391.2 | 514.4 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 9,200.0 | 3,400.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| result type | 1,024 elements | 233.2 | 85.9 | 2.71× faster |
| result type | 3 elements | 233.3 | 85.7 | 2.72× faster |
| shape | 3 elements | 252.0 | 92.5 | 2.72× faster |
| Output reuse: hypot | 8 × 3, float64 | 1,730.0 | 635.0 | 2.72× faster |
| integer operator.bitwise or | 3 elements, int64 | 516.9 | 189.7 | 2.72× faster |
| sqrt | 3 elements | 407.8 | 149.6 | 2.73× faster |
| shape | 1,024 elements | 252.5 | 92.5 | 2.73× faster |
| integer operator.not equal | 3 elements, int64 | 515.5 | 188.8 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: sum | 512 × 3, float64 | 8,440.0 | 3,090.0 | 2.73× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,050.0 | 750.0 | 2.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,310.0 | 1,210.0 | 2.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 29,300.0 | 10,700.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,300.0 | 2.74× faster |
| integer operator.equal | 3 elements, int64 | 521.8 | 190.1 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| integer add | 1,024 elements, int64 | 1,561.0 | 566.8 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,600.0 | 5,300.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 9,100.0 | 3,300.0 | 2.76× faster |
| integer operator.multiply | 3 elements, int64 | 495.3 | 179.3 | 2.76× faster |
| isneginf | 1,024 elements | 2,718.5 | 984.0 | 2.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,240.0 | 810.0 | 2.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 32,650.0 | 11,800.0 | 2.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,650.0 | 2,400.0 | 2.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 422.9 | 152.4 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 2,000.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,500.0 | 2,700.0 | 2.78× faster |
| absolute | 3 elements | 424.9 | 152.9 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,900.0 | 3,200.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,300.0 | 2.78× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,544.1 | 554.9 | 2.78× faster |
| integer operator.add | 3 elements, int64 | 497.9 | 178.8 | 2.78× faster |
| abs | 3 elements | 425.6 | 152.6 | 2.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,420.0 | 5,875.0 | 2.79× faster |
| negative | 3 elements | 429.0 | 153.3 | 2.80× faster |
| diag | 3 elements | 1,690.5 | 604.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| count nonzero | 3 elements | 341.5 | 121.5 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 428.1 | 152.1 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,700.0 | 3,800.0 | 2.82× faster |
| integer operator.subtract | 3 elements, int64 | 508.5 | 180.1 | 2.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 37,105.0 | 13,135.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,700.0 | 5,200.0 | 2.83× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,470.0 | 1,580.0 | 2.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 70,800.0 | 25,000.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| integer positive | 1,024 elements, int64 | 975.2 | 341.7 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,800.0 | 2.86× faster |
| linspace: dtype=bool | 512 samples | 8,735.0 | 3,050.0 | 2.86× faster |
| argmin | 1,024 elements | 1,411.5 | 492.5 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 3,450.0 | 2.87× faster |
| array split | 3 elements | 9,942.5 | 3,459.0 | 2.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,755.0 | 4,785.0 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,650.0 | 3,700.0 | 2.88× faster |
| operator.left shift | 3 elements | 569.3 | 197.6 | 2.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,350.0 | 2.89× faster |
| linspace: dtype=float64 | 512 samples | 7,750.0 | 2,675.0 | 2.90× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 870.0 | 300.0 | 2.90× faster |
| where | 1,024 elements | 2,442.4 | 842.0 | 2.90× faster |
| nonzero | 3 elements | 722.5 | 249.0 | 2.90× faster |
| reshape | 1,024 elements | 756.5 | 260.5 | 2.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| interp.unordered | 1,024 elements | 43,159.5 | 14,782.5 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 20,200.0 | 6,900.0 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,050.0 | 700.0 | 2.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 18,750.0 | 6,400.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,830.0 | 1,300.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,550.0 | 2,900.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,800.0 | 5,000.0 | 2.96× faster |
| Arguments: take clip | 512 × 3, float64 | 6,940.0 | 2,340.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 2,600.0 | 875.0 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 22,600.0 | 7,600.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,200.0 | 4,100.0 | 2.98× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1,610.0 | 540.0 | 2.98× faster |
| integer operator.positive | 3 elements, int64 | 441.8 | 148.1 | 2.98× faster |
| integer operator.positive | 1,024 elements, int64 | 1,015.5 | 340.3 | 2.98× faster |
| integer operator.remainder | 1,024 elements, int64 | 14,265.5 | 4,776.4 | 2.99× faster |
| Output reuse: prod | 512 × 3, float64 | 7,860.0 | 2,630.0 | 2.99× faster |
| random.rand | 3 elements | 686.5 | 229.5 | 2.99× faster |
| integer operator.invert | 3 elements, int64 | 442.6 | 147.8 | 2.99× faster |
| integer operator.negative | 3 elements, int64 | 449.0 | 149.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 700.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D vector unary plus | pre-existing rows | 444.9 | 148.2 | 3.00× faster |
| 3D vector unary plus | pre-existing rows | 445.9 | 148.3 | 3.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,840.0 | 2,605.0 | 3.01× faster |
| variable-count repeat | 512 elements, float64, reversed | 20,200.0 | 6,700.0 | 3.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,505.0 | 830.0 | 3.02× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,135.0 | 2,360.0 | 3.02× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,825.0 | 3,570.0 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 850.0 | 280.0 | 3.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 53,350.0 | 17,550.0 | 3.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,525.0 | 500.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,650.0 | 4,800.0 | 3.05× faster |
| take | 1,024 elements | 4,859.0 | 1,588.5 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,400.0 | 6,000.0 | 3.07× faster |
| Arguments: index range | 8 × 3, float64 | 2,760.0 | 900.0 | 3.07× faster |
| nonzero | 1,024 elements | 6,004.0 | 1,955.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,050.0 | 4,900.0 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,050.0 | 3.07× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,230.0 | 400.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,300.0 | 5,300.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 24,800.0 | 8,050.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,930.0 | 620.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 602.5 | 193.5 | 3.11× faster |
| reshape | 3 elements | 763.0 | 245.0 | 3.11× faster |
| integer operator.absolute | 3 elements, int64 | 445.7 | 142.4 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,600.0 | 3.13× faster |
| bool | scalar 1,024 | 311.5 | 99.5 | 3.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 12,550.0 | 4,000.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 603.0 | 192.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,700.0 | 5,300.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,400.0 | 5,200.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,230.0 | 390.0 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 950.9 | 300.6 | 3.16× faster |
| in-place bitwise or | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| distance | 1,024 elements | 3,100.5 | 978.9 | 3.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 1,490.0 | 470.0 | 3.17× faster |
| column stack | 3 elements | 2,302.5 | 726.0 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,970.0 | 620.0 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,750.0 | 5,250.0 | 3.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 2,170.0 | 680.0 | 3.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,635.0 | 825.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 3 | 314.5 | 98.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| stack | 1,024 elements | 3,459.8 | 1,073.3 | 3.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 10,650.0 | 3,300.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| identity | 32 × 32 | 2,289.0 | 703.0 | 3.26× faster |
| flatnonzero | 3 elements | 1,209.5 | 370.5 | 3.26× faster |
| array equal | 3 elements | 1,579.5 | 483.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,715.0 | 830.0 | 3.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,030.0 | 620.0 | 3.27× faster |
| round | 1,024 elements | 1,756.5 | 536.1 | 3.28× faster |
| eye | 2 × 2 | 1,527.0 | 465.5 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,400.0 | 5,300.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,400.0 | 3.28× faster |
| Array method: prod | 3 elements | 780.0 | 237.5 | 3.28× faster |
| Array method: all | 1,024 elements | 2,754.7 | 837.0 | 3.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,900.0 | 2,400.0 | 3.29× faster |
| isposinf | 1,024 elements | 3,335.0 | 1,013.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,500.0 | 4,400.0 | 3.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| linspace: endpoint=False | 512 samples | 5,930.0 | 1,795.0 | 3.30× faster |
| Output reuse: square | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,540.0 | 1,070.0 | 3.31× faster |
| around | 1,024 elements | 1,945.0 | 587.0 | 3.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,130.0 | 2,150.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,600.0 | 4,400.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,600.0 | 5,300.0 | 3.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 2,060.0 | 620.0 | 3.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 600.0 | 3.33× faster |
| full | 1,024 elements | 1,195.0 | 358.5 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 83,250.0 | 24,950.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,850.0 | 4,150.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,700.0 | 5,300.0 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,200.0 | 4,850.0 | 3.34× faster |
| vstack | 3 elements | 2,495.5 | 747.0 | 3.34× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.5 | 110.5 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,900.0 | 4,750.0 | 3.35× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,050.0 | 2,400.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 7,550.0 | 2,250.0 | 3.36× faster |
| sort | 3 elements, non-monotonic | 1,079.0 | 321.5 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,050.0 | 1,800.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 2,350.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,400.0 | 5,150.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 4,700.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,950.0 | 3.38× faster |
| array equiv | 3 elements | 1,997.5 | 590.0 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 1,560.0 | 460.0 | 3.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,450.0 | 1,900.0 | 3.39× faster |
| broadcast arrays | 3 elements | 1,368.5 | 403.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 3D vector negation | pre-existing rows | 468.2 | 137.7 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,053.5 | 309.8 | 3.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 1,550.0 | 455.0 | 3.41× faster |
| Output reuse: take | 512 × 3, float64 | 6,660.0 | 1,950.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 2,400.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,400.0 | 4,800.0 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,700.0 | 4,300.0 | 3.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,385.0 | 990.0 | 3.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,245.0 | 1,530.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| fliplr | 3 elements | 421.0 | 122.0 | 3.45× faster |
| fliplr | 1,024 elements | 421.0 | 122.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,063.9 | 308.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,065.3 | 308.3 | 3.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 2,400.0 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,036.7 | 299.4 | 3.46× faster |
| Array method: sum | 1,024 elements | 1,028.3 | 296.3 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,064.3 | 305.9 | 3.48× faster |
| Array method: max | 3 elements | 750.3 | 214.5 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,700.0 | 4,200.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| moveaxis | 16 × 64 | 2,459.0 | 702.5 | 3.50× faster |
| broadcast arrays | 1,024 elements | 1,410.5 | 402.5 | 3.50× faster |
| diag | 32 elements | 2,272.5 | 648.0 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 12,130.0 | 3,455.0 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,041.7 | 296.6 | 3.51× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,110.0 | 600.0 | 3.52× faster |
| divmod | 3 elements | 1,265.6 | 359.6 | 3.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,890.0 | 820.0 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| Output reuse: less equal | 8 × 3, float64 | 1,570.0 | 445.0 | 3.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,205.0 | 1,190.0 | 3.53× faster |
| Output reuse: std | 512 × 3, float64 | 32,265.0 | 9,130.0 | 3.53× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,545.0 | 720.0 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,063.7 | 300.8 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,000.0 | 4,800.0 | 3.54× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,087.5 | 306.5 | 3.55× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,775.0 | 500.0 | 3.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,880.0 | 3,055.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,096.1 | 307.3 | 3.57× faster |
| cumsum | 1,024 elements | 4,507.5 | 1,260.0 | 3.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.0 | 2,400.0 | 3.58× faster |
| Array method: min | 3 elements | 766.0 | 213.6 | 3.59× faster |
| full like | 1,024 elements | 1,604.0 | 447.0 | 3.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 765.0 | 3.59× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,080.2 | 300.3 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,096.7 | 304.5 | 3.60× faster |
| identity | 2 × 2 | 1,804.5 | 501.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,220.0 | 1,170.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 2,300.0 | 3.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| Arguments: searchsorted right | 8 elements | 1,300.0 | 360.0 | 3.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 2,240.0 | 620.0 | 3.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,045.0 | 1,395.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,114.3 | 308.1 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,139.0 | 314.0 | 3.63× faster |
| moveaxis | 1 × 3 | 2,461.5 | 678.5 | 3.63× faster |
| clip | 1,024 elements | 3,052.0 | 840.9 | 3.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,450.0 | 1,500.0 | 3.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,750.0 | 3,500.0 | 3.64× faster |
| allclose | 1,024 elements | 27,103.0 | 7,429.5 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,132.5 | 310.1 | 3.65× faster |
| Array protocol: iter | 3 int64 elements | 642.6 | 175.7 | 3.66× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,120.0 | 2,220.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,050.0 | 2,200.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,600.0 | 4,800.0 | 3.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,300.0 | 900.0 | 3.67× faster |
| ptp | 1,024 elements | 3,052.0 | 830.5 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,121.3 | 305.0 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,190.0 | 1,410.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,100.0 | 2,200.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,100.0 | 2,200.0 | 3.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,100.0 | 2,200.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 11,250.0 | 3,050.0 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,150.0 | 311.4 | 3.69× faster |
| 3D vector addition | existing row, tuple as left operand | 858.5 | 232.4 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,650.0 | 3.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,810.0 | 4,005.0 | 3.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 850.0 | 3.71× faster |
| int64 | scalar 1,024 | 349.0 | 93.5 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 11,200.0 | 3,000.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,250.0 | 3,800.0 | 3.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: stack | 8 × 3, float64 | 3,150.0 | 840.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| isclose | 1,024 elements | 29,091.0 | 7,692.5 | 3.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 1,027.7 | 270.6 | 3.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,600.0 | 2,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,500.0 | 3.80× faster |
| int64 | scalar 3 | 355.0 | 93.0 | 3.82× faster |
| Array method: any | 3 elements | 1,460.5 | 382.0 | 3.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 2,300.0 | 600.0 | 3.83× faster |
| intp | scalar 3 | 355.0 | 92.5 | 3.84× faster |
| intp | scalar 1,024 | 355.5 | 92.5 | 3.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,000.0 | 3.85× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,725.0 | 2,005.0 | 3.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 816.2 | 211.6 | 3.86× faster |
| trace | 32 × 32 | 1,489.0 | 384.5 | 3.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 816.9 | 210.7 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 817.3 | 210.4 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,200.0 | 2,100.0 | 3.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,600.0 | 2,200.0 | 3.91× faster |
| hstack | 1,024 elements | 2,567.6 | 656.6 | 3.91× faster |
| rollaxis | 1 × 3 | 740.5 | 189.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,450.0 | 1,900.0 | 3.92× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,490.0 | 1,145.0 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 5,100.0 | 1,300.0 | 3.92× faster |
| rollaxis | 16 × 64 | 742.0 | 189.0 | 3.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| take | 3 elements | 1,108.5 | 281.5 | 3.94× faster |
| repeat | 3 elements | 1,054.0 | 267.5 | 3.94× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,655.0 | 420.0 | 3.94× faster |
| stack | 3 elements | 2,510.8 | 635.9 | 3.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,250.0 | 3,100.0 | 3.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,570.0 | 650.0 | 3.95× faster |
| 3D vector subtraction | existing row, tuple as left operand | 858.4 | 217.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 839.6 | 212.2 | 3.96× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 1,700.0 | 3.97× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 1,700.0 | 3.97× faster |
| amin | 1,024 elements | 1,773.1 | 445.9 | 3.98× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,625.0 | 660.0 | 3.98× faster |
| Array protocol: contains | 1,024 int64 elements | 2,413.8 | 606.4 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,745.0 | 1,440.0 | 3.99× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 848.1 | 212.2 | 4.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 2,200.0 | 550.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 1,850.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 809.2 | 202.2 | 4.00× faster |
| ravel multi index | 3 elements | 1,313.5 | 326.0 | 4.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 6,050.0 | 1,500.0 | 4.03× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,650.0 | 1,400.0 | 4.04× faster |
| full like | 3 elements | 1,195.5 | 295.5 | 4.05× faster |
| 2D vector negation | pre-existing rows | 555.8 | 137.2 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,650.0 | 900.0 | 4.06× faster |
| amax | 1,024 elements | 1,760.7 | 434.1 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,350.0 | 2,050.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 5,060.0 | 1,240.0 | 4.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 900.0 | 220.0 | 4.09× faster |
| 3D vector addition | existing row, tuple as right operand | 877.1 | 213.4 | 4.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 855.7 | 208.0 | 4.11× faster |
| cross | 1,024 × 3 | 28,899.0 | 7,020.8 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 906.3 | 219.9 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,250.0 | 2,000.0 | 4.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 950.0 | 230.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,475.0 | 2,050.0 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 882.2 | 212.9 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 79,230.0 | 18,940.0 | 4.18× faster |
| arange | 3 elements | 887.0 | 211.8 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 918.7 | 219.1 | 4.19× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 900.8 | 214.4 | 4.20× faster |
| ix  | 1,024 elements | 2,318.2 | 551.1 | 4.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 28,200.0 | 6,700.0 | 4.21× faster |
| full | 3 elements | 882.0 | 209.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,000.0 | 1,900.0 | 4.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,690.0 | 1,350.0 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.0 | 1,850.0 | 4.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,800.0 | 900.0 | 4.22× faster |
| in-place left shift | 1,024 elements | 1,900.0 | 450.0 | 4.22× faster |
| meshgrid | two 32-element vectors | 14,680.0 | 3,474.0 | 4.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 1,800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| expand dims | 1,024 elements | 1,492.0 | 350.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| ix  | 3 elements | 2,287.1 | 535.5 | 4.27× faster |
| integer true divide | 3 elements, int64 | 1,052.2 | 246.3 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 900.9 | 210.7 | 4.28× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 80,505.0 | 18,750.0 | 4.29× faster |
| ones | 1,024 elements | 1,359.3 | 315.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| expand dims | 3 elements | 1,508.0 | 348.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 700.0 | 4.36× faster |
| split | 1,024 elements | 21,019.0 | 4,809.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,460.0 | 560.0 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,755.0 | 2,435.0 | 4.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,400.0 | 1,900.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 4,000.0 | 900.0 | 4.44× faster |
| broadcast to | 3 elements | 2,414.5 | 539.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 1,400.0 | 4.54× faster |
| 3D vector dot product | pre-existing rows | 773.5 | 170.3 | 4.54× faster |
| broadcast to | 1,024 elements | 2,466.5 | 542.5 | 4.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,880.0 | 1,730.0 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 4,100.0 | 900.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,000.0 | 5,700.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| outer | 1,024 elements | 17,164.5 | 3,759.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,000.0 | 1,750.0 | 4.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,970.0 | 1,960.0 | 4.58× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,490.0 | 2,510.0 | 4.58× faster |
| interp.unordered | 3 elements | 1,105.0 | 240.5 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,200.0 | 5,700.0 | 4.60× faster |
| degrees | 1,024 elements | 2,248.5 | 487.2 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| Output reuse: conjugate | 512 × 3, float64 | 1,985.0 | 430.0 | 4.62× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,110.0 | 7,160.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| fabs | 1,024 elements | 2,782.5 | 601.5 | 4.63× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,640.0 | 2,300.0 | 4.63× faster |
| diff | 3 elements | 3,231.5 | 698.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,600.0 | 5,500.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,100.0 | 5,600.0 | 4.66× faster |
| zeros like: dtype=bool | 8 elements | 1,500.0 | 320.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| array | 1,024 elements | 38,370.4 | 8,156.5 | 4.70× faster |
| Output reuse: var | 512 × 3, float64 | 31,170.0 | 6,625.0 | 4.70× faster |
| Arguments: diff order axis | 8 × 3, float64 | 7,085.0 | 1,505.0 | 4.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,650.0 | 775.0 | 4.71× faster |
| interp | 3 elements | 1,079.0 | 229.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 31,295.0 | 6,565.0 | 4.77× faster |
| repeat | 1,024 elements | 8,444.5 | 1,767.0 | 4.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 910.0 | 190.0 | 4.79× faster |
| rad2deg | 1,024 elements | 2,238.3 | 467.3 | 4.79× faster |
| zeros like: dtype=int | 512 elements | 1,680.0 | 350.0 | 4.80× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 250.0 | 4.80× faster |
| searchsorted | 1,024 elements | 17,242.5 | 3,587.0 | 4.81× faster |
| searchsorted | 3 elements | 1,093.0 | 227.0 | 4.81× faster |
| broadcast shapes | 3 elements | 1,410.5 | 292.5 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,150.0 | 860.0 | 4.83× faster |
| broadcast shapes | 1,024 elements | 1,417.0 | 293.5 | 4.83× faster |
| Arguments: std correction | 512 × 3, float64 | 32,450.0 | 6,710.0 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 6,300.0 | 1,300.0 | 4.85× faster |
| integer divide | 3 elements, int64 | 1,362.0 | 280.1 | 4.86× faster |
| zeros like: dtype=int | 8 elements | 1,510.0 | 310.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| radians | 1,024 elements | 2,235.8 | 457.5 | 4.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,910.0 | 800.0 | 4.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 10,300.0 | 2,100.0 | 4.90× faster |
| Arguments: unique equal nan | 512 elements | 15,420.0 | 3,140.0 | 4.91× faster |
| vecdot | 3 elements | 916.5 | 186.5 | 4.91× faster |
| zeros like: dtype=float | 512 elements | 1,775.0 | 360.0 | 4.93× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,785.0 | 6,440.0 | 4.94× faster |
| zeros like: dtype=bool | 512 elements | 1,580.0 | 320.0 | 4.94× faster |
| matmul | 3 elements | 1,004.5 | 203.0 | 4.95× faster |
| all | 1,024 elements | 3,824.0 | 772.3 | 4.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 11,390.0 | 2,300.0 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 13,900.0 | 2,800.0 | 4.96× faster |
| zeros like: dtype=float | 8 elements | 1,540.0 | 310.0 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| in-place floor divide | 3 elements | 2,500.0 | 500.0 | 5.00× faster |
| integer operator.true divide | 3 elements, int64 | 1,120.2 | 222.6 | 5.03× faster |
| deg2rad | 1,024 elements | 2,233.4 | 440.9 | 5.07× faster |
| Array method: mean | 1,024 elements | 2,706.0 | 534.0 | 5.07× faster |
| argmin | 3 elements | 1,125.0 | 222.0 | 5.07× faster |
| where | 3 elements | 1,063.4 | 209.2 | 5.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,020.0 | 790.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,600.0 | 900.0 | 5.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 31,595.0 | 6,160.0 | 5.13× faster |
| Output reuse: divide | 8 × 3, float64 | 1,490.0 | 290.0 | 5.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,660.0 | 1,295.0 | 5.14× faster |
| ones like | 1,024 elements | 1,801.0 | 349.5 | 5.15× faster |
| trace | 1 × 3 | 1,777.0 | 344.5 | 5.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,930.0 | 955.0 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 1,450.0 | 280.0 | 5.18× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,580.0 | 1,655.0 | 5.18× faster |
| meshgrid | two 3-element vectors | 13,283.0 | 2,530.0 | 5.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,595.0 | 12,270.0 | 5.26× faster |
| Array protocol: repr | 1,024 int64 elements | 36,673.2 | 6,966.0 | 5.26× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,130.0 | 12,350.0 | 5.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 1,800.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 1,490.0 | 280.0 | 5.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,785.0 | 12,170.0 | 5.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,340.0 | 250.0 | 5.36× faster |
| Output reuse: any | 512 × 3, float64 | 10,295.0 | 1,920.0 | 5.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,270.0 | 1,355.0 | 5.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,875.0 | 715.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| ravel multi index | 1,024 elements | 6,730.0 | 1,235.0 | 5.45× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,915.0 | 4,015.0 | 5.46× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,775.0 | 870.0 | 5.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,300.0 | 600.0 | 5.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,805.0 | 870.0 | 5.52× faster |
| 2D vector cross product | pre-existing rows | 510.8 | 91.7 | 5.57× faster |
| integer operator.matmul | 3 elements, int64 | 1,000.8 | 179.5 | 5.58× faster |
| zeros like | 1,024 elements | 1,602.6 | 284.8 | 5.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,105.0 | 3,750.0 | 5.63× faster |
| unique: axis=0, return counts | 512 × 2 | 252,800.0 | 44,755.0 | 5.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| argmax | 3 elements | 1,156.5 | 204.0 | 5.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,650.0 | 12,600.0 | 5.69× faster |
| Output reuse: greater equal | 8 × 3, float64 | 1,480.0 | 260.0 | 5.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 1,200.0 | 5.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 27,450.0 | 4,800.0 | 5.72× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 344,605.0 | 60,055.0 | 5.74× faster |
| argwhere | 1,024 elements | 8,195.0 | 1,427.1 | 5.74× faster |
| argsort | 3 elements, non-monotonic | 1,363.5 | 236.0 | 5.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 3,675.0 | 635.0 | 5.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,750.0 | 640.0 | 5.86× faster |
| tile | 1,024 elements | 3,463.5 | 586.0 | 5.91× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 73,570.0 | 12,440.0 | 5.91× faster |
| sum | 1,024 elements | 1,901.7 | 321.4 | 5.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,270.0 | 890.0 | 5.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,100.0 | 690.0 | 5.94× faster |
| around | 3 elements | 1,198.0 | 201.5 | 5.95× faster |
| Output reuse: greater | 8 × 3, float64 | 1,550.0 | 260.0 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,800.0 | 800.0 | 6.00× faster |
| in-place power | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| unique: axis=0, return index | 512 × 2 | 265,695.0 | 44,090.0 | 6.03× faster |
| Array method: sum | 3 elements | 715.3 | 118.3 | 6.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,230.0 | 9,930.0 | 6.07× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,960.0 | 1,310.0 | 6.08× faster |
| indices | 2 × 2 | 2,851.0 | 466.0 | 6.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,175.0 | 9,830.0 | 6.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 2,945.0 | 480.0 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: all | 512 × 3, float64 | 10,730.0 | 1,730.0 | 6.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,415.0 | 9,820.0 | 6.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 289,880.0 | 46,100.0 | 6.29× faster |
| std | 1,024 elements | 13,566.5 | 2,157.0 | 6.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,925.0 | 9,840.0 | 6.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 3,150.0 | 500.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 30,950.0 | 4,900.0 | 6.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,670.0 | 10,050.0 | 6.34× faster |
| nansum | 1,024 elements, finite/NaN | 10,117.0 | 1,592.5 | 6.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 3,125.0 | 490.0 | 6.38× faster |
| Arguments: interp period | 8 elements | 12,245.0 | 1,920.0 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 5,750.0 | 900.0 | 6.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,350.0 | 9,910.0 | 6.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| diagflat | 32 elements | 7,058.0 | 1,099.5 | 6.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,675.0 | 570.0 | 6.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,260.0 | 350.0 | 6.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,425.0 | 9,950.0 | 6.47× faster |
| Output reuse: amin | 8 × 3, float64 | 2,785.0 | 430.0 | 6.48× faster |
| Output reuse: amax | 8 × 3, float64 | 2,790.0 | 430.0 | 6.49× faster |
| operator.matmul | 3 elements | 1,016.0 | 156.5 | 6.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,200.0 | 800.0 | 6.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 2,650.0 | 6.53× faster |
| Output reuse: radians | 512 × 3, float64 | 4,705.0 | 720.0 | 6.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 4,220.0 | 645.0 | 6.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,360.0 | 9,830.0 | 6.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,300.0 | 800.0 | 6.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,600.0 | 1,900.0 | 6.63× faster |
| hstack | 3 elements | 1,788.1 | 266.7 | 6.70× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,970.0 | 890.0 | 6.71× faster |
| ones | 3 elements | 991.4 | 147.4 | 6.73× faster |
| Array method: all | 3 elements | 1,465.3 | 217.3 | 6.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 2,200.0 | 6.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,175.0 | 2,840.0 | 6.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 6,935.0 | 1,020.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| outer | 3 elements | 2,248.0 | 330.5 | 6.80× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,530.0 | 370.0 | 6.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,285.0 | 330.0 | 6.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| Array method: mean | 3 elements | 2,524.5 | 359.0 | 7.03× faster |
| inner | 3 elements | 1,031.0 | 146.0 | 7.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,100.0 | 720.0 | 7.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 900.0 | 7.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 450.0 | 7.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,150.0 | 860.0 | 7.15× faster |
| Output reuse: prod | 8 × 3, float64 | 2,360.0 | 330.0 | 7.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 1,800.0 | 7.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 18,000.0 | 2,500.0 | 7.20× faster |
| unique: return index | 8 elements | 6,045.0 | 835.0 | 7.24× faster |
| random.uniform | 3 elements | 2,050.0 | 282.0 | 7.27× faster |
| Array method: any | 1,024 elements | 2,725.5 | 374.5 | 7.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,980.0 | 270.0 | 7.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,230.0 | 575.0 | 7.36× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 2,950.0 | 400.0 | 7.38× faster |
| prod | 3 elements | 1,490.0 | 201.5 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,200.0 | 700.0 | 7.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,080.0 | 280.0 | 7.43× faster |
| mean | 1,024 elements | 3,174.0 | 424.0 | 7.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| round | 3 elements | 1,204.3 | 158.9 | 7.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,760.0 | 230.0 | 7.65× faster |
| isneginf | 3 elements | 1,501.5 | 194.5 | 7.72× faster |
| cumsum | 3 elements | 1,638.0 | 211.5 | 7.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 5,350.0 | 690.0 | 7.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 5,490.0 | 700.0 | 7.84× faster |
| linspace: dtype=int64 | 8 samples | 8,330.0 | 1,060.0 | 7.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 7,205.0 | 910.0 | 7.92× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,895.0 | 860.0 | 8.02× faster |
| ones like | 3 elements | 1,667.0 | 205.5 | 8.11× faster |
| interp.periodic | 3 elements | 11,337.5 | 1,392.0 | 8.14× faster |
| Output reuse: all | 8 × 3, float64 | 2,710.0 | 330.0 | 8.21× faster |
| zeros like | 3 elements | 1,204.7 | 146.2 | 8.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,320.0 | 280.0 | 8.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,995.0 | 240.0 | 8.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 750.0 | 8.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,250.0 | 500.0 | 8.50× faster |
| clip | 3 elements | 2,333.3 | 271.6 | 8.59× faster |
| linspace: dtype=float64 | 8 samples | 6,860.0 | 795.0 | 8.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,785.0 | 7,025.0 | 8.65× faster |
| dot | 3 elements | 781.0 | 88.4 | 8.83× faster |
| mean function: out | 8 × 4 × 3, float64 | 7,025.0 | 790.0 | 8.89× faster |
| 2D vector dot product | pre-existing rows | 779.7 | 87.2 | 8.94× faster |
| ptp | 3 elements | 2,571.5 | 285.5 | 9.01× faster |
| Output reuse: any | 8 × 3, float64 | 2,810.0 | 310.0 | 9.06× faster |
| linspace: dtype=bool | 8 samples | 7,465.0 | 820.0 | 9.10× faster |
| diagflat | 3 elements | 5,224.5 | 573.5 | 9.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,955.0 | 6,510.0 | 9.21× faster |
| coplanar | 1,024 points | 1,443,211.5 | 155,310.5 | 9.29× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,685.0 | 6,400.0 | 9.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 127,205.0 | 13,565.0 | 9.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,140.0 | 2,550.0 | 9.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,280.0 | 240.0 | 9.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 7,920.0 | 830.0 | 9.54× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,385.0 | 6,430.0 | 9.55× faster |
| linspace: endpoint=False | 8 samples | 5,265.0 | 550.0 | 9.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,750.0 | 900.0 | 9.72× faster |
| linspace: retstep=True | 8 samples | 5,750.0 | 590.0 | 9.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 24,650.0 | 2,520.0 | 9.78× faster |
| cumprod | 3 elements | 1,614.5 | 164.2 | 9.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 5,420.0 | 550.0 | 9.85× faster |
| in-place bitwise and | 3 elements | 2,000.0 | 200.0 | 10.00× faster |
| amin | 3 elements | 1,490.0 | 148.3 | 10.05× faster |
| any | 3 elements | 2,587.5 | 256.0 | 10.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,065.0 | 2,280.0 | 10.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,530.0 | 250.0 | 10.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 6,435.0 | 630.0 | 10.21× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 11,545.0 | 1,130.0 | 10.22× faster |
| isposinf | 3 elements | 1,961.5 | 191.0 | 10.27× faster |
| amax | 3 elements | 1,526.5 | 148.0 | 10.31× faster |
| tile | 3 elements | 2,755.5 | 265.5 | 10.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,650.0 | 1,550.0 | 10.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,600.0 | 1,900.0 | 10.84× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,100.0 | 470.0 | 10.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,300.0 | 1,500.0 | 10.87× faster |
| Arguments: clip aliases | 8 × 3, float64 | 5,455.0 | 500.0 | 10.91× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,430.0 | 1,135.0 | 10.95× faster |
| squared length | 3 elements | 854.1 | 77.8 | 10.98× faster |
| sum | 3 elements | 1,535.6 | 139.5 | 11.01× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,760.0 | 250.0 | 11.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 21,100.0 | 1,900.0 | 11.11× faster |
| 3D vector squared length | pre-existing rows | 862.1 | 77.6 | 11.11× faster |
| 2D vector squared length | pre-existing rows | 860.5 | 76.5 | 11.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,100.0 | 1,400.0 | 11.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,100.0 | 1,400.0 | 11.50× faster |
| mean | 3 elements | 2,766.5 | 240.0 | 11.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,450.0 | 470.0 | 11.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,450.0 | 1,500.0 | 11.63× faster |
| unravel index | 1,024 elements | 17,069.5 | 1,463.0 | 11.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,220.0 | 360.0 | 11.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,600.0 | 1,500.0 | 11.73× faster |
| nansum | 3 elements, finite/NaN | 4,318.0 | 364.5 | 11.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,040.0 | 1,100.0 | 11.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,050.0 | 900.0 | 12.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,600.0 | 1,400.0 | 12.57× faster |
| roll | 1,024 elements | 8,103.0 | 643.0 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,750.0 | 1,400.0 | 12.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D vector length (norm) | pre-existing rows | 1,450.3 | 110.3 | 13.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 21,050.0 | 1,600.0 | 13.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,785.0 | 1,295.0 | 13.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 20,750.0 | 1,500.0 | 13.83× faster |
| unique: return counts | 8 elements | 11,110.0 | 800.0 | 13.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 28,600.0 | 2,050.0 | 13.95× faster |
| any | 1,024 elements | 3,584.5 | 256.0 | 14.00× faster |
| Output reuse: var | 8 × 3, float64 | 12,200.0 | 870.0 | 14.02× faster |
| Output reuse: sum | 8 × 3, float64 | 4,810.0 | 340.0 | 14.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,750.0 | 1,100.0 | 14.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,000.0 | 1,100.0 | 14.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,575.0 | 380.0 | 14.67× faster |
| 3D vector length (norm) | pre-existing rows | 1,457.4 | 99.0 | 14.72× faster |
| 3D vector distance | pre-existing rows | 2,223.0 | 149.2 | 14.90× faster |
| argwhere | 3 elements | 2,569.3 | 172.4 | 14.90× faster |
| Output reuse: std | 8 × 3, float64 | 12,730.0 | 850.0 | 14.98× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,450.0 | 230.0 | 15.00× faster |
| distance | 3 elements | 2,234.6 | 148.7 | 15.03× faster |
| Output reuse: mean | 8 × 3, float64 | 5,290.0 | 350.0 | 15.11× faster |
| 2D vector distance | pre-existing rows | 2,226.5 | 146.7 | 15.18× faster |
| Arguments: unique equal nan | 8 elements | 11,080.0 | 730.0 | 15.18× faster |
| linalg.norm | 3 elements | 1,501.0 | 98.6 | 15.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,300.0 | 1,000.0 | 15.30× faster |
| 3D vector squared distance | pre-existing rows | 1,451.1 | 94.3 | 15.39× faster |
| all | 3 elements | 2,349.7 | 152.5 | 15.41× faster |
| squared distance | 3 elements | 1,473.2 | 94.2 | 15.64× faster |
| random.randint | 3 elements | 5,436.5 | 345.0 | 15.76× faster |
| 2D vector squared distance | pre-existing rows | 1,454.3 | 92.0 | 15.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,750.0 | 1,050.0 | 15.95× faster |
| determinant | 3 × 3 | 3,386.9 | 210.3 | 16.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,800.0 | 1,000.0 | 16.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,200.0 | 250.0 | 16.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,900.0 | 1,000.0 | 16.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,950.0 | 1,000.0 | 16.95× faster |
| normalize | 3 elements | 2,480.5 | 145.7 | 17.02× faster |
| 3D vector normalization | pre-existing rows | 2,499.6 | 145.9 | 17.13× faster |
| nanmax | 3 elements, finite/NaN | 3,061.0 | 177.5 | 17.25× faster |
| 2D vector normalization | pre-existing rows | 2,504.6 | 144.2 | 17.37× faster |
| roll | 3 elements | 7,593.0 | 431.0 | 17.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| Arguments: unique options | 8 elements | 21,345.0 | 1,200.0 | 17.79× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,215.0 | 1,185.0 | 17.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 4,890.0 | 270.0 | 18.11× faster |
| nanmin | 3 elements, finite/NaN | 3,237.5 | 175.0 | 18.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,450.0 | 700.0 | 19.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,400.0 | 800.0 | 19.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,700.0 | 800.0 | 19.62× faster |
| linspace | 3 elements | 5,578.6 | 278.4 | 20.04× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,815.0 | 340.0 | 20.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,240.0 | 590.0 | 20.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,750.0 | 700.0 | 21.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,900.0 | 800.0 | 21.12× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,000.0 | 800.0 | 21.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,350.0 | 700.0 | 21.93× faster |
| Arguments: std correction | 8 × 3, float64 | 12,815.0 | 580.0 | 22.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,795.0 | 570.0 | 22.45× faster |
| Array protocol: contains | 3 int64 elements | 1,813.9 | 73.9 | 24.55× faster |
| unique | 3 elements | 8,900.0 | 316.3 | 28.14× faster |
| linalg.det | 3 × 3 | 6,134.0 | 210.3 | 29.17× faster |
| isclose | 3 elements | 16,842.5 | 530.5 | 31.75× faster |
| std | 3 elements | 11,544.0 | 342.0 | 33.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 49,295.0 | 1,460.0 | 33.76× faster |
| unique: axis=0, return index | 8 × 2 | 37,915.0 | 1,115.0 | 34.00× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 58,525.0 | 1,500.0 | 39.02× faster |
| unique: axis=0, return counts | 8 × 2 | 44,610.0 | 1,135.0 | 39.30× faster |
| Arguments: var correction | 8 × 3, float64 | 24,180.0 | 600.0 | 40.30× faster |
| coplanar | 4 points | 23,980.0 | 454.0 | 52.82× faster |
| allclose | 3 elements | 22,461.0 | 294.0 | 76.40× faster |
| cross | 3 elements | 18,589.5 | 157.1 | 118.33× faster |
| 3D vector cross product | pre-existing rows | 19,342.0 | 157.1 | 123.12× faster |
| Array protocol: repr | 3 int64 elements | 24,425.5 | 111.5 | 219.06× faster |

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
