# nvarray full benchmark (amd64, windows)

**2026-12-16 00:49 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1983/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,904.5 | 7,428.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 97.0 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,700.0 | 7,970.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 95.5 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,700.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 93.0 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,755.0 | 9,900.0 | 1.01× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,640.0 | 4,700.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 91.5 | 92.5 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,800.0 | 9,900.0 | 1.01× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,800.0 | same speed |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,900.0 | same speed |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 3,600.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 9,300.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 52.6 | 52.5 | 1.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,265.0 | 9,215.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 18,300.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,900.0 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 3,800.0 | 1.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,770.0 | 21,475.0 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,800.0 | 1.02× faster |
| sin out | 512 elements | 2,970.0 | 2,920.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 53.0 | 52.1 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,550.0 | 73,150.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,510.0 | 12,200.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,750.0 | 17,300.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,135.0 | 9,830.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 9,400.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 9,300.0 | 1.03× faster |
| divmod | 1,024 elements | 14,163.0 | 13,720.0 | 1.03× faster |
| pow | 1,024 elements | 17,693.0 | 17,127.0 | 1.03× faster |
| log2 | 1,024 elements | 9,065.0 | 8,741.5 | 1.04× faster |
| Array method: tobytes | 3 elements | 99.2 | 95.5 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,140.0 | 8,790.0 | 1.04× faster |
| sinh | 1,024 elements | 9,015.0 | 8,651.5 | 1.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,995.0 | 26,850.0 | 1.04× faster |
| power | 1,024 elements | 17,878.0 | 17,129.5 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,465.0 | 26,315.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,300.0 | 12,700.0 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,730.0 | 13,070.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,700.0 | 1.05× faster |
| arcsinh | 1,024 elements | 18,512.0 | 17,557.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,910.0 | 18,880.0 | 1.05× faster |
| expm1 | 1,024 elements | 6,282.0 | 5,953.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 8,900.0 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,030.0 | 7,590.0 | 1.06× faster |
| log1p | 1,024 elements | 7,704.5 | 7,262.5 | 1.06× faster |
| log10 | 1,024 elements | 5,967.0 | 5,618.5 | 1.06× faster |
| arctan2 | 1,024 elements | 13,667.5 | 12,868.0 | 1.06× faster |
| log | 1,024 elements | 5,688.5 | 5,323.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 8,900.0 | 1.08× faster |
| arccos | 1,024 elements | 6,568.8 | 6,078.5 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,600.0 | 1.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,130.0 | 22,215.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 8,420.0 | 7,735.0 | 1.09× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,840.0 | 73,290.0 | 1.09× faster |
| exp | 1,024 elements | 5,752.0 | 5,270.5 | 1.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,885.0 | 8,055.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 77,360.0 | 69,870.0 | 1.11× faster |
| integer divmod | 1,024 elements, int64 | 9,126.4 | 8,240.8 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| hypot | 1,024 elements | 5,330.6 | 4,785.4 | 1.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,130.0 | 72,610.0 | 1.12× faster |
| Output reuse: sin | 512 × 3, float64 | 5,015.0 | 4,485.0 | 1.12× faster |
| operator.divmod | 1,024 elements | 9,217.6 | 8,228.7 | 1.12× faster |
| Array method: tolist | 3 elements | 136.1 | 121.3 | 1.12× faster |
| Array method: tolist | 1,024 elements | 17,004.0 | 15,085.5 | 1.13× faster |
| tan | 1,024 elements | 6,300.7 | 5,587.5 | 1.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,950.0 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 6,760.0 | 5,990.0 | 1.13× faster |
| floor divide | 1,024 elements | 14,906.5 | 13,169.0 | 1.13× faster |
| cos | 1,024 elements | 4,289.0 | 3,762.2 | 1.14× faster |
| arctan | 1,024 elements | 5,993.5 | 5,231.5 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,714.5 | 78,928.0 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 12,600.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,200.0 | 2,780.0 | 1.15× faster |
| bincount | 1,024 elements | 1,635.0 | 1,419.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,440.0 | 66,228.0 | 1.15× faster |
| integer equal | 1,024 elements, int64 | 767.6 | 660.7 | 1.16× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,980.0 | 5,135.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 336.2 | 288.2 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,850.0 | 9,300.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 590.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,930.5 | 57,154.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,677.0 | 2,282.6 | 1.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 690.0 | 1.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 4,000.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,265.0 | 5,320.0 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,760.0 | 5,700.0 | 1.19× faster |
| random.uniform | 1,024 elements | 9,059.5 | 7,633.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 12,500.0 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 790.1 | 659.7 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 6,470.0 | 1.20× faster |
| invert | 1,024 elements | 1,043.3 | 870.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,147.0 | 45,038.0 | 1.20× faster |
| sin | 1,024 elements | 4,249.8 | 3,528.2 | 1.20× faster |
| bitwise invert | 1,024 elements | 1,051.1 | 870.8 | 1.21× faster |
| bitwise not | 1,024 elements | 1,045.8 | 865.7 | 1.21× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 12,800.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.5 | 173.5 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 809.8 | 667.2 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 1,260.0 | 1.22× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,430.0 | 5,260.0 | 1.22× faster |
| integer less | 1,024 elements, int64 | 810.5 | 659.8 | 1.23× faster |
| vecdot | 1,024 elements | 951.5 | 774.5 | 1.23× faster |
| integer greater equal | 1,024 elements, int64 | 812.5 | 660.7 | 1.23× faster |
| integer greater | 1,024 elements, int64 | 850.3 | 691.3 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 239.5 | 194.5 | 1.23× faster |
| copysign | 1,024 elements | 2,766.0 | 2,232.5 | 1.24× faster |
| logical and | 1,024 elements | 1,598.6 | 1,284.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| integer operator.equal | 1,024 elements, int64 | 788.0 | 628.0 | 1.25× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 14,250.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,800.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,400.0 | 1.26× faster |
| integer operator.invert | 1,024 elements, int64 | 1,084.6 | 855.8 | 1.27× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 520.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,400.0 | 1.27× faster |
| Array method: transpose | 3 elements | 246.0 | 193.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,350.0 | 7,300.0 | 1.28× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 12,800.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,915.0 | 10,860.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,400.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,400.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,650.0 | 18,250.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 17,300.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,350.0 | 17,900.0 | 1.30× faster |
| integer operator.not equal | 1,024 elements, int64 | 840.2 | 642.2 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 13,600.0 | 1.31× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 450.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 7,300.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,290.0 | 10,860.0 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 3,000.0 | 1.32× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,125.0 | 2,370.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 3,900.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,100.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,850.0 | 18,000.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,950.0 | 7,500.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,600.0 | 17,000.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 7,500.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 420.0 | 1.33× faster |
| integer floor divide | 1,024 elements, int64 | 8,010.8 | 6,000.3 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 17,300.0 | 1.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 14,200.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,050.0 | 7,500.0 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,235.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 7,500.0 | 1.35× faster |
| fmax | 1,024 elements | 876.5 | 650.5 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 630.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,750.0 | 16,800.0 | 1.35× faster |
| Output reuse: log | 8 × 3, float64 | 515.0 | 380.0 | 1.36× faster |
| fmin.different | 1,024 elements | 836.0 | 616.0 | 1.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 13,400.0 | 1.36× faster |
| Output reuse: arcsin | 8 × 3, float64 | 545.0 | 400.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,100.0 | 16,900.0 | 1.37× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.0 | 126.5 | 1.37× faster |
| fmin | 1,024 elements | 888.0 | 649.0 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 4,600.0 | 1.37× faster |
| operator.floordiv | 1,024 elements | 8,161.5 | 5,956.2 | 1.37× faster |
| integer operator.less | 1,024 elements, int64 | 880.9 | 641.7 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 10,900.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 885.6 | 642.3 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 860.0 | 1.38× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 390.0 | 1.38× faster |
| maximum | 1,024 elements | 811.5 | 584.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,100.0 | 5,100.0 | 1.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 910.0 | 1.40× faster |
| arcsin | 1,024 elements | 9,153.0 | 6,540.5 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,326.6 | 2,376.5 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 3,600.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,550.0 | 6,800.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 6,900.0 | 1.41× faster |
| integer operator.greater equal | 1,024 elements, int64 | 905.5 | 642.2 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 950.6 | 672.6 | 1.41× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 14,200.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,300.0 | 12,900.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,100.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| minimum | 1,024 elements | 834.0 | 585.2 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,490.0 | 3,150.0 | 1.43× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 580.0 | 1.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,560.0 | 1,090.0 | 1.43× faster |
| float64 | scalar 1,024 | 131.0 | 91.5 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 600.0 | 1.43× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,500.0 | 14,300.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,600.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| float64 | scalar 3 | 131.0 | 91.0 | 1.44× faster |
| arcsinh | 3 elements | 473.5 | 328.5 | 1.44× faster |
| Array method: reshape | 1,024 elements | 217.7 | 150.8 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,700.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 12,450.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,800.0 | 10,900.0 | 1.45× faster |
| iterable | 1,024 elements | 133.5 | 92.0 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,100.0 | 1.45× faster |
| true divide | 1,024 elements | 1,007.9 | 694.0 | 1.45× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| divide | 1,024 elements | 1,019.1 | 697.3 | 1.46× faster |
| iterable | 3 elements | 133.0 | 91.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,915.0 | 1,990.0 | 1.46× faster |
| logical not | 1,024 elements | 1,215.1 | 826.4 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 12,900.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 3,800.0 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 860.0 | 580.0 | 1.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 10,800.0 | 1.49× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 970.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,900.0 | 13,950.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 11,200.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 12,450.0 | 1.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,260.0 | 18,100.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,450.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,300.0 | 1.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,150.0 | 1.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 16,200.0 | 1.52× faster |
| integer maximum | 1,024 elements, int64 | 806.7 | 527.5 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,670.0 | 1,090.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 4,500.0 | 1.53× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,600.0 | 1.54× faster |
| power | 3 elements | 482.8 | 313.5 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,695.0 | 1,100.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,000.0 | 13,600.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 4,400.0 | 1.55× faster |
| isnan | 1,024 elements | 665.0 | 429.0 | 1.55× faster |
| pow | 3 elements | 486.9 | 313.9 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,400.0 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,685.0 | 1,080.0 | 1.56× faster |
| sqrt | 1,024 elements | 1,177.5 | 753.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,850.0 | 3,100.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| ceil | 1,024 elements | 733.9 | 467.1 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,500.0 | 1.57× faster |
| random.seed | seed value | 1,431.0 | 910.5 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 813.6 | 517.1 | 1.57× faster |
| round.decimals | 1,024 elements | 3,939.5 | 2,500.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,600.0 | 13,050.0 | 1.58× faster |
| multiply | 3 elements | 419.0 | 265.2 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| bitwise or | 1,024 elements | 1,053.6 | 666.5 | 1.58× faster |
| subtract | 3 elements | 423.4 | 267.8 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,300.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,750.0 | 3,000.0 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,120.0 | 19,000.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| add | 3 elements | 422.6 | 265.8 | 1.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 15,400.0 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,640.0 | 1,030.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,500.0 | 13,500.0 | 1.59× faster |
| trunc | 1,024 elements | 826.0 | 518.5 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 247.0 | 155.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| Array method: ravel | 1,024 elements | 148.3 | 93.0 | 1.59× faster |
| fromiter | 1,024 elements | 17,288.5 | 10,814.5 | 1.60× faster |
| Array method: reshape | 3 elements | 215.3 | 134.6 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,250.0 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,900.0 | 16,150.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 4,200.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 690.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,600.0 | 1.61× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 850.0 | 1.61× faster |
| around.decimals | 1,024 elements | 3,942.5 | 2,442.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,839.5 | 1,137.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.0 | 185.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.0 | 185.0 | 1.63× faster |
| sqrt out | 512 elements | 830.0 | 510.0 | 1.63× faster |
| isfinite | 1,024 elements | 698.5 | 428.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 3,400.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 249.0 | 152.5 | 1.63× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| floor | 1,024 elements | 700.3 | 427.7 | 1.64× faster |
| Arguments: fromiter count | 512 Python integers | 9,080.0 | 5,540.0 | 1.64× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,330.0 | 810.0 | 1.64× faster |
| rint | 1,024 elements | 777.5 | 473.0 | 1.64× faster |
| random.randint | 1,024 elements | 12,136.5 | 7,365.5 | 1.65× faster |
| Array method: ravel | 3 elements | 152.3 | 92.3 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,150.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 16,400.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.0 | 16,000.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 6,150.0 | 1.66× faster |
| logical xor | 1,024 elements | 2,126.3 | 1,281.4 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 470.0 | 1.66× faster |
| mod | 3 elements | 460.1 | 277.2 | 1.66× faster |
| nvarray | 3 elements | 185.6 | 111.5 | 1.66× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,415.0 | 1,450.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,500.0 | 15,900.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,930.0 | 2,355.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.0 | 16,000.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 15,500.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 920.0 | 1.68× faster |
| remainder | 3 elements | 464.0 | 274.5 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,050.0 | 15,400.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,600.0 | 1.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 1,040.0 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 750.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,300.0 | 1.70× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,070.0 | 630.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 13,400.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 335.0 | 1.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,335.0 | 3,715.0 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 480.0 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,350.0 | 16,000.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,100.0 | 1.71× faster |
| frombuffer | 1,024 elements | 260.0 | 152.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 11,700.0 | 1.71× faster |
| in-place power | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,150.0 | 13,500.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| zeros | 3 elements | 187.2 | 108.8 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,100.0 | 13,400.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,700.0 | 12,000.0 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 535.0 | 310.0 | 1.73× faster |
| signbit | 1,024 elements | 690.5 | 399.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| frombuffer | 3 elements | 261.5 | 151.0 | 1.73× faster |
| arange | 1,024 elements | 843.7 | 486.1 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 2,700.0 | 1.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 11,300.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,850.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,273.2 | 2,433.1 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,550.0 | 13,400.0 | 1.76× faster |
| copysign | 3 elements | 438.5 | 249.5 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,700.0 | 12,900.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,980.0 | 1,690.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| var | 1,024 elements | 12,158.5 | 6,883.0 | 1.77× faster |
| negative | 1,024 elements | 691.4 | 391.4 | 1.77× faster |
| empty | 3 elements | 190.5 | 107.8 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,050.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 13,000.0 | 1.78× faster |
| fromiter | 3 elements | 639.5 | 357.5 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,060.0 | 15,120.0 | 1.79× faster |
| Output reuse: isinf | 512 × 3, float64 | 735.0 | 410.0 | 1.79× faster |
| flip | 3 elements | 525.5 | 293.0 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,170.0 | 7,340.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 440.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,252.0 | 4,032.7 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 450.0 | 1.80× faster |
| logical or | 1,024 elements | 1,581.5 | 878.4 | 1.80× faster |
| zeros | 1,024 elements | 326.6 | 181.2 | 1.80× faster |
| flip | 1,024 elements | 528.5 | 293.0 | 1.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| add | 1,024 elements | 788.1 | 436.3 | 1.81× faster |
| squeeze | 1 × 3 | 385.0 | 213.0 | 1.81× faster |
| fabs | 3 elements | 406.0 | 224.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 530.0 | 1.81× faster |
| concatenate | 3 elements | 790.0 | 436.0 | 1.81× faster |
| Output reuse: clip | 512 × 3, float64 | 2,940.0 | 1,620.0 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 1,059.3 | 583.5 | 1.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,485.0 | 15,135.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,400.0 | 1.82× faster |
| multiply | 1,024 elements | 785.9 | 432.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,500.0 | 1.82× faster |
| divide | 3 elements | 407.3 | 223.4 | 1.82× faster |
| where(condition): 1d | 8 elements | 420.0 | 230.0 | 1.83× faster |
| trunc | 3 elements | 433.5 | 237.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,350.0 | 1.83× faster |
| floor divide | 3 elements | 463.9 | 253.5 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,646.3 | 1,444.8 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 11,000.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,063.0 | 580.1 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 2,400.0 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 430.0 | 1.84× faster |
| interp.periodic | 1,024 elements | 47,971.0 | 26,061.5 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,661.1 | 1,444.8 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| integer absolute | 1,024 elements, int64 | 1,078.1 | 583.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| subtract | 1,024 elements | 837.4 | 452.6 | 1.85× faster |
| unique | 1,024 elements | 14,131.0 | 7,633.8 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 471.3 | 253.0 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 370.0 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,975.0 | 15,475.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| abs | 1,024 elements | 714.0 | 380.3 | 1.88× faster |
| 2D vector addition | pre-existing rows | 461.3 | 245.5 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 470.8 | 250.4 | 1.88× faster |
| size | 1,024 elements | 258.0 | 137.0 | 1.88× faster |
| fmax | 3 elements | 476.5 | 253.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 895.0 | 475.0 | 1.88× faster |
| ndim | 3 elements | 220.5 | 117.0 | 1.88× faster |
| size | 3 elements | 257.5 | 136.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 468.4 | 248.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,100.0 | 2,700.0 | 1.89× faster |
| ndim | 1,024 elements | 222.0 | 117.5 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,617.9 | 854.9 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,900.0 | 1.89× faster |
| fmin | 3 elements | 469.0 | 247.5 | 1.89× faster |
| sign | 1,024 elements | 1,581.7 | 834.6 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,700.0 | 15,135.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,000.0 | 1.90× faster |
| true divide | 3 elements | 420.9 | 221.2 | 1.90× faster |
| square | 3 elements | 406.5 | 213.5 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| var | 3 elements | 9,961.0 | 5,226.5 | 1.91× faster |
| not equal | 1,024 elements | 708.9 | 371.7 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,811.3 | 1,997.6 | 1.91× faster |
| sin out | 8 elements | 420.0 | 220.0 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,664.4 | 1,395.2 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 474.5 | 247.5 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,500.0 | 1.92× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,239.4 | 644.6 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 474.7 | 246.8 | 1.92× faster |
| absolute | 1,024 elements | 728.0 | 378.0 | 1.93× faster |
| less equal | 1,024 elements | 725.6 | 376.5 | 1.93× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,780.0 | 7,150.0 | 1.93× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,195.0 | 12,020.0 | 1.93× faster |
| empty like | 3 elements | 331.0 | 171.5 | 1.93× faster |
| Array method: tobytes | 1,024 elements | 457.3 | 236.8 | 1.93× faster |
| diagonal | 32 × 32 | 682.0 | 352.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,920.0 | 985.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 840.0 | 430.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,200.0 | 1.95× faster |
| remainder | 1,024 elements | 14,820.0 | 7,581.9 | 1.95× faster |
| Output reuse: stack | 512 × 3, float64 | 7,780.0 | 3,980.0 | 1.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,300.0 | 12,900.0 | 1.96× faster |
| isscalar | 3 elements | 647.5 | 330.0 | 1.96× faster |
| mod | 1,024 elements | 14,872.5 | 7,575.7 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,650.0 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,230.0 | 620.0 | 1.98× faster |
| nvarray | 1,024 elements | 346.9 | 174.4 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,430.0 | 1,220.0 | 1.99× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,170.0 | 1,590.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,280.0 | 640.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| diagonal | 1 × 3 | 674.0 | 336.5 | 2.00× faster |
| Array method: min | 1,024 elements | 980.5 | 487.5 | 2.01× faster |
| log1p | 3 elements | 405.0 | 201.0 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,180.0 | 2,570.0 | 2.02× faster |
| Array method: max | 1,024 elements | 932.1 | 459.2 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,650.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 250.0 | 2.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,310.0 | 2,600.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,600.0 | 13,000.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,150.0 | 2.05× faster |
| greater equal | 1,024 elements | 721.0 | 352.0 | 2.05× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,710.0 | 1,810.0 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| argmax | 1,024 elements | 1,242.5 | 605.5 | 2.05× faster |
| empty | 1,024 elements | 235.9 | 114.6 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| isscalar | 1,024 elements | 667.5 | 323.5 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,640.0 | 2,730.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| square | 1,024 elements | 750.5 | 363.0 | 2.07× faster |
| expm1 | 3 elements | 417.5 | 201.5 | 2.07× faster |
| isinf | 3 elements | 412.5 | 198.5 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,900.0 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 1,082.1 | 520.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| less | 1,024 elements | 722.5 | 346.3 | 2.09× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 460.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 427.2 | 204.7 | 2.09× faster |
| bitwise and | 1,024 elements | 1,128.3 | 540.0 | 2.09× faster |
| equal | 1,024 elements | 727.8 | 348.2 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| sinh | 3 elements | 450.5 | 215.0 | 2.10× faster |
| greater | 1,024 elements | 727.1 | 346.9 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 3,100.0 | 2.10× faster |
| bitwise xor | 1,024 elements | 1,138.9 | 542.4 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| arctan | 3 elements | 401.5 | 191.0 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| normalize | 1,024 elements | 3,408.4 | 1,618.5 | 2.11× faster |
| fmin.different | 3 elements | 434.0 | 206.0 | 2.11× faster |
| logical xor | 3 elements | 423.5 | 200.9 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,350.0 | 640.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| log2 | 3 elements | 416.5 | 197.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| rint | 3 elements | 403.5 | 189.5 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 3,050.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,950.0 | 2.14× faster |
| arcsin | 3 elements | 428.5 | 200.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 3,200.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,000.0 | 2.14× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,280.0 | 14,550.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| Array method: flatten | 3 elements | 279.5 | 129.9 | 2.15× faster |
| Array method: copy | 3 elements | 276.7 | 128.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| array | 3 elements | 402.2 | 186.6 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| rad2deg | 3 elements | 383.5 | 177.1 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 8,900.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.0 | 680.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| degrees | 3 elements | 385.3 | 176.5 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 430.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,000.0 | 3,200.0 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 365.0 | 2.19× faster |
| logical or | 3 elements | 438.0 | 199.5 | 2.20× faster |
| log10 | 3 elements | 426.0 | 194.0 | 2.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,625.0 | 740.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 700.0 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 690.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,100.0 | 12,300.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 442.5 | 200.6 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,099.1 | 497.6 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 190.0 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,570.0 | 710.0 | 2.21× faster |
| exp | 3 elements | 435.0 | 196.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 8,400.0 | 2.21× faster |
| deg2rad | 3 elements | 382.6 | 172.6 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,300.0 | 2.22× faster |
| radians | 3 elements | 380.4 | 171.4 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,300.0 | 2.23× faster |
| concatenate | 1,024 elements | 1,332.0 | 597.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,000.0 | 12,100.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,520.0 | 680.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,400.0 | 11,800.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| atleast 2d | 3 elements | 611.0 | 272.5 | 2.24× faster |
| log | 3 elements | 432.0 | 192.5 | 2.24× faster |
| arctan2 | 3 elements | 457.0 | 203.6 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,050.0 | 12,050.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| column stack | 1,024 elements | 3,237.0 | 1,435.0 | 2.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 350.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| left shift | 3 elements | 419.6 | 185.6 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 880.0 | 2.26× faster |
| atleast 2d | 1,024 elements | 616.5 | 272.5 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 490.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 11,900.0 | 2.27× faster |
| equal | 3 elements | 434.4 | 191.3 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,212.4 | 533.4 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,950.0 | 11,850.0 | 2.27× faster |
| Output reuse: amax | 512 × 3, float64 | 15,655.0 | 6,880.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,900.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 6,306.6 | 2,766.7 | 2.28× faster |
| integer remainder | 1,024 elements, int64 | 8,024.0 | 3,519.1 | 2.28× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| Array method: astype | 1,024 elements | 1,014.8 | 444.3 | 2.28× faster |
| integer less | 3 elements, int64 | 423.5 | 185.4 | 2.28× faster |
| empty like | 1,024 elements | 380.5 | 166.5 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,280.0 | 560.0 | 2.29× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 650.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,050.0 | 11,800.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 416.4 | 181.6 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| integer mod | 1,024 elements, int64 | 8,092.9 | 3,524.9 | 2.30× faster |
| prod | 1,024 elements | 2,474.0 | 1,076.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,150.0 | 11,800.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 423.0 | 183.7 | 2.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,013.1 | 3,478.9 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.0 | 2,800.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 425.3 | 184.6 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 436.3 | 189.3 | 2.30× faster |
| sqrt out | 8 elements | 415.0 | 180.0 | 2.31× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 650.0 | 2.31× faster |
| integer power | 3 elements, int64 | 418.4 | 181.3 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 2,900.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| in-place mod | 1,024 elements | 8,800.0 | 3,800.0 | 2.32× faster |
| matmul | 1,024 elements | 1,086.4 | 468.5 | 2.32× faster |
| integer less equal | 3 elements, int64 | 419.7 | 180.8 | 2.32× faster |
| integer remainder | 3 elements, int64 | 434.9 | 187.1 | 2.32× faster |
| signbit | 3 elements | 404.5 | 173.5 | 2.33× faster |
| where(condition): 2d | 512 × 2 | 6,450.0 | 2,765.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| operator.xor | 1,024 elements | 1,247.2 | 533.7 | 2.34× faster |
| right shift | 3 elements | 422.7 | 180.8 | 2.34× faster |
| greater equal | 3 elements | 433.0 | 185.1 | 2.34× faster |
| bitwise xor | 3 elements | 415.0 | 177.4 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 463.6 | 198.0 | 2.34× faster |
| cumprod | 1,024 elements | 5,082.5 | 2,170.4 | 2.34× faster |
| integer greater | 3 elements, int64 | 424.5 | 181.2 | 2.34× faster |
| greater | 3 elements | 433.4 | 184.8 | 2.35× faster |
| integer mod | 3 elements, int64 | 439.5 | 187.4 | 2.35× faster |
| isinf | 1,024 elements | 835.5 | 356.0 | 2.35× faster |
| bitwise and | 3 elements | 414.0 | 176.3 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| Output reuse: amin | 512 × 3, float64 | 15,925.0 | 6,730.0 | 2.37× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,065.0 | 450.0 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| less | 3 elements | 434.2 | 182.6 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,154.6 | 905.4 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,154.8 | 904.2 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 650.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| not equal | 3 elements | 438.9 | 183.6 | 2.39× faster |
| less equal | 3 elements | 438.1 | 183.1 | 2.39× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 463.7 | 193.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 3,200.0 | 2.41× faster |
| minimum | 3 elements | 430.7 | 178.9 | 2.41× faster |
| bitwise or | 3 elements | 429.2 | 178.2 | 2.41× faster |
| integer subtract | 3 elements, int64 | 424.6 | 176.1 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,100.0 | 22,800.0 | 2.42× faster |
| isnan | 3 elements | 392.0 | 162.0 | 2.42× faster |
| integer add | 3 elements, int64 | 423.5 | 175.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 2,000.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| floor | 3 elements | 399.7 | 164.5 | 2.43× faster |
| maximum | 3 elements | 433.6 | 178.3 | 2.43× faster |
| integer multiply | 3 elements, int64 | 424.7 | 174.6 | 2.43× faster |
| round.decimals | 3 elements | 2,657.0 | 1,092.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,500.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 320.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,100.0 | 2,500.0 | 2.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,700.0 | 22,400.0 | 2.44× faster |
| Array method: astype | 3 elements | 376.0 | 153.9 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 270.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| ceil | 3 elements | 392.7 | 160.2 | 2.45× faster |
| dot | 1,024 elements | 881.8 | 359.4 | 2.45× faster |
| operator.divmod | 3 elements | 1,137.2 | 462.3 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| hypot | 3 elements | 424.2 | 172.3 | 2.46× faster |
| around.decimals | 3 elements | 2,609.0 | 1,059.5 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 387.0 | 157.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| copy | 3 elements | 543.5 | 220.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,710.0 | 1,490.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,650.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,500.0 | 5,000.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,080.4 | 426.0 | 2.54× faster |
| integer negative | 1,024 elements, int64 | 705.2 | 277.1 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| logical and | 3 elements | 445.6 | 173.6 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| Output reuse: not equal | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| isfinite | 3 elements | 440.0 | 170.5 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 850.0 | 2.59× faster |
| indices | 32 × 32 | 4,048.5 | 1,564.0 | 2.59× faster |
| transpose | 1 × 3 | 435.0 | 167.5 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,268.6 | 870.4 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| operator.matmul | 1,024 elements | 1,065.5 | 407.0 | 2.62× faster |
| interp.unordered | 1,024 elements | 37,260.5 | 14,204.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 2,000.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| operator.floordiv | 3 elements | 489.5 | 186.4 | 2.63× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.0 | 410.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,200.0 | 2.64× faster |
| result type | 1,024 elements | 211.6 | 80.1 | 2.64× faster |
| nonzero | 3 elements | 572.0 | 216.5 | 2.64× faster |
| arange | 3 elements | 471.9 | 178.2 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 260.0 | 2.65× faster |
| bincount | 3 elements | 551.0 | 207.0 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| arccos | 3 elements | 396.4 | 148.0 | 2.68× faster |
| shape | 1,024 elements | 246.5 | 92.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,993.0 | 11,915.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 800.0 | 2.69× faster |
| shape | 3 elements | 246.0 | 91.5 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| invert | 3 elements | 379.3 | 140.8 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,800.0 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 462.9 | 171.0 | 2.71× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,630.0 | 1,340.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 16 × 64 | 446.5 | 164.5 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 712.3 | 262.1 | 2.72× faster |
| tan | 3 elements | 392.8 | 144.5 | 2.72× faster |
| Array method: flatten | 1,024 elements | 540.7 | 198.9 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| logical not | 3 elements | 387.9 | 142.4 | 2.72× faster |
| Array method: copy | 1,024 elements | 531.3 | 194.9 | 2.73× faster |
| count nonzero | 3 elements | 304.0 | 111.5 | 2.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,720.0 | 630.0 | 2.73× faster |
| bitwise invert | 3 elements | 385.8 | 141.3 | 2.73× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: invert | 512 × 3, int64 | 1,260.0 | 460.0 | 2.74× faster |
| squared distance | 1,024 elements | 2,048.3 | 747.5 | 2.74× faster |
| unravel index | 3 elements | 873.0 | 318.5 | 2.74× faster |
| Arguments: interp period | 512 elements | 21,720.0 | 7,900.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| bitwise not | 3 elements | 388.0 | 141.0 | 2.75× faster |
| integer operator.not equal | 3 elements, int64 | 458.9 | 166.5 | 2.76× faster |
| nanmin | 1,024 elements, finite/NaN | 3,414.5 | 1,237.5 | 2.76× faster |
| sign | 3 elements | 397.5 | 144.0 | 2.76× faster |
| operator.right shift | 3 elements | 469.0 | 169.8 | 2.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 424.5 | 153.5 | 2.77× faster |
| integer operator.less equal | 3 elements, int64 | 469.2 | 169.4 | 2.77× faster |
| integer negative | 3 elements, int64 | 390.3 | 140.9 | 2.77× faster |
| inner | 1,024 elements | 1,132.5 | 408.5 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 425.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,835.0 | 1,740.0 | 2.78× faster |
| operator.left shift | 3 elements | 470.2 | 169.1 | 2.78× faster |
| positive | 3 elements | 389.8 | 140.1 | 2.78× faster |
| sin | 3 elements | 389.3 | 139.4 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,200.0 | 4,700.0 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,398.1 | 497.6 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 475.6 | 169.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 466.1 | 164.9 | 2.83× faster |
| cos | 3 elements | 384.9 | 136.0 | 2.83× faster |
| integer minimum | 3 elements, int64 | 425.8 | 150.4 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| result type | 3 elements | 221.8 | 78.2 | 2.84× faster |
| operator.xor | 3 elements | 471.0 | 166.0 | 2.84× faster |
| squared length | 1,024 elements | 966.6 | 340.6 | 2.84× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| Array protocol: iter | 1,024 int64 elements | 32,747.0 | 11,527.0 | 2.84× faster |
| nanmax | 1,024 elements, finite/NaN | 3,407.5 | 1,199.0 | 2.84× faster |
| integer maximum | 3 elements, int64 | 429.1 | 150.3 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 472.0 | 164.8 | 2.86× faster |
| reshape | 1,024 elements | 762.0 | 266.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 462.6 | 161.0 | 2.87× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.power | 3 elements, int64 | 470.5 | 162.9 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,050.0 | 360.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,850.0 | 2.92× faster |
| integer absolute | 3 elements, int64 | 383.6 | 131.3 | 2.92× faster |
| integer abs | 3 elements, int64 | 382.8 | 130.9 | 2.92× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 880.0 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 4,500.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 2,085.0 | 710.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,360.0 | 460.0 | 2.96× faster |
| integer operator.add | 3 elements, int64 | 455.5 | 153.5 | 2.97× faster |
| integer operator.equal | 3 elements, int64 | 484.8 | 162.9 | 2.98× faster |
| integer operator.multiply | 3 elements, int64 | 457.5 | 153.3 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,400.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 700.0 | 3.00× faster |
| integer operator.subtract | 3 elements, int64 | 471.3 | 155.6 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,600.0 | 5,150.0 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| argmin | 1,024 elements | 1,309.0 | 428.5 | 3.05× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,185.0 | 4,960.0 | 3.06× faster |
| Array method: prod | 3 elements | 704.5 | 230.0 | 3.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,105.0 | 360.0 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 4,100.0 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 680.0 | 3.07× faster |
| absolute | 3 elements | 401.8 | 130.6 | 3.08× faster |
| negative | 3 elements | 400.5 | 129.9 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| where | 1,024 elements | 2,220.0 | 719.6 | 3.09× faster |
| sqrt | 3 elements | 385.1 | 124.8 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,350.0 | 4,000.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,400.0 | 5,300.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,790.0 | 900.0 | 3.10× faster |
| integer subtract | 1,024 elements, int64 | 1,126.3 | 363.1 | 3.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 503.0 | 161.8 | 3.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector absolute value | pre-existing rows | 403.3 | 129.3 | 3.12× faster |
| 3D vector absolute value | pre-existing rows | 405.8 | 129.7 | 3.13× faster |
| reshape | 3 elements | 785.5 | 250.5 | 3.14× faster |
| integer positive | 3 elements, int64 | 393.1 | 124.9 | 3.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| abs | 3 elements | 403.6 | 126.9 | 3.18× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| integer add | 1,024 elements, int64 | 1,161.1 | 362.5 | 3.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,400.0 | 5,100.0 | 3.22× faster |
| bool | scalar 3 | 281.5 | 87.5 | 3.22× faster |
| Output reuse: not equal | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| unique: return counts | 512 elements | 13,875.0 | 4,310.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| integer operator.negative | 3 elements, int64 | 416.6 | 129.2 | 3.22× faster |
| bool | scalar 1,024 | 279.0 | 86.5 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 3,900.0 | 3.23× faster |
| sort | 3 elements, non-monotonic | 983.0 | 304.0 | 3.23× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,140.0 | 1,280.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 410.8 | 126.5 | 3.25× faster |
| copy | 1,024 elements | 935.5 | 288.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,300.0 | 3.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.0 | 4,400.0 | 3.26× faster |
| Arguments: index range | 512 × 3, float64 | 29,680.0 | 9,085.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,650.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,400.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,550.0 | 2,300.0 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 6,930.0 | 2,110.0 | 3.28× faster |
| integer operator.positive | 3 elements, int64 | 411.8 | 125.3 | 3.29× faster |
| random.rand | 3 elements | 633.0 | 192.5 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,850.0 | 4,200.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: less | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,900.0 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 415.6 | 125.5 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,520.0 | 760.0 | 3.32× faster |
| take | 1,024 elements | 4,505.5 | 1,358.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,700.0 | 3.32× faster |
| array equiv | 3 elements | 1,911.0 | 573.5 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,045.0 | 910.0 | 3.35× faster |
| frombuffer.offset | 3 elements | 556.0 | 166.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D vector unary plus | pre-existing rows | 421.3 | 125.6 | 3.35× faster |
| Array method: all | 1,024 elements | 2,543.1 | 757.8 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,630.0 | 1,080.0 | 3.36× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| frombuffer.offset | 1,024 elements | 557.5 | 165.5 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,220.0 | 950.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,995.0 | 880.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,850.0 | 3.41× faster |
| isclose | 1,024 elements | 20,030.0 | 5,852.5 | 3.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,350.0 | 3,600.0 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 414.7 | 120.8 | 3.43× faster |
| array equal | 3 elements | 1,536.0 | 447.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| integer operator.add | 1,024 elements, int64 | 1,148.4 | 333.7 | 3.44× faster |
| count nonzero | 1,024 elements | 1,029.5 | 299.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| Array method: min | 3 elements | 697.9 | 201.5 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 993.5 | 286.1 | 3.47× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,510.0 | 720.0 | 3.49× faster |
| eye | 32 × 32 | 1,649.0 | 472.5 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| fliplr | 3 elements | 461.0 | 131.5 | 3.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,425.0 | 690.0 | 3.51× faster |
| column stack | 3 elements | 2,043.0 | 580.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,750.0 | 3,900.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,025.8 | 290.1 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,001.8 | 282.6 | 3.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,211.7 | 341.3 | 3.55× faster |
| fliplr | 1,024 elements | 454.5 | 128.0 | 3.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,440.0 | 1,805.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,820.0 | 510.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Array method: sum | 1,024 elements | 967.3 | 270.3 | 3.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 995.8 | 277.7 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,026.6 | 286.2 | 3.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,610.0 | 1,840.0 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| moveaxis | 16 × 64 | 2,572.0 | 713.0 | 3.61× faster |
| linspace: dtype=bool | 512 samples | 8,015.0 | 2,220.0 | 3.61× faster |
| vstack | 1,024 elements | 3,006.0 | 832.0 | 3.61× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 358.0 | 99.0 | 3.62× faster |
| flatnonzero | 3 elements | 1,106.5 | 305.5 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Array method: max | 3 elements | 714.5 | 197.1 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 991.6 | 273.3 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,800.0 | 3.63× faster |
| diag | 32 elements | 1,643.5 | 452.0 | 3.64× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 220.0 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 8,475.0 | 2,330.0 | 3.64× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,650.0 | 3,200.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,029.6 | 282.5 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 969.3 | 265.7 | 3.65× faster |
| allclose | 1,024 elements | 22,096.5 | 6,054.0 | 3.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,820.0 | 2,690.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 996.9 | 272.8 | 3.65× faster |
| moveaxis | 1 × 3 | 2,568.0 | 702.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| divmod | 3 elements | 1,144.6 | 311.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,990.0 | 540.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,500.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,200.0 | 3.69× faster |
| 3D vector negation | pre-existing rows | 427.4 | 115.8 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,005.9 | 272.1 | 3.70× faster |
| Arguments: index range | 8 × 3, float64 | 2,440.0 | 660.0 | 3.70× faster |
| around | 1,024 elements | 1,630.5 | 440.0 | 3.71× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 580.0 | 3.71× faster |
| diag | 3 elements | 1,303.0 | 351.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,850.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,035.2 | 278.6 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 4,100.0 | 3.72× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,675.0 | 450.0 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,850.0 | 3.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 495.0 | 3.74× faster |
| 2D vector negation | pre-existing rows | 430.1 | 115.0 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,185.0 | 3,520.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 997.5 | 265.9 | 3.75× faster |
| linspace: retstep=True | 512 samples | 6,490.0 | 1,730.0 | 3.75× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,855.0 | 760.0 | 3.76× faster |
| Array method: any | 3 elements | 1,359.5 | 361.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,150.0 | 1,900.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,035.2 | 274.1 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,025.4 | 271.1 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| distance | 1,024 elements | 2,952.5 | 779.8 | 3.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 710.0 | 3.79× faster |
| amin | 1,024 elements | 1,583.1 | 416.7 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,048.3 | 275.7 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,850.0 | 3,900.0 | 3.81× faster |
| Array protocol: iter | 3 int64 elements | 611.8 | 160.4 | 3.81× faster |
| cumsum | 1,024 elements | 4,015.0 | 1,051.5 | 3.82× faster |
| diff | 3 elements | 2,107.0 | 551.5 | 3.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,110.0 | 1,860.0 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,034.2 | 270.0 | 3.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,565.0 | 930.0 | 3.83× faster |
| Output reuse: stack | 8 × 3, float64 | 3,010.0 | 785.0 | 3.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 650.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 350.0 | 3.86× faster |
| round | 1,024 elements | 1,600.0 | 414.5 | 3.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 920.0 | 3.87× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,950.0 | 760.0 | 3.88× faster |
| ptp | 1,024 elements | 2,925.0 | 753.5 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| int64 | scalar 1,024 | 330.0 | 85.0 | 3.88× faster |
| linspace: endpoint=False | 512 samples | 5,555.0 | 1,430.0 | 3.88× faster |
| intp | scalar 1,024 | 326.5 | 84.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,450.0 | 1,400.0 | 3.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,950.0 | 500.0 | 3.90× faster |
| cross | 1,024 × 3 | 27,460.0 | 7,035.0 | 3.90× faster |
| unique: return index | 512 elements | 16,465.0 | 4,215.0 | 3.91× faster |
| eye | 2 × 2 | 1,439.5 | 368.5 | 3.91× faster |
| int64 | scalar 3 | 335.0 | 85.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| intp | scalar 3 | 333.0 | 84.5 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,950.0 | 2,520.0 | 3.95× faster |
| stack | 1,024 elements | 3,323.7 | 839.3 | 3.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,215.0 | 1,820.0 | 3.96× faster |
| array equiv | 1,024 elements | 2,922.5 | 737.0 | 3.97× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,050.0 | 1,775.0 | 3.97× faster |
| identity | 2 × 2 | 1,678.5 | 421.5 | 3.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,470.0 | 620.0 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 250.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 772.9 | 192.5 | 4.02× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,480.0 | 1,860.0 | 4.02× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 4,870.0 | 1,210.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,700.0 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,850.0 | 1,700.0 | 4.03× faster |
| trace | 32 × 32 | 1,324.0 | 327.0 | 4.05× faster |
| amax | 1,024 elements | 1,600.1 | 394.9 | 4.05× faster |
| clip | 1,024 elements | 2,809.1 | 693.1 | 4.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,120.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,700.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| positive | 1,024 elements | 842.0 | 207.2 | 4.06× faster |
| vstack | 3 elements | 2,563.0 | 630.0 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,050.0 | 3,200.0 | 4.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,145.0 | 4.08× faster |
| Output reuse: take | 512 × 3, float64 | 6,290.0 | 1,540.0 | 4.08× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 280.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 785.3 | 191.0 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D vector addition | existing row, tuple as right operand | 775.9 | 188.1 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 891.5 | 215.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| trace | 1 × 3 | 1,256.5 | 300.5 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 1,050.0 | 4.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,805.0 | 2,565.0 | 4.21× faster |
| broadcast arrays | 1,024 elements | 1,525.0 | 362.0 | 4.21× faster |
| identity | 32 × 32 | 2,178.5 | 517.0 | 4.21× faster |
| ravel multi index | 3 elements | 1,133.5 | 269.0 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 795.5 | 188.7 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 772.7 | 183.1 | 4.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.0 | 440.0 | 4.23× faster |
| broadcast arrays | 3 elements | 1,530.5 | 362.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 823.3 | 194.7 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,000.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 3D vector addition | existing row, tuple as left operand | 813.8 | 191.5 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| rollaxis | 1 × 3 | 825.0 | 194.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 831.6 | 195.1 | 4.26× faster |
| take | 3 elements | 1,085.0 | 254.5 | 4.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| array equal | 1,024 elements | 2,485.5 | 582.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 781.0 | 182.8 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 5,000.0 | 4.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,885.0 | 440.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,700.0 | 4.30× faster |
| rollaxis | 16 × 64 | 832.5 | 193.5 | 4.30× faster |
| diff | 1,024 elements | 3,050.0 | 708.5 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 817.6 | 189.5 | 4.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,950.0 | 5,550.0 | 4.32× faster |
| Array protocol: contains | 1,024 int64 elements | 2,367.7 | 548.0 | 4.32× faster |
| isneginf | 1,024 elements | 2,642.0 | 610.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 777.5 | 178.3 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 1,500.0 | 4.37× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 5,950.0 | 4.37× faster |
| degrees | 1,024 elements | 2,063.5 | 471.4 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,800.0 | 4,750.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 816.3 | 186.4 | 4.38× faster |
| Arguments: take clip | 512 × 3, float64 | 6,285.0 | 1,435.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,735.0 | 1,080.0 | 4.38× faster |
| integer positive | 1,024 elements, int64 | 895.0 | 204.0 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 817.4 | 186.2 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 5,000.0 | 4.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,660.0 | 830.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,800.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 1,500.0 | 4.43× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 900.0 | 4.44× faster |
| ix  | 3 elements | 2,219.8 | 499.2 | 4.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 2,900.0 | 4.45× faster |
| Output reuse: sum | 512 × 3, float64 | 7,140.0 | 1,605.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 5,700.0 | 4.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 4,600.0 | 4.46× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,560.0 | 350.0 | 4.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,800.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,610.0 | 2,150.0 | 4.47× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,110.0 | 470.0 | 4.49× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 770.8 | 171.3 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 4,400.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 4,550.0 | 4.51× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 822.4 | 181.8 | 4.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,600.0 | 4.56× faster |
| rad2deg | 1,024 elements | 2,062.5 | 451.4 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| full | 3 elements | 883.0 | 193.0 | 4.58× faster |
| meshgrid | two 32-element vectors | 14,007.0 | 3,060.0 | 4.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,500.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,300.0 | 5,300.0 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 811.2 | 176.3 | 4.60× faster |
| integer true divide | 3 elements, int64 | 999.8 | 216.8 | 4.61× faster |
| integer divide | 3 elements, int64 | 990.3 | 214.3 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 550.0 | 4.64× faster |
| interp | 3 elements | 1,019.0 | 219.5 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,250.0 | 700.0 | 4.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,220.0 | 1,750.0 | 4.70× faster |
| expand dims | 3 elements | 1,646.5 | 350.5 | 4.70× faster |
| expand dims | 1,024 elements | 1,633.0 | 347.0 | 4.71× faster |
| full like | 3 elements | 1,201.0 | 255.0 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,500.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,600.0 | 4.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 5,200.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| right shift | 1,024 elements | 1,942.7 | 405.9 | 4.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,310.0 | 900.0 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,600.0 | 4,300.0 | 4.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,500.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| broadcast shapes | 1,024 elements | 1,421.5 | 294.0 | 4.84× faster |
| integer operator.positive | 1,024 elements, int64 | 946.6 | 195.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| vecdot | 3 elements | 857.5 | 176.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,100.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,440.5 | 296.0 | 4.87× faster |
| stack | 3 elements | 2,516.4 | 516.3 | 4.87× faster |
| determinant | 32 × 32 | 10,874.5 | 2,229.8 | 4.88× faster |
| left shift | 1,024 elements | 1,632.3 | 333.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| all | 1,024 elements | 3,421.5 | 696.5 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,400.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,500.0 | 4.93× faster |
| nonzero | 1,024 elements | 4,510.5 | 912.0 | 4.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,650.0 | 535.0 | 4.95× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 220.0 | 4.95× faster |
| full like | 1,024 elements | 1,500.5 | 302.5 | 4.96× faster |
| linalg.det | 32 × 32 | 11,167.0 | 2,248.5 | 4.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,530.0 | 710.0 | 4.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 670.0 | 4.99× faster |
| searchsorted | 1,024 elements | 15,450.5 | 3,092.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| outer | 1,024 elements | 16,606.0 | 3,307.0 | 5.02× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,015.0 | 400.0 | 5.04× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,180.0 | 630.0 | 5.05× faster |
| full | 1,024 elements | 1,222.5 | 241.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,870.0 | 1,550.0 | 5.08× faster |
| isposinf | 1,024 elements | 3,227.0 | 635.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: std | 512 × 3, float64 | 30,015.0 | 5,900.0 | 5.09× faster |
| Arguments: var correction | 512 × 3, float64 | 28,940.0 | 5,670.0 | 5.10× faster |
| flatnonzero | 1,024 elements | 5,085.5 | 994.5 | 5.11× faster |
| matmul | 3 elements | 941.1 | 183.2 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 650.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,300.0 | 4,500.0 | 5.18× faster |
| Output reuse: var | 512 × 3, float64 | 28,290.0 | 5,455.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,110.0 | 780.0 | 5.27× faster |
| interp.unordered | 3 elements | 1,060.0 | 200.5 | 5.29× faster |
| where | 3 elements | 952.2 | 179.8 | 5.30× faster |
| broadcast to | 1,024 elements | 2,591.5 | 488.0 | 5.31× faster |
| Array protocol: repr | 1,024 int64 elements | 33,019.5 | 6,210.1 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,050.0 | 5.33× faster |
| fabs | 1,024 elements | 2,513.0 | 471.0 | 5.34× faster |
| broadcast to | 3 elements | 2,616.5 | 488.5 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,400.0 | 5.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,495.0 | 11,995.0 | 5.38× faster |
| operator.left shift | 1,024 elements | 1,719.6 | 319.6 | 5.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,200.0 | 5,610.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| searchsorted | 3 elements | 1,121.0 | 207.5 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,035.6 | 191.5 | 5.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,830.0 | 1,800.0 | 5.46× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,940.0 | 3,280.0 | 5.47× faster |
| Arguments: std correction | 512 × 3, float64 | 30,090.0 | 5,500.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,540.0 | 460.0 | 5.52× faster |
| argmax | 3 elements | 986.5 | 178.5 | 5.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,325.0 | 5,295.0 | 5.54× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,655.0 | 5,345.0 | 5.55× faster |
| Output reuse: amax | 8 × 3, float64 | 2,115.0 | 380.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| operator.right shift | 1,024 elements | 2,108.6 | 377.0 | 5.59× faster |
| hstack | 1,024 elements | 2,518.7 | 450.2 | 5.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,420.0 | 790.0 | 5.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 520.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,350.0 | 1,310.0 | 5.61× faster |
| Output reuse: prod | 512 × 3, float64 | 6,470.0 | 1,150.0 | 5.63× faster |
| Array method: mean | 1,024 elements | 2,748.0 | 487.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 300.0 | 5.67× faster |
| integer operator.matmul | 3 elements, int64 | 926.6 | 163.3 | 5.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,100.0 | 5,290.0 | 5.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 4,000.0 | 700.0 | 5.71× faster |
| interp | 1,024 elements | 7,876.5 | 1,378.0 | 5.72× faster |
| repeat | 3 elements | 1,201.0 | 210.0 | 5.72× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 260.0 | 5.73× faster |
| argsort | 3 elements, non-monotonic | 1,242.0 | 216.0 | 5.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,190.0 | 380.0 | 5.76× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,750.0 | 650.0 | 5.77× faster |
| sum | 1,024 elements | 1,669.3 | 288.9 | 5.78× faster |
| 2D vector cross product | pre-existing rows | 475.7 | 82.2 | 5.79× faster |
| repeat | 1,024 elements | 7,134.5 | 1,231.5 | 5.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| argmin | 3 elements | 1,089.5 | 187.0 | 5.83× faster |
| Arguments: unique equal nan | 512 elements | 14,560.0 | 2,470.0 | 5.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,325.0 | 3,380.0 | 6.01× faster |
| array split | 1,024 elements | 7,256.5 | 1,205.0 | 6.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,180.0 | 11,895.0 | 6.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 730.0 | 6.07× faster |
| Array method: sum | 3 elements | 669.5 | 110.0 | 6.09× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 200.0 | 6.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,575.0 | 3,020.0 | 6.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,808.0 | 3,379.5 | 6.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,278.5 | 4,089.0 | 6.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,555.0 | 1,060.0 | 6.18× faster |
| around | 3 elements | 1,106.5 | 178.5 | 6.20× faster |
| std | 1,024 elements | 12,850.5 | 2,067.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,250.0 | 1,800.0 | 6.25× faster |
| array | 1,024 elements | 36,267.0 | 5,799.7 | 6.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,570.0 | 1,050.0 | 6.26× faster |
| meshgrid | two 3-element vectors | 12,312.5 | 1,955.0 | 6.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,635.0 | 1,990.0 | 6.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,950.0 | 11,480.0 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,550.0 | 400.0 | 6.38× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 205.0 | 6.39× faster |
| Output reuse: mean | 512 × 3, float64 | 10,485.0 | 1,620.0 | 6.47× faster |
| split | 3 elements | 7,642.0 | 1,177.0 | 6.49× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,190.0 | 490.0 | 6.51× faster |
| ones | 1,024 elements | 1,214.7 | 186.0 | 6.53× faster |
| split | 1,024 elements | 7,775.0 | 1,189.5 | 6.54× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| array split | 3 elements | 6,354.0 | 965.0 | 6.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,185.0 | 10,340.0 | 6.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,920.0 | 290.0 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,920.0 | 290.0 | 6.62× faster |
| Array method: any | 1,024 elements | 2,481.0 | 374.0 | 6.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,150.0 | 470.0 | 6.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,980.0 | 295.0 | 6.71× faster |
| Array method: all | 3 elements | 1,344.4 | 200.0 | 6.72× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| ravel multi index | 1,024 elements | 6,208.0 | 921.5 | 6.74× faster |
| radians | 1,024 elements | 2,053.6 | 304.4 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,000.0 | 3,700.0 | 6.76× faster |
| deg2rad | 1,024 elements | 2,054.0 | 303.7 | 6.76× faster |
| argwhere | 1,024 elements | 7,529.7 | 1,113.1 | 6.76× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,190.0 | 470.0 | 6.79× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,610.0 | 960.0 | 6.89× faster |
| nansum | 1,024 elements, finite/NaN | 9,576.0 | 1,387.0 | 6.90× faster |
| ix  | 1,024 elements | 3,562.4 | 514.4 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,850.0 | 700.0 | 6.93× faster |
| operator.matmul | 3 elements | 965.5 | 139.0 | 6.95× faster |
| Array method: mean | 3 elements | 2,316.0 | 333.0 | 6.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,955.0 | 280.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 210.0 | 7.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 200.0 | 7.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,680.0 | 4,500.0 | 7.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,620.0 | 360.0 | 7.28× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,500.0 | 4,100.0 | 7.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| prod | 3 elements | 1,283.0 | 169.5 | 7.57× faster |
| Arguments: unique options | 512 elements | 34,630.0 | 4,570.0 | 7.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,760.0 | 42,145.0 | 7.59× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,340.0 | 835.0 | 7.59× faster |
| ones like | 1,024 elements | 1,772.0 | 233.0 | 7.61× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,750.0 | 230.0 | 7.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,880.0 | 640.0 | 7.62× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,925.0 | 250.0 | 7.70× faster |
| Output reuse: all | 8 × 3, float64 | 2,080.0 | 270.0 | 7.70× faster |
| ones like | 3 elements | 1,406.5 | 182.5 | 7.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,245.0 | 420.0 | 7.73× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,150.0 | 275.0 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,900.0 | 1,900.0 | 7.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 430.0 | 7.86× faster |
| round | 3 elements | 1,104.5 | 139.7 | 7.91× faster |
| zeros like | 1,024 elements | 1,432.4 | 180.5 | 7.94× faster |
| inner | 3 elements | 1,017.5 | 127.0 | 8.01× faster |
| cumsum | 3 elements | 1,469.0 | 182.0 | 8.07× faster |
| any | 3 elements | 1,942.5 | 240.0 | 8.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,870.0 | 600.0 | 8.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,815.0 | 590.0 | 8.16× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,980.0 | 610.0 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| Output reuse: any | 8 × 3, float64 | 2,140.0 | 260.0 | 8.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,085.0 | 250.0 | 8.34× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,285.0 | 870.0 | 8.37× faster |
| Arguments: interp period | 8 elements | 11,130.0 | 1,320.0 | 8.43× faster |
| random.uniform | 3 elements | 2,007.5 | 238.0 | 8.43× faster |
| isneginf | 3 elements | 1,504.0 | 176.5 | 8.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,890.0 | 570.0 | 8.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,600.0 | 1,700.0 | 8.59× faster |
| indices | 2 × 2 | 2,887.5 | 335.5 | 8.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 190.0 | 8.79× faster |
| clip | 3 elements | 2,130.5 | 241.2 | 8.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 400.0 | 8.88× faster |
| zeros like | 3 elements | 1,121.8 | 125.1 | 8.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| ones | 3 elements | 984.0 | 109.3 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,415.0 | 600.0 | 9.03× faster |
| mean | 1,024 elements | 3,229.0 | 356.5 | 9.06× faster |
| interp.periodic | 3 elements | 10,568.5 | 1,165.5 | 9.07× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,725.0 | 190.0 | 9.08× faster |
| linspace | 1,024 elements | 6,686.3 | 735.0 | 9.10× faster |
| linspace: dtype=int64 | 8 samples | 6,960.0 | 760.0 | 9.16× faster |
| outer | 3 elements | 2,210.0 | 238.5 | 9.27× faster |
| unique: return index | 8 elements | 5,750.0 | 620.0 | 9.27× faster |
| dot | 3 elements | 766.1 | 82.4 | 9.30× faster |
| hstack | 3 elements | 1,775.9 | 189.8 | 9.36× faster |
| 2D vector dot product | pre-existing rows | 770.6 | 82.1 | 9.39× faster |
| 3D vector dot product | pre-existing rows | 779.4 | 82.6 | 9.44× faster |
| amin | 3 elements | 1,319.3 | 137.9 | 9.57× faster |
| ptp | 3 elements | 2,245.0 | 234.5 | 9.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amax | 3 elements | 1,332.8 | 137.3 | 9.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,240.0 | 230.0 | 9.74× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,530.0 | 560.0 | 9.88× faster |
| tile | 1,024 elements | 3,763.0 | 378.5 | 9.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| diagflat | 32 elements | 5,102.0 | 503.0 | 10.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| Output reuse: all | 512 × 3, float64 | 9,625.0 | 930.0 | 10.35× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,535.0 | 530.0 | 10.44× faster |
| sum | 3 elements | 1,356.3 | 129.8 | 10.45× faster |
| cumprod | 3 elements | 1,484.7 | 140.9 | 10.54× faster |
| diagflat | 3 elements | 4,494.0 | 425.0 | 10.57× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,240.0 | 210.0 | 10.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,510.0 | 510.0 | 10.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,350.0 | 310.0 | 10.81× faster |
| linspace: dtype=float64 | 8 samples | 6,270.0 | 580.0 | 10.81× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,360.0 | 310.0 | 10.84× faster |
| isposinf | 3 elements | 1,914.5 | 175.5 | 10.91× faster |
| linspace: dtype=bool | 8 samples | 6,580.0 | 600.0 | 10.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 1,500.0 | 11.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,365.0 | 1,930.0 | 11.07× faster |
| nansum | 3 elements, finite/NaN | 4,118.0 | 370.0 | 11.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,600.0 | 2,300.0 | 11.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,960.0 | 2,060.0 | 11.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,055.0 | 4,900.0 | 11.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,320.0 | 4,900.0 | 11.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,680.0 | 1,920.0 | 11.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,295.0 | 5,400.0 | 11.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,670.0 | 5,220.0 | 11.43× faster |
| squared length | 3 elements | 825.7 | 72.1 | 11.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,500.0 | 390.0 | 11.54× faster |
| unique: axis=0, return counts | 512 × 2 | 231,010.0 | 19,925.0 | 11.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,500.0 | 11.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,420.0 | 380.0 | 11.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,450.0 | 2,600.0 | 11.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,250.0 | 4,960.0 | 11.74× faster |
| 3D vector squared length | pre-existing rows | 846.5 | 71.3 | 11.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,165.0 | 4,870.0 | 11.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.0 | 1,200.0 | 11.96× faster |
| 2D vector squared length | pre-existing rows | 840.6 | 69.9 | 12.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,500.0 | 1,535.0 | 12.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,400.0 | 12.07× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,160.0 | 4,880.0 | 12.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,690.0 | 220.0 | 12.23× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,320.0 | 4,760.0 | 12.46× faster |
| unique: axis=0, return index | 512 × 2 | 245,140.0 | 19,430.0 | 12.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 1,100.0 | 12.64× faster |
| mean | 3 elements | 2,611.5 | 205.0 | 12.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,050.0 | 1,100.0 | 12.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| any | 1,024 elements | 3,207.0 | 241.5 | 13.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,750.0 | 1,400.0 | 13.39× faster |
| linspace: endpoint=False | 8 samples | 4,995.0 | 370.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,100.0 | 13.64× faster |
| unravel index | 1,024 elements | 15,114.0 | 1,094.0 | 13.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| linspace: retstep=True | 8 samples | 5,550.0 | 400.0 | 13.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| all | 3 elements | 2,046.8 | 140.8 | 14.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,785.0 | 260.0 | 14.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 298,445.0 | 20,310.0 | 14.69× faster |
| tile | 3 elements | 3,085.5 | 208.0 | 14.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,210.0 | 3,890.0 | 14.96× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,265.0 | 3,880.0 | 15.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,640.0 | 3,930.0 | 15.18× faster |
| Output reuse: mean | 8 × 3, float64 | 4,560.0 | 300.0 | 15.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 900.0 | 15.44× faster |
| 3D vector distance | pre-existing rows | 2,151.3 | 136.2 | 15.80× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,820.0 | 3,770.0 | 15.87× faster |
| distance | 3 elements | 2,181.6 | 137.2 | 15.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,640.0 | 3,510.0 | 16.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,080.0 | 190.0 | 16.21× faster |
| 2D vector distance | pre-existing rows | 2,170.7 | 133.7 | 16.24× faster |
| linalg.norm | 3 elements | 1,475.1 | 90.5 | 16.30× faster |
| determinant | 3 × 3 | 2,929.5 | 178.0 | 16.46× faster |
| 3D vector squared distance | pre-existing rows | 1,429.4 | 86.8 | 16.47× faster |
| Output reuse: var | 8 × 3, float64 | 11,240.0 | 680.0 | 16.53× faster |
| Output reuse: std | 8 × 3, float64 | 11,250.0 | 680.0 | 16.54× faster |
| squared distance | 3 elements | 1,429.0 | 86.0 | 16.62× faster |
| 2D vector squared distance | pre-existing rows | 1,420.0 | 85.4 | 16.63× faster |
| linalg.det | 3 × 3 | 2,981.5 | 178.6 | 16.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,780.0 | 1,000.0 | 16.78× faster |
| argwhere | 3 elements | 2,564.4 | 151.7 | 16.90× faster |
| roll | 1,024 elements | 8,588.0 | 506.5 | 16.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| random.randint | 3 elements | 4,968.5 | 290.0 | 17.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,700.0 | 210.0 | 17.62× faster |
| 3D vector length (norm) | pre-existing rows | 1,604.0 | 90.4 | 17.74× faster |
| 2D vector length (norm) | pre-existing rows | 1,577.7 | 88.9 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| nanmin | 3 elements, finite/NaN | 2,968.5 | 161.0 | 18.44× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,610.0 | 250.0 | 18.44× faster |
| roll | 3 elements | 7,750.5 | 412.5 | 18.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 800.0 | 18.94× faster |
| nanmax | 3 elements, finite/NaN | 2,909.5 | 150.0 | 19.40× faster |
| unique: return counts | 8 elements | 10,330.0 | 530.0 | 19.49× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,850.0 | 300.0 | 19.50× faster |
| Output reuse: any | 512 × 3, float64 | 9,080.0 | 465.0 | 19.53× faster |
| normalize | 3 elements | 2,490.8 | 123.2 | 20.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,400.0 | 700.0 | 20.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,620.0 | 2,760.0 | 20.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 700.0 | 21.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,000.0 | 650.0 | 21.54× faster |
| 3D vector normalization | pre-existing rows | 2,719.7 | 125.0 | 21.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,100.0 | 600.0 | 21.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 700.0 | 21.86× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,435.0 | 2,480.0 | 21.95× faster |
| 2D vector normalization | pre-existing rows | 2,718.0 | 123.6 | 21.99× faster |
| linspace | 3 elements | 5,393.0 | 243.3 | 22.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,920.0 | 850.0 | 22.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 550.0 | 22.45× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,390.0 | 480.0 | 23.73× faster |
| Arguments: unique equal nan | 8 elements | 10,520.0 | 440.0 | 23.91× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,550.0 | 600.0 | 24.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 500.0 | 25.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,680.0 | 460.0 | 25.39× faster |
| Arguments: var correction | 8 × 3, float64 | 11,210.0 | 440.0 | 25.48× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,125.0 | 430.0 | 25.87× faster |
| Array protocol: contains | 3 int64 elements | 1,778.0 | 68.6 | 25.92× faster |
| Arguments: unique options | 8 elements | 19,960.0 | 770.0 | 25.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,915.0 | 440.0 | 27.08× faster |
| Arguments: std correction | 8 × 3, float64 | 11,855.0 | 420.0 | 28.23× faster |
| unique | 3 elements | 7,900.0 | 272.8 | 28.96× faster |
| std | 3 elements | 10,581.0 | 304.5 | 34.75× faster |
| isclose | 3 elements | 15,640.5 | 420.5 | 37.20× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 121,630.0 | 2,770.0 | 43.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,575.0 | 950.0 | 47.97× faster |
| unique: axis=0, return index | 8 × 2 | 33,535.0 | 640.0 | 52.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,685.0 | 940.0 | 54.98× faster |
| unique: axis=0, return counts | 8 × 2 | 40,770.0 | 680.0 | 59.96× faster |
| allclose | 3 elements | 18,032.5 | 269.5 | 66.91× faster |
| 3D vector cross product | pre-existing rows | 17,555.0 | 133.4 | 131.60× faster |
| cross | 3 elements | 17,819.5 | 133.0 | 133.98× faster |
| Array protocol: repr | 3 int64 elements | 22,185.5 | 105.9 | 209.49× faster |
| coplanar | 4 points | 23,224.5 | 70.5 | 329.43× faster |
| coplanar | 1,024 points | 1,534,635.0 | 1,940.5 | 790.85× faster |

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
