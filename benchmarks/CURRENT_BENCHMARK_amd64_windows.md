# nvarray full benchmark (amd64, windows)

**2026-12-16 00:27 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1972/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.64× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D std reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,000.0 | 36,050.0 | 1.50× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 710.0 | 800.0 | 1.13× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 3,900.0 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,905.0 | 19,500.0 | 1.09× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,600.0 | 8,200.0 | 1.08× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,335.0 | 23,765.0 | 1.06× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,210.5 | 7,613.0 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,800.0 | 1.06× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,670.0 | 4,910.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 95.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 95.0 | 1.03× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,410.0 | 6,565.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 9,300.0 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,540.0 | 77,170.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 9,600.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 93.5 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,060.0 | 28,500.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,900.0 | 10,000.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.3 | 53.6 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 14,172.5 | 14,217.0 | 1.00× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,240.0 | 9,265.0 | 1.00× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,710.0 | 9,735.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,300.0 | same speed |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,800.0 | 8,800.0 | same speed |
| Output reuse: log2 | 512 × 3, float64 | 13,010.0 | 12,990.0 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 244.0 | 242.7 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,300.0 | 18,200.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.2 | 52.9 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,700.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,315.0 | 72,485.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 12,305.0 | 1.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,600.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 3,500.0 | 1.03× faster |
| arcsin | 1,024 elements | 6,715.0 | 6,510.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,750.0 | 17,200.0 | 1.03× faster |
| Output reuse: equal | 512 × 3, float64 | 930.0 | 900.0 | 1.03× faster |
| log1p | 1,024 elements | 7,537.5 | 7,277.0 | 1.04× faster |
| exp | 1,024 elements | 5,635.5 | 5,430.5 | 1.04× faster |
| arctan | 1,024 elements | 5,942.5 | 5,720.0 | 1.04× faster |
| log2 | 1,024 elements | 8,964.0 | 8,626.5 | 1.04× faster |
| power | 1,024 elements | 17,962.5 | 17,251.5 | 1.04× faster |
| pow | 1,024 elements | 17,974.0 | 17,240.5 | 1.04× faster |
| Array method: tobytes | 3 elements | 101.2 | 97.0 | 1.04× faster |
| bincount | 1,024 elements | 1,505.5 | 1,441.5 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,400.0 | 26,150.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,880.0 | 18,890.0 | 1.05× faster |
| sin out | 512 elements | 3,010.0 | 2,860.0 | 1.05× faster |
| arctan2 | 1,024 elements | 13,584.0 | 12,897.0 | 1.05× faster |
| sinh | 1,024 elements | 9,068.0 | 8,609.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,700.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,615.0 | 8,160.0 | 1.06× faster |
| log10 | 1,024 elements | 5,824.0 | 5,511.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,700.0 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 910.0 | 860.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,650.0 | 9,100.0 | 1.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.0 | 865.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,525.0 | 8,955.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,379.5 | 5,997.5 | 1.06× faster |
| arcsinh | 1,024 elements | 21,231.0 | 19,936.0 | 1.06× faster |
| integer divmod | 1,024 elements, int64 | 9,054.2 | 8,460.8 | 1.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,120.0 | 7,585.0 | 1.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 3,700.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,600.0 | 1.08× faster |
| arccos | 1,024 elements | 6,590.6 | 6,079.5 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,162.3 | 8,425.6 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,750.0 | 11,700.0 | 1.09× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,200.0 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,400.0 | 9,500.0 | 1.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,035.0 | 10,075.0 | 1.10× faster |
| interp | 1,024 elements | 7,808.0 | 7,126.5 | 1.10× faster |
| integer equal | 1,024 elements, int64 | 704.6 | 641.3 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,000.0 | 1.10× faster |
| hypot | 1,024 elements | 5,331.8 | 4,837.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 335.0 | 303.4 | 1.10× faster |
| vecdot | 1,024 elements | 923.5 | 832.5 | 1.11× faster |
| tan | 1,024 elements | 6,195.5 | 5,569.8 | 1.11× faster |
| Array method: tolist | 3 elements | 135.5 | 121.7 | 1.11× faster |
| Output reuse: sin | 512 × 3, float64 | 5,110.0 | 4,585.0 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,920.0 | 72,480.0 | 1.12× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 850.0 | 1.12× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,140.0 | 2,780.0 | 1.13× faster |
| log | 1,024 elements | 5,871.5 | 5,194.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,547.0 | 80,000.0 | 1.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,750.0 | 8,600.0 | 1.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,700.0 | 1.14× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 710.0 | 1.14× faster |
| Output reuse: log | 512 × 3, float64 | 8,580.0 | 7,520.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| integer not equal | 1,024 elements, int64 | 790.5 | 690.0 | 1.15× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,940.0 | 72,225.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 580.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,432.0 | 15,089.5 | 1.16× faster |
| cos | 1,024 elements | 4,370.6 | 3,777.3 | 1.16× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,565.0 | 6,500.0 | 1.16× faster |
| sin | 1,024 elements | 4,202.7 | 3,604.1 | 1.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 910.0 | 780.0 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,234.0 | 66,740.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,698.5 | 2,293.9 | 1.18× faster |
| Output reuse: sign | 512 × 3, float64 | 1,520.0 | 1,290.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,265.0 | 58,761.5 | 1.18× faster |
| integer less | 1,024 elements, int64 | 773.7 | 655.1 | 1.18× faster |
| integer less equal | 1,024 elements, int64 | 780.4 | 659.2 | 1.18× faster |
| integer greater equal | 1,024 elements, int64 | 780.6 | 657.8 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 783.4 | 658.7 | 1.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,085.0 | 20,210.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,500.0 | 1.20× faster |
| isfinite | 1,024 elements | 914.0 | 761.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,658.0 | 46,330.5 | 1.20× faster |
| Array method: transpose | 3 elements | 240.0 | 199.5 | 1.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,300.0 | 17,700.0 | 1.20× faster |
| random.uniform | 1,024 elements | 9,277.5 | 7,668.5 | 1.21× faster |
| logical and | 1,024 elements | 1,555.5 | 1,280.8 | 1.21× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,015.0 | 4,930.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 207.0 | 169.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,750.0 | 11,205.0 | 1.23× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,850.0 | 2,320.0 | 1.23× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,395.0 | 5,205.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,780.0 | 11,210.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 935.0 | 760.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,800.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,050.0 | 18,600.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,400.0 | 18,850.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 246.0 | 198.0 | 1.24× faster |
| floor divide | 1,024 elements | 15,052.5 | 12,114.0 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 530.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,300.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 18,050.0 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 4,000.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,620.0 | 1,290.0 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,900.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,150.0 | 3,300.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,750.0 | 18,050.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,150.0 | 17,550.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 18,100.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,250.0 | 7,300.0 | 1.27× faster |
| copysign | 1,024 elements | 2,868.0 | 2,258.0 | 1.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 813.1 | 639.2 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,400.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.0 | 4,200.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 7,200.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: trunc | 512 × 3, float64 | 845.0 | 650.0 | 1.30× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,290.0 | 1,760.0 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,115.0 | 855.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 450.0 | 1.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,600.0 | 1.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,470.0 | 1,120.0 | 1.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,650.0 | 4,300.0 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,650.0 | 2,010.0 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 845.5 | 640.2 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,400.0 | 1.32× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 415.0 | 1.33× faster |
| fmax | 1,024 elements | 862.0 | 649.5 | 1.33× faster |
| fmin | 1,024 elements | 865.0 | 651.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 6,700.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 3,800.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,200.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: rint | 512 × 3, float64 | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 169.0 | 126.5 | 1.34× faster |
| integer operator.less | 1,024 elements, int64 | 857.7 | 640.3 | 1.34× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 410.0 | 1.34× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,600.0 | 1.35× faster |
| integer floor divide | 1,024 elements, int64 | 8,049.2 | 5,975.1 | 1.35× faster |
| operator.floordiv | 1,024 elements | 8,127.8 | 6,018.2 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,321.9 | 2,456.7 | 1.35× faster |
| integer operator.greater equal | 1,024 elements, int64 | 866.7 | 640.9 | 1.35× faster |
| maximum | 1,024 elements | 813.1 | 599.6 | 1.36× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 390.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,450.0 | 6,950.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 7,200.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,950.0 | 7,300.0 | 1.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 915.9 | 670.6 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 10,900.0 | 1.37× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| fmin.different | 1,024 elements | 838.0 | 610.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,200.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 882.1 | 641.1 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,150.0 | 11,000.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 7,400.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,900.0 | 17,200.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 4,800.0 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,300.0 | 3,080.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| minimum | 1,024 elements | 837.9 | 597.7 | 1.40× faster |
| float64 | scalar 3 | 131.5 | 93.5 | 1.41× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,750.0 | 1,955.0 | 1.41× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,925.0 | 18,390.0 | 1.41× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,580.0 | 1,120.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 7,150.0 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 4,600.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,600.0 | 1.41× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,560.0 | 1,100.0 | 1.42× faster |
| true divide | 1,024 elements | 999.8 | 704.6 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 12,800.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 215.1 | 150.6 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 11,300.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,415.0 | 990.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 370.0 | 1.43× faster |
| float64 | scalar 1,024 | 132.5 | 92.5 | 1.43× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 10,400.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,725.0 | 4,680.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| logical not | 1,024 elements | 1,170.8 | 812.8 | 1.44× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 11,600.0 | 1.45× faster |
| divide | 1,024 elements | 1,021.4 | 703.1 | 1.45× faster |
| iterable | 3 elements | 133.0 | 91.5 | 1.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 4,400.0 | 1.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 10,900.0 | 1.46× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,400.0 | 12,600.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,600.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,580.0 | 1,080.0 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,000.0 | 1.47× faster |
| iterable | 1,024 elements | 133.5 | 91.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,550.0 | 3,100.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,200.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,600.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,800.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 12,500.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 13,700.0 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 14,000.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.0 | 14,100.0 | 1.49× faster |
| fromiter | 1,024 elements | 17,826.5 | 11,997.5 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 3,700.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 12,550.0 | 1.49× faster |
| subtract | 3 elements | 423.1 | 283.6 | 1.49× faster |
| right shift | 1,024 elements | 1,914.4 | 1,281.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,230.0 | 4,160.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,290.0 | 860.0 | 1.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,015.0 | 19,320.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,050.0 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 8,960.0 | 5,925.0 | 1.51× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 10,300.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 13,500.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| sqrt | 1,024 elements | 1,143.2 | 753.0 | 1.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,140.0 | 750.0 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 700.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,350.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 4,300.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,000.0 | 3,900.0 | 1.54× faster |
| ceil | 1,024 elements | 731.1 | 474.2 | 1.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 10,700.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,400.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,850.0 | 4,420.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 3,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,900.0 | 1.55× faster |
| trunc | 1,024 elements | 809.5 | 521.5 | 1.55× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,100.0 | 1.56× faster |
| squeeze | 1 × 16 × 64 | 389.5 | 249.0 | 1.56× faster |
| multiply | 1,024 elements | 786.9 | 503.0 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,850.0 | 11,400.0 | 1.57× faster |
| power | 3 elements | 492.0 | 313.5 | 1.57× faster |
| pow | 3 elements | 492.6 | 313.5 | 1.57× faster |
| round.decimals | 1,024 elements | 3,926.5 | 2,496.5 | 1.57× faster |
| nvarray | 3 elements | 200.8 | 127.6 | 1.57× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,260.0 | 800.0 | 1.58× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| isinf | 1,024 elements | 933.5 | 590.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| random.randint | 1,024 elements | 12,066.5 | 7,620.0 | 1.58× faster |
| subtract | 1,024 elements | 832.3 | 525.4 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| integer maximum | 1,024 elements, int64 | 812.0 | 511.6 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,400.0 | 1.59× faster |
| add | 3 elements | 429.4 | 269.9 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,350.0 | 11,500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 4,000.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 4,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,100.0 | 13,800.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,850.0 | 2,400.0 | 1.60× faster |
| 3D vector addition | pre-existing rows | 423.3 | 263.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,200.0 | 13,800.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 1,000.0 | 1.61× faster |
| random.seed | seed value | 1,492.0 | 926.0 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 832.6 | 515.7 | 1.61× faster |
| multiply | 3 elements | 437.3 | 270.2 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 920.0 | 1.62× faster |
| Array method: ravel | 3 elements | 148.6 | 91.7 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 186.0 | 1.62× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,330.0 | 820.0 | 1.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 11,400.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 300.5 | 185.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 149.7 | 92.0 | 1.63× faster |
| Array method: reshape | 3 elements | 217.4 | 133.5 | 1.63× faster |
| bitwise not | 1,024 elements | 1,025.0 | 628.9 | 1.63× faster |
| bitwise invert | 1,024 elements | 1,024.0 | 627.8 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,850.0 | 14,600.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 11,550.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 440.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 16,300.0 | 1.64× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| around.decimals | 1,024 elements | 3,968.5 | 2,419.5 | 1.64× faster |
| arange | 1,024 elements | 797.6 | 485.9 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,350.0 | 13,600.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| rint | 1,024 elements | 764.5 | 464.5 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,950.0 | 16,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 16,300.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,500.0 | 15,400.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,350.0 | 14,100.0 | 1.66× faster |
| operator.right shift | 1,024 elements | 2,023.3 | 1,221.4 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,700.0 | 13,700.0 | 1.66× faster |
| logical xor | 1,024 elements | 2,125.5 | 1,282.4 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 295.0 | 1.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,995.0 | 2,400.0 | 1.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,595.0 | 2,760.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| remainder | 3 elements | 464.6 | 278.7 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 490.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 12,400.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,350.0 | 15,700.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,025.0 | 610.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 255.5 | 152.0 | 1.68× faster |
| mod | 3 elements | 468.0 | 278.2 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 15,800.0 | 1.68× faster |
| flip | 3 elements | 492.5 | 292.5 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,128.0 | 2,446.6 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,200.0 | 1.69× faster |
| floor | 1,024 elements | 759.0 | 449.2 | 1.69× faster |
| flip | 1,024 elements | 495.5 | 293.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 11,700.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,600.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 15,700.0 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 251.5 | 148.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 25,850.0 | 15,200.0 | 1.70× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,720.0 | 1,010.0 | 1.70× faster |
| invert | 1,024 elements | 1,022.1 | 599.2 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,650.0 | 11,500.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 11,400.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 14,300.0 | 1.72× faster |
| bitwise or | 1,024 elements | 1,150.5 | 668.3 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 1,056.2 | 613.0 | 1.72× faster |
| linalg.norm | 1,024 elements | 1,477.9 | 854.9 | 1.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,900.0 | 14,400.0 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 452.3 | 261.5 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,950.0 | 12,100.0 | 1.73× faster |
| var | 1,024 elements | 11,251.0 | 6,496.5 | 1.73× faster |
| Array method: prod | 1,024 elements | 1,891.5 | 1,091.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,890.0 | 2,820.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,905.0 | 1,660.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 530.0 | 1.75× faster |
| logical or | 1,024 elements | 1,570.2 | 892.8 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| concatenate | 3 elements | 778.0 | 442.0 | 1.76× faster |
| frombuffer | 3 elements | 272.0 | 154.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 4,600.0 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,924.3 | 3,920.1 | 1.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 459.8 | 260.3 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,056.6 | 593.8 | 1.78× faster |
| unique | 1,024 elements | 13,757.0 | 7,728.1 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,255.0 | 7,425.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,005.0 | 15,110.0 | 1.79× faster |
| where(condition): 1d | 8 elements | 420.0 | 235.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 3,611.0 | 2,019.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 430.0 | 1.79× faster |
| Output reuse: invert | 512 × 3, int64 | 1,200.0 | 670.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D vector addition | pre-existing rows | 467.5 | 260.7 | 1.79× faster |
| interp.periodic | 1,024 elements | 49,071.0 | 27,355.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,055.8 | 586.7 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| add | 1,024 elements | 787.9 | 437.7 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,553.0 | 1,414.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,750.0 | 5,400.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,950.0 | 4,400.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| squeeze | 1 × 3 | 391.5 | 216.0 | 1.81× faster |
| floor divide | 3 elements | 469.2 | 258.6 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| divide | 3 elements | 412.1 | 226.5 | 1.82× faster |
| fromiter | 3 elements | 633.5 | 348.0 | 1.82× faster |
| integer absolute | 1,024 elements, int64 | 1,063.3 | 583.2 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,616.8 | 1,430.7 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,740.0 | 15,165.0 | 1.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,192.1 | 651.6 | 1.83× faster |
| sign | 1,024 elements | 1,530.7 | 836.3 | 1.83× faster |
| fabs | 3 elements | 394.5 | 215.5 | 1.83× faster |
| empty | 3 elements | 193.7 | 105.7 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 300.0 | 1.83× faster |
| frombuffer | 1,024 elements | 269.5 | 147.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,035.0 | 7,090.0 | 1.84× faster |
| trunc | 3 elements | 438.5 | 238.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,050.0 | 14,700.0 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| negative | 1,024 elements | 710.8 | 385.7 | 1.84× faster |
| Arguments: take clip | 8 × 3, float64 | 1,180.0 | 640.0 | 1.84× faster |
| zeros | 3 elements | 194.2 | 105.2 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,145.0 | 620.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 1,000.0 | 1.85× faster |
| copysign | 3 elements | 447.0 | 241.5 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,470.0 | 14,765.0 | 1.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,940.0 | 1,580.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| absolute | 1,024 elements | 729.7 | 391.4 | 1.86× faster |
| empty like | 3 elements | 331.0 | 177.5 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,250.0 | 1.87× faster |
| less equal | 1,024 elements | 691.7 | 370.1 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,350.0 | 1.87× faster |
| true divide | 3 elements | 423.8 | 226.7 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,100.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| ndim | 3 elements | 220.0 | 117.5 | 1.87× faster |
| ndim | 1,024 elements | 220.0 | 117.5 | 1.87× faster |
| not equal | 1,024 elements | 697.6 | 372.3 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 477.9 | 255.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| isscalar | 3 elements | 632.0 | 337.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| zeros | 1,024 elements | 336.6 | 178.2 | 1.89× faster |
| Array method: max | 1,024 elements | 917.4 | 484.7 | 1.89× faster |
| abs | 1,024 elements | 735.1 | 388.3 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,800.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,415.0 | 745.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 4,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| normalize | 1,024 elements | 3,056.7 | 1,608.5 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,718.0 | 1,430.0 | 1.90× faster |
| fmax | 3 elements | 481.0 | 253.0 | 1.90× faster |
| arcsinh | 3 elements | 455.5 | 239.5 | 1.90× faster |
| size | 3 elements | 259.0 | 136.0 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 479.9 | 251.6 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,200.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 2,147.1 | 1,123.9 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 2,163.3 | 1,122.6 | 1.93× faster |
| Output reuse: stack | 512 × 3, float64 | 7,510.0 | 3,895.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,250.0 | 2,200.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,450.0 | 5,400.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,200.0 | 1.94× faster |
| size | 1,024 elements | 263.5 | 136.0 | 1.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,760.0 | 1,940.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,430.0 | 12,060.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,500.0 | 5,400.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| var | 3 elements | 9,266.5 | 4,764.5 | 1.94× faster |
| fmin | 3 elements | 483.5 | 248.5 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,460.0 | 750.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| bitwise and | 1,024 elements | 1,061.1 | 542.6 | 1.96× faster |
| isscalar | 1,024 elements | 630.0 | 322.0 | 1.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 765.0 | 390.0 | 1.96× faster |
| mod | 1,024 elements | 14,896.0 | 7,586.8 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| atleast 2d | 3 elements | 554.0 | 280.0 | 1.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,505.0 | 14,370.0 | 1.98× faster |
| remainder | 1,024 elements | 14,908.0 | 7,513.5 | 1.98× faster |
| arcsin | 3 elements | 431.5 | 216.5 | 1.99× faster |
| integer mod | 1,024 elements, int64 | 7,975.8 | 4,000.6 | 1.99× faster |
| atleast 2d | 1,024 elements | 553.5 | 277.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,003.1 | 4,483.5 | 2.01× faster |
| Array method: min | 1,024 elements | 912.8 | 453.4 | 2.01× faster |
| left shift | 1,024 elements | 1,610.8 | 797.8 | 2.02× faster |
| diagonal | 1 × 3 | 733.0 | 363.0 | 2.02× faster |
| diagonal | 32 × 32 | 753.0 | 372.0 | 2.02× faster |
| exp | 3 elements | 424.0 | 209.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| square | 3 elements | 430.0 | 211.5 | 2.03× faster |
| Output reuse: abs | 512 × 3, float64 | 815.0 | 400.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,650.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,650.0 | 2.04× faster |
| nvarray | 1,024 elements | 350.3 | 171.9 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,300.0 | 12,900.0 | 2.04× faster |
| array | 3 elements | 377.1 | 184.9 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,400.0 | 9,000.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,200.0 | 12,800.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| isnan | 1,024 elements | 859.5 | 419.5 | 2.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,510.0 | 1,225.0 | 2.05× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer remainder | 1,024 elements, int64 | 8,046.8 | 3,924.3 | 2.05× faster |
| bincount | 3 elements | 411.5 | 200.5 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 380.0 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 380.0 | 2.05× faster |
| less | 1,024 elements | 709.4 | 345.2 | 2.06× faster |
| equal | 1,024 elements | 711.6 | 345.9 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,410.0 | 1,170.0 | 2.06× faster |
| greater | 1,024 elements | 710.4 | 344.3 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,234.6 | 1,081.5 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| greater equal | 1,024 elements | 711.5 | 343.1 | 2.07× faster |
| Output reuse: take | 8 × 3, float64 | 1,790.0 | 860.0 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,400.0 | 2,590.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 5,868.4 | 2,813.2 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,810.0 | 2,780.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| Array method: copy | 3 elements | 276.8 | 132.3 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| logical or | 3 elements | 428.3 | 203.8 | 2.10× faster |
| bitwise xor | 1,024 elements | 1,141.2 | 542.9 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| Array method: flatten | 3 elements | 280.3 | 132.8 | 2.11× faster |
| empty | 1,024 elements | 239.8 | 113.6 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 9,000.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| arctan | 3 elements | 441.5 | 209.0 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,500.0 | 710.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 620.0 | 2.11× faster |
| rint | 3 elements | 425.5 | 201.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 2,550.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,250.0 | 8,600.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| logical xor | 3 elements | 434.1 | 203.3 | 2.14× faster |
| expm1 | 3 elements | 414.0 | 193.5 | 2.14× faster |
| concatenate | 1,024 elements | 1,307.5 | 610.5 | 2.14× faster |
| log2 | 3 elements | 429.5 | 200.5 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| operator.left shift | 1,024 elements | 1,682.3 | 783.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,710.0 | 2,190.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,600.0 | 2.15× faster |
| log1p | 3 elements | 412.0 | 191.5 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,470.0 | 680.0 | 2.16× faster |
| fmin.different | 3 elements | 441.0 | 204.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 240.0 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 470.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 3,500.0 | 2.17× faster |
| prod | 1,024 elements | 2,570.0 | 1,183.5 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 2,900.0 | 2.17× faster |
| Output reuse: fabs | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| log10 | 3 elements | 429.0 | 197.0 | 2.18× faster |
| matmul | 1,024 elements | 1,059.1 | 486.3 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 443.7 | 203.6 | 2.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,675.0 | 14,510.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,350.0 | 2,900.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| rad2deg | 3 elements | 389.5 | 177.7 | 2.19× faster |
| square | 1,024 elements | 753.5 | 343.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 432.6 | 196.4 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,000.0 | 11,800.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| sinh | 3 elements | 479.0 | 217.0 | 2.21× faster |
| integer multiply | 1,024 elements, int64 | 1,135.4 | 513.7 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,750.0 | 12,100.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.0 | 740.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,750.0 | 11,600.0 | 2.22× faster |
| degrees | 3 elements | 398.3 | 179.3 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| nanmax | 1,024 elements, finite/NaN | 3,194.0 | 1,437.0 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,445.0 | 650.0 | 2.22× faster |
| dot | 1,024 elements | 834.0 | 374.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,200.0 | 12,200.0 | 2.23× faster |
| radians | 3 elements | 388.8 | 174.3 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 46,050.0 | 20,600.0 | 2.24× faster |
| signbit | 1,024 elements | 930.5 | 415.5 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,075.0 | 480.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.0 | 650.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 412.4 | 183.6 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| deg2rad | 3 elements | 391.6 | 173.8 | 2.25× faster |
| Array method: astype | 1,024 elements | 1,009.8 | 447.7 | 2.26× faster |
| log | 3 elements | 423.5 | 187.5 | 2.26× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 270.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,950.0 | 860.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,100.0 | 11,500.0 | 2.27× faster |
| where(condition): 2d | 512 × 2 | 6,540.0 | 2,880.0 | 2.27× faster |
| signbit | 3 elements | 404.5 | 178.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 419.3 | 184.4 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 2,900.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,900.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 465.6 | 203.9 | 2.28× faster |
| left shift | 3 elements | 421.9 | 184.7 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,905.0 | 1,270.0 | 2.29× faster |
| arctan2 | 3 elements | 464.3 | 202.7 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 480.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,400.0 | 2.29× faster |
| cumprod | 1,024 elements | 5,006.8 | 2,180.4 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| Output reuse: amax | 512 × 3, float64 | 15,730.0 | 6,850.0 | 2.30× faster |
| column stack | 1,024 elements | 3,429.0 | 1,493.0 | 2.30× faster |
| integer less | 3 elements, int64 | 429.1 | 186.8 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 11,700.0 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| sqrt out | 8 elements | 415.0 | 180.0 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 437.3 | 188.9 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| operator.xor | 1,024 elements | 1,234.5 | 532.8 | 2.32× faster |
| integer power | 3 elements, int64 | 416.8 | 179.8 | 2.32× faster |
| integer remainder | 3 elements, int64 | 435.4 | 187.8 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,150.0 | 11,700.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,900.0 | 3,400.0 | 2.32× faster |
| isinf | 3 elements | 399.0 | 171.5 | 2.33× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,228.6 | 527.7 | 2.33× faster |
| in-place mod | 1,024 elements | 8,850.0 | 3,800.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 422.2 | 181.1 | 2.33× faster |
| argmax | 1,024 elements | 1,283.0 | 550.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| nanmin | 1,024 elements, finite/NaN | 3,285.0 | 1,406.5 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 428.1 | 182.8 | 2.34× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 175.0 | 2.34× faster |
| isfinite | 3 elements | 410.0 | 175.0 | 2.34× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,000.0 | 3,400.0 | 2.35× faster |
| integer less equal | 3 elements, int64 | 420.1 | 178.3 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 473.1 | 200.6 | 2.36× faster |
| bitwise xor | 3 elements | 418.4 | 177.3 | 2.36× faster |
| right shift | 3 elements | 424.1 | 179.7 | 2.36× faster |
| isnan | 3 elements | 395.5 | 167.5 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| equal | 3 elements | 446.4 | 188.2 | 2.37× faster |
| integer pow | 3 elements, int64 | 427.8 | 180.2 | 2.37× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| not equal | 3 elements | 439.6 | 185.0 | 2.38× faster |
| Output reuse: amin | 512 × 3, float64 | 15,995.0 | 6,730.0 | 2.38× faster |
| bitwise and | 3 elements | 417.7 | 175.5 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| floor | 3 elements | 397.7 | 166.6 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| less equal | 3 elements | 438.1 | 183.3 | 2.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,750.0 | 730.0 | 2.40× faster |
| greater equal | 3 elements | 439.7 | 183.3 | 2.40× faster |
| round.decimals | 3 elements | 2,685.5 | 1,119.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer negative | 1,024 elements, int64 | 669.5 | 278.9 | 2.40× faster |
| operator.matmul | 1,024 elements | 968.0 | 402.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 2,200.0 | 2.41× faster |
| integer add | 3 elements, int64 | 421.8 | 174.9 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| less | 3 elements | 442.5 | 182.9 | 2.42× faster |
| inner | 1,024 elements | 1,009.5 | 417.0 | 2.42× faster |
| Array method: astype | 3 elements | 376.3 | 155.4 | 2.42× faster |
| bitwise or | 3 elements | 427.5 | 176.5 | 2.42× faster |
| greater | 3 elements | 443.7 | 182.8 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 5,200.0 | 2.44× faster |
| maximum | 3 elements | 442.2 | 181.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| around.decimals | 3 elements | 2,598.0 | 1,061.5 | 2.45× faster |
| integer subtract | 3 elements, int64 | 414.9 | 169.5 | 2.45× faster |
| arange | 3 elements | 440.1 | 179.5 | 2.45× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,231.9 | 499.7 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 320.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,350.0 | 5,000.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,510.0 | 610.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 2,600.0 | 2.48× faster |
| minimum | 3 elements | 444.3 | 179.0 | 2.48× faster |
| ceil | 3 elements | 406.5 | 163.7 | 2.48× faster |
| integer multiply | 3 elements, int64 | 421.1 | 169.1 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,250.0 | 500.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 580.0 | 2.50× faster |
| hypot | 3 elements | 432.5 | 172.8 | 2.50× faster |
| copy | 3 elements | 550.5 | 219.5 | 2.51× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,045.0 | 1,610.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,750.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,700.0 | 2.52× faster |
| logical and | 3 elements | 435.9 | 173.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 265.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,730.0 | 1,470.0 | 2.54× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 370.0 | 2.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,400.0 | 2.54× faster |
| Arguments: interp period | 512 elements | 21,270.0 | 8,355.0 | 2.55× faster |
| integer divmod | 3 elements, int64 | 1,086.6 | 426.7 | 2.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 310.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,650.0 | 2,600.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,150.0 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 615.0 | 240.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| operator.divmod | 3 elements | 1,154.4 | 450.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 2,600.0 | 2.58× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 424.0 | 164.5 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 5,000.0 | 2.58× faster |
| Output reuse: left shift | 8 × 3, int64 | 800.0 | 310.0 | 2.58× faster |
| integer operator.negative | 1,024 elements, int64 | 681.1 | 263.3 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 481.2 | 185.5 | 2.59× faster |
| transpose | 1 × 3 | 429.5 | 165.5 | 2.60× faster |
| Arguments: searchsorted right | 512 elements | 1,090.0 | 420.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 5,800.0 | 2.60× faster |
| transpose | 16 × 64 | 428.5 | 164.5 | 2.60× faster |
| squared length | 1,024 elements | 912.8 | 350.4 | 2.61× faster |
| Array method: flatten | 1,024 elements | 521.8 | 200.2 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 1,024 elements | 244.0 | 93.0 | 2.62× faster |
| squared distance | 1,024 elements | 1,910.4 | 728.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| tan | 3 elements | 372.9 | 141.9 | 2.63× faster |
| Array method: copy | 1,024 elements | 528.5 | 199.2 | 2.65× faster |
| nonzero | 3 elements | 582.5 | 219.5 | 2.65× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 260.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 5,650.0 | 2.67× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 20,300.0 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,800.0 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,950.0 | 4,800.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 5,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| result type | 1,024 elements | 216.1 | 80.0 | 2.70× faster |
| operator.floordiv | 3 elements | 495.0 | 183.2 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,700.0 | 2.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,203.0 | 11,885.0 | 2.71× faster |
| sign | 3 elements | 394.8 | 145.7 | 2.71× faster |
| arccos | 3 elements | 406.5 | 150.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| shape | 3 elements | 245.0 | 90.0 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| sin | 3 elements | 392.5 | 143.8 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,650.0 | 5,000.0 | 2.73× faster |
| bitwise not | 3 elements | 388.1 | 142.1 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| invert | 3 elements | 390.8 | 142.7 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 4,600.0 | 2.74× faster |
| bitwise invert | 3 elements | 389.3 | 142.0 | 2.74× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,540.0 | 1,290.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,950.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place power | 3 elements | 550.0 | 200.0 | 2.75× faster |
| positive | 3 elements | 388.7 | 141.1 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,850.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 389.7 | 141.3 | 2.76× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| interp.unordered | 1,024 elements | 37,633.0 | 13,626.0 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 481.1 | 173.8 | 2.77× faster |
| result type | 3 elements | 222.0 | 80.1 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,367.1 | 491.6 | 2.78× faster |
| cos | 3 elements | 396.2 | 142.3 | 2.78× faster |
| integer absolute | 3 elements, int64 | 382.6 | 137.4 | 2.78× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,600.0 | 20,300.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,250.0 | 2,600.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.less | 3 elements, int64 | 468.9 | 167.5 | 2.80× faster |
| reshape | 1,024 elements | 747.5 | 267.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| count nonzero | 3 elements | 308.5 | 110.0 | 2.80× faster |
| operator.left shift | 3 elements | 468.6 | 167.0 | 2.81× faster |
| integer abs | 3 elements, int64 | 385.2 | 137.1 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 469.2 | 166.8 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 2,150.0 | 2.81× faster |
| Array protocol: iter | 1,024 int64 elements | 32,861.0 | 11,661.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,200.0 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 453.2 | 160.8 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 468.0 | 165.5 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| integer negative | 3 elements, int64 | 400.0 | 140.7 | 2.84× faster |
| Array protocol: contains | 1,024 int64 elements | 2,237.6 | 787.0 | 2.84× faster |
| empty like | 1,024 elements | 493.5 | 173.5 | 2.84× faster |
| integer minimum | 3 elements, int64 | 428.1 | 150.2 | 2.85× faster |
| unravel index | 3 elements | 907.0 | 318.0 | 2.85× faster |
| operator.right shift | 3 elements | 473.4 | 165.9 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,850.0 | 2.86× faster |
| logical not | 3 elements | 405.9 | 141.5 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 350.0 | 2.89× faster |
| integer maximum | 3 elements, int64 | 431.9 | 149.5 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 479.7 | 165.8 | 2.89× faster |
| operator.xor | 3 elements | 472.6 | 163.3 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,635.0 | 910.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 476.9 | 163.9 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 480.4 | 165.1 | 2.91× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,340.0 | 460.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 468.8 | 160.9 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 2,070.0 | 710.0 | 2.92× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 850.0 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 455.7 | 154.9 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,200.0 | 5,500.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,000.0 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 399.2 | 135.0 | 2.96× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,035.0 | 350.0 | 2.96× faster |
| indices | 32 × 32 | 3,869.0 | 1,308.0 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,600.0 | 5,600.0 | 2.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 700.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,100.0 | 4,400.0 | 2.98× faster |
| integer operator.multiply | 3 elements, int64 | 463.6 | 155.7 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 2,250.0 | 755.0 | 2.98× faster |
| integer operator.subtract | 3 elements, int64 | 467.8 | 156.3 | 2.99× faster |
| integer subtract | 1,024 elements, int64 | 1,050.0 | 350.8 | 2.99× faster |
| where | 1,024 elements | 2,152.3 | 718.7 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 4,600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,350.0 | 780.0 | 3.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 4,900.0 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 400.2 | 131.5 | 3.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,900.0 | 3,900.0 | 3.05× faster |
| absolute | 3 elements | 407.9 | 133.3 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,900.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 4,800.0 | 3.06× faster |
| abs | 3 elements | 404.2 | 131.9 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 4,100.0 | 3.07× faster |
| linspace: retstep=True | 512 samples | 5,690.0 | 1,850.0 | 3.08× faster |
| reshape | 3 elements | 777.0 | 252.5 | 3.08× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| integer add | 1,024 elements, int64 | 1,102.1 | 356.9 | 3.09× faster |
| isneginf | 1,024 elements | 2,466.0 | 797.0 | 3.09× faster |
| sqrt | 3 elements | 390.2 | 126.1 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,800.0 | 3.10× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,395.0 | 4,610.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| argmin | 1,024 elements | 1,300.0 | 414.0 | 3.14× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,455.0 | 3,010.0 | 3.14× faster |
| unique: return counts | 512 elements | 13,535.0 | 4,300.0 | 3.15× faster |
| negative | 3 elements | 401.4 | 127.5 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 4,000.0 | 3.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,450.0 | 1,090.0 | 3.17× faster |
| linspace: dtype=bool | 512 samples | 7,375.0 | 2,325.0 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,080.0 | 970.0 | 3.18× faster |
| bool | scalar 3 | 272.0 | 85.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| diag | 3 elements | 1,126.5 | 354.0 | 3.18× faster |
| bool | scalar 1,024 | 270.0 | 84.5 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 6,885.0 | 2,150.0 | 3.20× faster |
| linspace: dtype=int64 | 512 samples | 7,815.0 | 2,440.0 | 3.20× faster |
| Array method: all | 1,024 elements | 2,497.0 | 776.4 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,740.0 | 540.0 | 3.22× faster |
| integer operator.invert | 3 elements, int64 | 412.8 | 128.1 | 3.22× faster |
| integer operator.negative | 3 elements, int64 | 418.3 | 129.6 | 3.23× faster |
| diff | 3 elements | 1,916.0 | 593.5 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 4,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 850.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,120.0 | 2,200.0 | 3.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,170.0 | 670.0 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,660.0 | 510.0 | 3.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,990.0 | 610.0 | 3.26× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| Arguments: index range | 512 × 3, float64 | 30,010.0 | 9,160.0 | 3.28× faster |
| copy | 1,024 elements | 962.0 | 293.0 | 3.28× faster |
| isclose | 1,024 elements | 19,187.5 | 5,837.5 | 3.29× faster |
| take | 1,024 elements | 4,430.0 | 1,346.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 965.5 | 293.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 4,400.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 18,500.0 | 5,600.0 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| column stack | 3 elements | 2,198.5 | 663.5 | 3.31× faster |
| diag | 32 elements | 1,560.0 | 470.0 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 413.4 | 124.5 | 3.32× faster |
| fliplr | 3 elements | 425.5 | 128.0 | 3.32× faster |
| eye | 32 × 32 | 1,624.0 | 488.5 | 3.32× faster |
| moveaxis | 16 × 64 | 2,473.0 | 743.0 | 3.33× faster |
| fliplr | 1,024 elements | 424.5 | 127.5 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| frombuffer.offset | 3 elements | 561.5 | 168.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,190.0 | 2,150.0 | 3.34× faster |
| frombuffer.offset | 1,024 elements | 554.0 | 165.5 | 3.35× faster |
| Array method: min | 3 elements | 674.4 | 201.3 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,850.0 | 3.35× faster |
| Array method: prod | 3 elements | 747.0 | 222.5 | 3.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 52,050.0 | 15,500.0 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 430.1 | 127.9 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| array equal | 3 elements | 1,445.5 | 427.5 | 3.38× faster |
| array equal | 1,024 elements | 2,061.0 | 609.0 | 3.38× faster |
| 3D vector unary plus | pre-existing rows | 430.0 | 127.0 | 3.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 4,400.0 | 3.39× faster |
| linspace: endpoint=False | 512 samples | 5,030.0 | 1,485.0 | 3.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| random.rand | 3 elements | 668.5 | 197.0 | 3.39× faster |
| 2D vector unary plus | pre-existing rows | 428.2 | 126.1 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 966.3 | 284.4 | 3.40× faster |
| 2D vector addition | indexed row, tuple as right operand | 962.0 | 283.1 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 968.5 | 284.8 | 3.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,960.0 | 870.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,650.0 | 4,300.0 | 3.41× faster |
| distance | 1,024 elements | 2,822.1 | 826.2 | 3.42× faster |
| Array method: max | 3 elements | 685.9 | 200.6 | 3.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,530.0 | 1,905.0 | 3.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| vstack | 1,024 elements | 3,180.5 | 927.5 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,350.0 | 3,600.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,400.0 | 3.43× faster |
| array equiv | 3 elements | 1,828.0 | 532.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 963.2 | 278.4 | 3.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,390.0 | 690.0 | 3.46× faster |
| integer operator.add | 1,024 elements, int64 | 1,179.3 | 340.3 | 3.47× faster |
| count nonzero | 1,024 elements | 1,031.0 | 297.0 | 3.47× faster |
| Arguments: take clip | 512 × 3, float64 | 6,150.0 | 1,770.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,004.3 | 289.0 | 3.48× faster |
| isposinf | 1,024 elements | 3,054.5 | 878.0 | 3.48× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,191.7 | 342.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 989.8 | 283.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,450.0 | 700.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 984.1 | 281.0 | 3.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,630.0 | 750.0 | 3.51× faster |
| array equiv | 1,024 elements | 2,471.0 | 703.5 | 3.51× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,004.3 | 285.7 | 3.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,640.0 | 750.0 | 3.52× faster |
| 2D vector addition | indexed row, tuple as left operand | 985.9 | 280.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 358.5 | 101.5 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,010.9 | 285.6 | 3.54× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 948.2 | 267.8 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,017.1 | 286.8 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 931.9 | 262.7 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 450.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 940.5 | 264.5 | 3.56× faster |
| allclose | 1,024 elements | 21,054.5 | 5,916.0 | 3.56× faster |
| Array method: sum | 1,024 elements | 963.2 | 270.4 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 970.3 | 272.0 | 3.57× faster |
| around | 1,024 elements | 1,597.0 | 447.5 | 3.57× faster |
| 3D vector negation | pre-existing rows | 412.2 | 115.4 | 3.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,026.8 | 283.8 | 3.62× faster |
| flatnonzero | 3 elements | 1,096.5 | 302.5 | 3.62× faster |
| ptp | 1,024 elements | 2,954.0 | 813.0 | 3.63× faster |
| cumsum | 1,024 elements | 3,738.5 | 1,028.0 | 3.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,360.0 | 1,740.0 | 3.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,570.0 | 1,250.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,300.0 | 3.67× faster |
| identity | 2 × 2 | 1,641.0 | 447.0 | 3.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 490.0 | 3.67× faster |
| outer | 1,024 elements | 16,556.5 | 4,503.5 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| moveaxis | 1 × 3 | 2,511.5 | 680.0 | 3.69× faster |
| vstack | 3 elements | 2,448.0 | 662.5 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,800.0 | 3.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,800.0 | 3.72× faster |
| divmod | 3 elements | 1,150.7 | 309.1 | 3.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 950.0 | 3.73× faster |
| stack | 1,024 elements | 3,117.2 | 836.1 | 3.73× faster |
| broadcast arrays | 3 elements | 1,341.5 | 359.5 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,740.0 | 1,270.0 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.0 | 960.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 609.5 | 162.9 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| int64 | scalar 1,024 | 311.5 | 83.0 | 3.75× faster |
| intp | scalar 1,024 | 311.5 | 83.0 | 3.75× faster |
| 2D vector negation | pre-existing rows | 429.8 | 114.4 | 3.76× faster |
| Output reuse: sum | 512 × 3, float64 | 7,195.0 | 1,915.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D vector addition | existing row, tuple as left operand | 766.3 | 203.3 | 3.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,220.0 | 3.77× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,420.0 | 640.0 | 3.78× faster |
| int64 | scalar 3 | 312.0 | 82.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| intp | scalar 3 | 312.5 | 82.5 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 1,080.0 | 285.0 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 761.7 | 200.6 | 3.80× faster |
| unique: return index | 512 elements | 16,100.0 | 4,235.0 | 3.80× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,120.0 | 1,865.0 | 3.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 3,200.0 | 3.84× faster |
| rollaxis | 16 × 64 | 748.5 | 194.5 | 3.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.3 | 197.1 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,700.0 | 700.0 | 3.86× faster |
| round | 1,024 elements | 1,590.7 | 411.0 | 3.87× faster |
| diff | 1,024 elements | 2,752.0 | 711.0 | 3.87× faster |
| rollaxis | 1 × 3 | 751.5 | 194.0 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| eye | 2 × 2 | 1,445.5 | 371.5 | 3.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 762.1 | 195.1 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,090.0 | 790.0 | 3.91× faster |
| Array method: any | 3 elements | 1,387.5 | 354.5 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 755.5 | 192.8 | 3.92× faster |
| trace | 32 × 32 | 1,277.5 | 326.0 | 3.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 799.8 | 203.4 | 3.93× faster |
| clip | 1,024 elements | 2,822.0 | 714.1 | 3.95× faster |
| 3D vector addition | existing row, tuple as right operand | 792.3 | 200.4 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 760.8 | 192.0 | 3.96× faster |
| amax | 1,024 elements | 1,659.9 | 417.3 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 795.8 | 199.2 | 3.99× faster |
| 3D vector addition | existing row, tuple as left operand | 803.9 | 201.1 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| positive | 1,024 elements | 828.7 | 207.0 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,210.0 | 3,290.0 | 4.02× faster |
| identity | 32 × 32 | 2,197.5 | 547.0 | 4.02× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 560.0 | 4.02× faster |
| take | 3 elements | 987.5 | 245.5 | 4.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,500.0 | 2,610.0 | 4.02× faster |
| Output reuse: take | 512 × 3, float64 | 6,220.0 | 1,540.0 | 4.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,180.0 | 4.04× faster |
| Output reuse: stack | 8 × 3, float64 | 2,670.0 | 660.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 816.3 | 201.3 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| determinant | 32 × 32 | 10,692.0 | 2,630.9 | 4.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 883.6 | 217.0 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 797.6 | 195.7 | 4.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 6,200.0 | 4.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| ravel multi index | 3 elements | 1,073.5 | 262.0 | 4.10× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,750.0 | 910.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| ix  | 1,024 elements | 2,115.2 | 512.6 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| broadcast arrays | 1,024 elements | 1,338.5 | 320.5 | 4.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.0 | 340.0 | 4.18× faster |
| amin | 1,024 elements | 1,637.9 | 391.7 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,650.0 | 4.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,760.0 | 2,090.0 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,150.0 | 1,700.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| cross | 1,024 × 3 | 26,385.0 | 6,259.6 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| linalg.det | 32 × 32 | 11,026.5 | 2,592.9 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,400.0 | 5,500.0 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 756.0 | 177.6 | 4.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,150.0 | 4.26× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,900.0 | 5,600.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,850.0 | 1,600.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| meshgrid | two 32-element vectors | 12,929.0 | 3,014.0 | 4.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 410.0 | 4.29× faster |
| ix  | 3 elements | 2,147.5 | 500.1 | 4.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,700.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,750.0 | 5,500.0 | 4.32× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,970.0 | 1,840.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,755.0 | 405.0 | 4.33× faster |
| trace | 1 × 3 | 1,266.0 | 292.0 | 4.34× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 772.7 | 177.9 | 4.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,000.0 | 4,600.0 | 4.35× faster |
| integer positive | 1,024 elements, int64 | 902.8 | 207.2 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| expand dims | 3 elements | 1,521.0 | 348.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.4 | 181.1 | 4.38× faster |
| expand dims | 1,024 elements | 1,523.0 | 347.5 | 4.38× faster |
| full like | 3 elements | 1,145.5 | 260.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,550.0 | 4,900.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 250.0 | 4.40× faster |
| stack | 3 elements | 2,318.3 | 524.1 | 4.42× faster |
| degrees | 1,024 elements | 2,030.2 | 458.6 | 4.43× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,800.0 | 4.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,700.0 | 5,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,950.0 | 4,700.0 | 4.46× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,360.0 | 1,650.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 5,200.0 | 4.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 310.0 | 4.48× faster |
| rad2deg | 1,024 elements | 2,042.3 | 454.7 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 822.6 | 182.3 | 4.51× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,410.0 | 310.0 | 4.55× faster |
| searchsorted | 1,024 elements | 15,226.0 | 3,341.5 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,420.0 | 310.0 | 4.58× faster |
| full | 3 elements | 875.0 | 190.5 | 4.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,160.0 | 470.0 | 4.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,980.0 | 1,730.0 | 4.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,170.0 | 470.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| integer divide | 3 elements, int64 | 987.8 | 212.5 | 4.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,800.0 | 5,550.0 | 4.65× faster |
| all | 1,024 elements | 3,394.0 | 728.4 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 28,165.0 | 6,030.0 | 4.67× faster |
| vecdot | 3 elements | 831.5 | 178.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 4,900.0 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,050.0 | 4,900.0 | 4.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,105.0 | 660.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: std | 512 × 3, float64 | 29,275.0 | 6,205.0 | 4.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,700.0 | 4.72× faster |
| interp.unordered | 3 elements | 937.0 | 198.0 | 4.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,695.0 | 2,040.0 | 4.75× faster |
| matmul | 3 elements | 912.4 | 191.6 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,900.0 | 4,800.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,500.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| interp | 3 elements | 994.0 | 207.5 | 4.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,500.0 | 4.80× faster |
| broadcast shapes | 3 elements | 1,277.5 | 265.0 | 4.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,200.0 | 4,600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| broadcast to | 3 elements | 2,385.5 | 491.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,455.0 | 710.0 | 4.87× faster |
| full like | 1,024 elements | 1,495.0 | 306.5 | 4.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,660.0 | 5,870.0 | 4.88× faster |
| broadcast to | 1,024 elements | 2,408.5 | 492.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,510.0 | 1,940.0 | 4.90× faster |
| Arguments: var correction | 512 × 3, float64 | 28,495.0 | 5,800.0 | 4.91× faster |
| repeat | 3 elements | 963.5 | 196.0 | 4.92× faster |
| integer operator.positive | 1,024 elements, int64 | 952.1 | 193.6 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,510.0 | 5,760.0 | 4.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,280.0 | 660.0 | 4.97× faster |
| nonzero | 1,024 elements | 4,540.5 | 913.0 | 4.97× faster |
| repeat | 1,024 elements | 6,563.0 | 1,315.5 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 550.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| full | 1,024 elements | 1,182.5 | 236.5 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,645.0 | 5,920.0 | 5.01× faster |
| flatnonzero | 1,024 elements | 4,995.5 | 996.5 | 5.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,200.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 220.0 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| searchsorted | 3 elements | 1,017.0 | 200.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| broadcast shapes | 1,024 elements | 1,288.0 | 253.5 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,050.0 | 600.0 | 5.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,745.0 | 5,825.0 | 5.11× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,430.0 | 670.0 | 5.12× faster |
| integer true divide | 3 elements, int64 | 990.6 | 193.4 | 5.12× faster |
| Array method: mean | 1,024 elements | 2,625.5 | 510.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| where | 3 elements | 941.8 | 181.8 | 5.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 660.0 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 851.2 | 163.0 | 5.22× faster |
| Arguments: std correction | 512 × 3, float64 | 29,455.0 | 5,640.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,095.0 | 400.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,550.0 | 1,250.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 32,898.5 | 6,257.3 | 5.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| integer operator.true divide | 3 elements, int64 | 1,067.8 | 202.2 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: unique equal nan | 512 elements | 13,665.0 | 2,570.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| std | 1,024 elements | 11,779.0 | 2,194.0 | 5.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,895.0 | 1,470.0 | 5.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,370.0 | 2,295.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| hstack | 1,024 elements | 2,440.7 | 446.3 | 5.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,480.0 | 13,295.0 | 5.53× faster |
| fabs | 1,024 elements | 2,512.0 | 450.5 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 780.0 | 5.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,570.0 | 460.0 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,065.0 | 13,205.0 | 5.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,510.0 | 800.0 | 5.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 750.0 | 5.69× faster |
| Output reuse: mean | 512 × 3, float64 | 10,570.0 | 1,855.0 | 5.70× faster |
| argmin | 3 elements | 1,075.0 | 188.5 | 5.70× faster |
| argmax | 3 elements | 1,065.5 | 186.5 | 5.71× faster |
| Array method: sum | 3 elements | 634.3 | 111.0 | 5.71× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,100.0 | 4,200.0 | 5.74× faster |
| Output reuse: prod | 512 × 3, float64 | 6,450.0 | 1,120.0 | 5.76× faster |
| meshgrid | two 3-element vectors | 11,485.0 | 1,993.5 | 5.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,055.0 | 1,050.0 | 5.77× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,295.0 | 11,490.0 | 5.77× faster |
| array split | 1,024 elements | 6,553.0 | 1,135.0 | 5.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| split | 3 elements | 6,257.5 | 1,075.5 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,277.5 | 219.0 | 5.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,470.0 | 11,895.0 | 5.84× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,975.0 | 1,020.0 | 5.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,525.0 | 260.0 | 5.87× faster |
| Output reuse: amin | 8 × 3, float64 | 2,240.0 | 380.0 | 5.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| sum | 1,024 elements | 1,723.2 | 291.2 | 5.92× faster |
| Output reuse: amax | 8 × 3, float64 | 2,250.0 | 380.0 | 5.92× faster |
| split | 1,024 elements | 7,229.0 | 1,217.0 | 5.94× faster |
| array split | 3 elements | 5,691.5 | 957.5 | 5.94× faster |
| 2D vector cross product | pre-existing rows | 484.3 | 81.4 | 5.95× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| array | 1,024 elements | 36,329.5 | 6,077.3 | 5.98× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 650.0 | 6.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 480.0 | 6.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,475.0 | 730.0 | 6.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,500.0 | 3,110.0 | 6.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,210.0 | 510.0 | 6.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 290.0 | 6.31× faster |
| around | 3 elements | 1,140.0 | 179.5 | 6.35× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,605.0 | 3,085.0 | 6.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,730.0 | 740.0 | 6.39× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,860.0 | 290.0 | 6.41× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| operator.matmul | 3 elements | 891.5 | 138.5 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,700.0 | 6.47× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,300.0 | 4,200.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| argwhere | 1,024 elements | 7,419.8 | 1,135.3 | 6.54× faster |
| Array method: mean | 3 elements | 2,248.5 | 343.5 | 6.55× faster |
| deg2rad | 1,024 elements | 2,040.5 | 310.2 | 6.58× faster |
| radians | 1,024 elements | 2,023.9 | 307.4 | 6.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,995.0 | 300.0 | 6.65× faster |
| Array method: all | 3 elements | 1,325.3 | 198.4 | 6.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,925.0 | 880.0 | 6.73× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,420.0 | 210.0 | 6.76× faster |
| ones | 1,024 elements | 1,245.0 | 182.7 | 6.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,160.0 | 460.0 | 6.87× faster |
| ravel multi index | 1,024 elements | 6,233.5 | 907.0 | 6.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,060.0 | 4,810.0 | 6.87× faster |
| nansum | 1,024 elements, finite/NaN | 10,344.0 | 1,504.5 | 6.88× faster |
| zeros like: dtype=float | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,180.0 | 460.0 | 6.91× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 280.0 | 6.96× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,510.0 | 360.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: unique options | 512 elements | 33,260.0 | 4,730.0 | 7.03× faster |
| Array method: any | 1,024 elements | 2,571.5 | 365.5 | 7.04× faster |
| indices | 2 × 2 | 2,579.0 | 366.0 | 7.05× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,875.0 | 690.0 | 7.07× faster |
| inner | 3 elements | 916.5 | 129.0 | 7.10× faster |
| zeros like: dtype=int | 512 elements | 1,505.0 | 210.0 | 7.17× faster |
| ones like | 3 elements | 1,333.5 | 185.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,995.0 | 410.0 | 7.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 2,000.0 | 7.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,840.0 | 650.0 | 7.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,640.0 | 890.0 | 7.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,745.0 | 630.0 | 7.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 317,665.0 | 42,130.0 | 7.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,900.0 | 7.58× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,750.0 | 230.0 | 7.61× faster |
| prod | 3 elements | 1,443.0 | 189.0 | 7.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 10,620.0 | 1,380.0 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| round | 3 elements | 1,090.7 | 140.4 | 7.77× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,200.0 | 280.0 | 7.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 430.0 | 7.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,725.0 | 600.0 | 7.88× faster |
| zeros like | 1,024 elements | 1,430.9 | 181.6 | 7.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,986.5 | 2,657.0 | 7.90× faster |
| dot | 3 elements | 717.5 | 90.8 | 7.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,750.0 | 600.0 | 7.92× faster |
| ones | 3 elements | 935.6 | 117.8 | 7.94× faster |
| Output reuse: all | 8 × 3, float64 | 2,145.0 | 270.0 | 7.94× faster |
| ones like | 1,024 elements | 1,869.0 | 235.0 | 7.95× faster |
| mean | 1,024 elements | 3,166.5 | 389.5 | 8.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,491.5 | 3,133.0 | 8.14× faster |
| cumsum | 3 elements | 1,412.5 | 172.0 | 8.21× faster |
| Output reuse: any | 8 × 3, float64 | 2,170.0 | 260.0 | 8.35× faster |
| linspace | 1,024 elements | 6,114.7 | 730.5 | 8.37× faster |
| isneginf | 3 elements | 1,429.5 | 169.5 | 8.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,330.0 | 630.0 | 8.46× faster |
| 2D vector dot product | pre-existing rows | 787.3 | 92.7 | 8.49× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 250.0 | 8.52× faster |
| interp.periodic | 3 elements | 10,138.5 | 1,189.0 | 8.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,465.0 | 640.0 | 8.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,720.0 | 200.0 | 8.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| clip | 3 elements | 2,088.6 | 241.7 | 8.64× faster |
| hstack | 3 elements | 1,655.8 | 191.2 | 8.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| outer | 3 elements | 2,110.5 | 243.0 | 8.69× faster |
| unique: return index | 8 elements | 5,405.0 | 620.0 | 8.72× faster |
| random.uniform | 3 elements | 2,079.0 | 238.0 | 8.74× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,690.0 | 190.0 | 8.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,900.0 | 8.95× faster |
| diagflat | 32 elements | 4,738.0 | 527.0 | 8.99× faster |
| any | 3 elements | 2,207.5 | 245.0 | 9.01× faster |
| linspace: dtype=int64 | 8 samples | 6,430.0 | 710.0 | 9.06× faster |
| 3D vector dot product | pre-existing rows | 724.7 | 79.9 | 9.07× faster |
| zeros like | 3 elements | 1,129.9 | 124.2 | 9.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,850.0 | 9.14× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,310.0 | 6,150.0 | 9.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,500.0 | 2,000.0 | 9.25× faster |
| tile | 1,024 elements | 3,294.5 | 354.5 | 9.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,600.0 | 2,000.0 | 9.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,760.0 | 6,480.0 | 9.53× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,440.0 | 570.0 | 9.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,445.0 | 6,220.0 | 9.56× faster |
| linspace: dtype=float64 | 8 samples | 5,495.0 | 570.0 | 9.64× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,975.0 | 6,220.0 | 9.64× faster |
| ptp | 3 elements | 2,464.5 | 255.5 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,330.2 | 137.1 | 9.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,340.0 | 550.0 | 9.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,750.0 | 6,100.0 | 9.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,590.0 | 6,060.0 | 9.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 210.0 | 9.86× faster |
| amax | 3 elements | 1,353.1 | 136.7 | 9.90× faster |
| Output reuse: all | 512 × 3, float64 | 9,265.0 | 930.0 | 9.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,370.0 | 5,630.0 | 10.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,895.0 | 5,915.0 | 10.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,170.0 | 1,990.0 | 10.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,035.0 | 2,070.0 | 10.16× faster |
| diagflat | 3 elements | 4,295.5 | 420.0 | 10.23× faster |
| cumprod | 3 elements | 1,465.1 | 142.8 | 10.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,660.0 | 2,010.0 | 10.28× faster |
| sum | 3 elements | 1,359.6 | 131.2 | 10.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,250.0 | 395.0 | 10.76× faster |
| isposinf | 3 elements | 1,874.5 | 173.5 | 10.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,280.0 | 210.0 | 10.86× faster |
| linspace: dtype=bool | 8 samples | 5,940.0 | 540.0 | 11.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,300.0 | 390.0 | 11.03× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,450.0 | 310.0 | 11.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,470.0 | 310.0 | 11.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,220.0 | 1,530.0 | 11.25× faster |
| squared length | 3 elements | 789.4 | 69.3 | 11.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,550.0 | 2,300.0 | 11.54× faster |
| 3D vector squared length | pre-existing rows | 786.2 | 68.1 | 11.54× faster |
| unique: axis=0, return counts | 512 × 2 | 228,230.0 | 19,720.0 | 11.57× faster |
| 2D vector squared length | pre-existing rows | 783.3 | 67.3 | 11.64× faster |
| linspace: endpoint=False | 8 samples | 4,670.0 | 390.0 | 11.97× faster |
| nansum | 3 elements, finite/NaN | 4,297.5 | 358.5 | 11.99× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,660.0 | 220.0 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 1,100.0 | 12.14× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,300.0 | 2,000.0 | 12.15× faster |
| mean | 3 elements | 2,665.0 | 218.5 | 12.20× faster |
| unique: axis=0, return index | 512 × 2 | 247,955.0 | 19,890.0 | 12.47× faster |
| linspace: retstep=True | 8 samples | 5,120.0 | 410.0 | 12.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 266,725.0 | 20,520.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 1,000.0 | 13.00× faster |
| tile | 3 elements | 2,522.0 | 191.5 | 13.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 1,000.0 | 13.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,700.0 | 1,000.0 | 13.70× faster |
| unravel index | 1,024 elements | 14,998.0 | 1,094.0 | 13.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,550.0 | 1,100.0 | 14.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,725.0 | 260.0 | 14.33× faster |
| all | 3 elements | 2,059.4 | 141.8 | 14.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,600.0 | 1,000.0 | 14.60× faster |
| linalg.norm | 3 elements | 1,363.1 | 93.0 | 14.66× faster |
| 3D vector distance | pre-existing rows | 1,983.8 | 135.0 | 14.69× faster |
| distance | 3 elements | 2,024.2 | 136.5 | 14.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 17,800.0 | 1,200.0 | 14.83× faster |
| 2D vector length (norm) | pre-existing rows | 1,336.8 | 90.1 | 14.84× faster |
| 2D vector distance | pre-existing rows | 1,983.4 | 133.2 | 14.89× faster |
| Output reuse: mean | 8 × 3, float64 | 4,485.0 | 300.0 | 14.95× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,930.0 | 3,980.0 | 15.06× faster |
| 3D vector squared distance | pre-existing rows | 1,304.2 | 86.3 | 15.11× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,100.0 | 3,970.0 | 15.14× faster |
| squared distance | 3 elements | 1,321.1 | 87.0 | 15.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,175.0 | 3,930.0 | 15.31× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,915.0 | 190.0 | 15.34× faster |
| argwhere | 3 elements | 2,358.5 | 153.0 | 15.42× faster |
| any | 1,024 elements | 3,818.0 | 246.0 | 15.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,920.0 | 3,850.0 | 15.56× faster |
| 3D vector length (norm) | pre-existing rows | 1,432.0 | 91.6 | 15.63× faster |
| determinant | 3 × 3 | 2,842.9 | 181.7 | 15.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,960.0 | 1,020.0 | 15.65× faster |
| roll | 1,024 elements | 7,649.5 | 485.0 | 15.77× faster |
| linalg.det | 3 × 3 | 2,849.7 | 180.4 | 15.80× faster |
| random.randint | 3 elements | 4,587.5 | 287.5 | 15.96× faster |
| 2D vector squared distance | pre-existing rows | 1,359.4 | 84.5 | 16.09× faster |
| Output reuse: var | 8 × 3, float64 | 10,805.0 | 650.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| Output reuse: std | 8 × 3, float64 | 11,520.0 | 675.0 | 17.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,605.0 | 210.0 | 17.17× faster |
| Output reuse: any | 512 × 3, float64 | 9,280.0 | 540.0 | 17.19× faster |
| normalize | 3 elements | 2,217.8 | 126.4 | 17.55× faster |
| roll | 3 elements | 7,311.0 | 414.0 | 17.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 37,100.0 | 2,100.0 | 17.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,450.0 | 750.0 | 17.93× faster |
| nanmin | 3 elements, finite/NaN | 2,833.0 | 153.5 | 18.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| nanmax | 3 elements, finite/NaN | 2,839.5 | 152.0 | 18.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 700.0 | 19.29× faster |
| unique: return counts | 8 elements | 10,040.0 | 520.0 | 19.31× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,690.0 | 2,890.0 | 19.62× faster |
| 2D vector normalization | pre-existing rows | 2,402.6 | 122.3 | 19.65× faster |
| 3D vector normalization | pre-existing rows | 2,444.6 | 124.0 | 19.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,570.0 | 230.0 | 19.87× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,000.0 | 600.0 | 20.00× faster |
| linspace | 3 elements | 4,919.9 | 243.2 | 20.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,350.0 | 600.0 | 20.58× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,670.0 | 2,660.0 | 20.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,850.0 | 700.0 | 21.21× faster |
| Arguments: unique equal nan | 8 elements | 9,560.0 | 450.0 | 21.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,700.0 | 880.0 | 21.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 700.0 | 21.29× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,770.0 | 2,560.0 | 21.79× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,650.0 | 600.0 | 22.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,060.0 | 2,525.0 | 22.99× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,850.0 | 600.0 | 23.08× faster |
| Array protocol: contains | 3 int64 elements | 1,647.0 | 71.3 | 23.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,130.0 | 475.0 | 23.43× faster |
| Arguments: unique options | 8 elements | 18,100.0 | 770.0 | 23.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 500.0 | 23.60× faster |
| Arguments: var correction | 8 × 3, float64 | 10,545.0 | 440.0 | 23.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 500.0 | 24.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,395.0 | 460.0 | 24.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,835.0 | 420.0 | 25.80× faster |
| Arguments: std correction | 8 × 3, float64 | 11,390.0 | 420.0 | 27.12× faster |
| unique | 3 elements | 7,300.0 | 266.6 | 27.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,415.0 | 410.0 | 27.84× faster |
| isclose | 3 elements | 14,553.0 | 429.0 | 33.92× faster |
| std | 3 elements | 9,809.0 | 286.5 | 34.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,475.0 | 940.0 | 45.19× faster |
| unique: axis=0, return index | 8 × 2 | 33,010.0 | 670.0 | 49.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,400.0 | 920.0 | 54.78× faster |
| unique: axis=0, return counts | 8 × 2 | 39,545.0 | 650.0 | 60.84× faster |
| allclose | 3 elements | 16,875.5 | 261.5 | 64.53× faster |
| cross | 3 elements | 17,074.0 | 133.7 | 127.70× faster |
| 3D vector cross product | pre-existing rows | 17,412.0 | 132.9 | 131.02× faster |
| Array protocol: repr | 3 int64 elements | 21,972.0 | 106.3 | 206.70× faster |
| coplanar | 4 points | 22,467.5 | 69.5 | 323.27× faster |
| coplanar | 1,024 points | 1,407,500.5 | 2,147.5 | 655.41× faster |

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
