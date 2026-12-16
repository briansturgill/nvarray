# nvarray full benchmark (amd64, windows)

**2026-12-15 19:20 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1974/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,105.0 | 11,665.0 | 1.15× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,480.0 | 1,660.0 | 1.12× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 4,000.0 | 1.08× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,145.0 | 19,260.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 4,300.0 | 1.05× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,740.0 | 10,080.0 | 1.03× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.0 | 9,500.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 95.5 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,700.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 92.0 | 94.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 95.0 | 1.03× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,415.0 | 22,910.0 | 1.02× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,270.0 | 8,410.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,510.0 | 27,880.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,950.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,745.0 | 7,830.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.9 | 53.1 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 19,792.5 | 19,867.0 | 1.00× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,261.5 | 7,266.0 | 1.00× slower |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 16,900.0 | same speed |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 710.0 | same speed |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 940.0 | same speed |
| divmod | 1,024 elements | 14,284.0 | 14,165.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,245.0 | 73,585.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.0 | 52.4 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 26,870.0 | 26,545.0 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,060.0 | 7,945.0 | 1.01× faster |
| arcsin | 1,024 elements | 7,105.0 | 7,003.5 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 9,050.0 | 1.02× faster |
| log2 | 1,024 elements | 8,987.5 | 8,816.0 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,195.0 | 3,130.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,900.0 | 1.03× faster |
| log10 | 1,024 elements | 5,935.0 | 5,783.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 100.7 | 98.1 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 17,500.0 | 1.03× faster |
| exp | 1,024 elements | 5,546.5 | 5,386.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,140.0 | 8,840.0 | 1.03× faster |
| sin out | 512 elements | 2,900.0 | 2,800.0 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,485.0 | 12,010.0 | 1.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,785.0 | 73,820.0 | 1.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 3,700.0 | 1.04× faster |
| arctan | 1,024 elements | 6,215.0 | 5,961.5 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,670.0 | 13,110.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 335.2 | 320.7 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,330.0 | 8,890.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 239.3 | 228.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| pow | 1,024 elements | 17,964.0 | 17,102.5 | 1.05× faster |
| power | 1,024 elements | 17,964.0 | 17,102.5 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 9,100.0 | 1.05× faster |
| expm1 | 1,024 elements | 6,526.0 | 6,122.0 | 1.07× faster |
| log1p | 1,024 elements | 7,741.5 | 7,256.5 | 1.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 3,700.0 | 1.07× faster |
| not equal | 1,024 elements | 723.7 | 674.7 | 1.07× faster |
| integer divmod | 1,024 elements, int64 | 9,088.6 | 8,467.4 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,450.0 | 8,800.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,887.0 | 12,896.0 | 1.08× faster |
| less | 1,024 elements | 735.9 | 682.2 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,198.6 | 8,526.9 | 1.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,980.0 | 18,490.0 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,100.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,550.0 | 8,800.0 | 1.09× faster |
| less equal | 1,024 elements | 725.8 | 668.7 | 1.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,500.0 | 1.09× faster |
| Output reuse: cos | 512 × 3, float64 | 4,640.0 | 4,270.0 | 1.09× faster |
| arccos | 1,024 elements | 6,626.3 | 6,077.6 | 1.09× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,300.0 | 1.09× faster |
| tan | 1,024 elements | 6,256.1 | 5,721.6 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 6,545.0 | 5,970.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 3,600.0 | 1.10× faster |
| hypot | 1,024 elements | 5,356.0 | 4,865.6 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 8,900.0 | 1.10× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 860.0 | 1.10× faster |
| Array method: tolist | 3 elements | 138.4 | 125.1 | 1.11× faster |
| logical not | 1,024 elements | 1,209.9 | 1,093.4 | 1.11× faster |
| log | 1,024 elements | 5,867.0 | 5,300.5 | 1.11× faster |
| greater equal | 1,024 elements | 734.2 | 663.1 | 1.11× faster |
| Output reuse: log | 512 × 3, float64 | 8,405.0 | 7,590.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| greater | 1,024 elements | 736.2 | 662.2 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,050.0 | 73,700.0 | 1.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,145.0 | 73,600.0 | 1.12× faster |
| bincount | 1,024 elements | 1,613.0 | 1,445.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,528.0 | 80,668.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,950.0 | 8,800.0 | 1.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,800.0 | 1.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 810.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,136.0 | 15,045.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,067.0 | 67,533.0 | 1.14× faster |
| cos | 1,024 elements | 4,417.9 | 3,865.4 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 840.0 | 1.15× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,590.0 | 6,520.0 | 1.16× faster |
| integer equal | 1,024 elements, int64 | 811.5 | 693.3 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,799.5 | 59,572.0 | 1.17× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 810.0 | 1.17× faster |
| equal | 1,024 elements | 789.7 | 670.9 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,710.7 | 2,299.9 | 1.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 780.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,800.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 3,500.0 | 1.19× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 4,800.0 | 1.19× faster |
| sin | 1,024 elements | 4,276.6 | 3,596.3 | 1.19× faster |
| sinh | 1,024 elements | 9,063.5 | 7,616.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,678.5 | 46,758.5 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 3,400.0 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 4,900.0 | 4,110.0 | 1.19× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 560.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| integer not equal | 1,024 elements, int64 | 797.4 | 663.8 | 1.20× faster |
| Array method: transpose | 3 elements | 248.5 | 206.5 | 1.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,125.0 | 19,875.0 | 1.21× faster |
| random.uniform | 1,024 elements | 9,090.0 | 7,467.5 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.5 | 176.5 | 1.22× faster |
| interp | 1,024 elements | 7,919.0 | 6,467.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,400.0 | 1.23× faster |
| vecdot | 1,024 elements | 980.5 | 797.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| integer greater equal | 1,024 elements, int64 | 821.0 | 664.9 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,400.0 | 1.24× faster |
| integer less equal | 1,024 elements, int64 | 821.4 | 663.9 | 1.24× faster |
| logical and | 1,024 elements | 1,590.4 | 1,284.8 | 1.24× faster |
| integer greater | 1,024 elements, int64 | 821.8 | 662.7 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 515.0 | 1.24× faster |
| integer less | 1,024 elements, int64 | 823.0 | 661.6 | 1.24× faster |
| isfinite | 1,024 elements | 1,039.5 | 835.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,850.0 | 8,650.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 256.0 | 203.5 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,700.0 | 1.27× faster |
| floor divide | 1,024 elements | 15,051.0 | 11,742.5 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,360.0 | 11,170.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 630.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,260.0 | 1.29× faster |
| Output reuse: rint | 512 × 3, float64 | 900.0 | 700.0 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 873.2 | 676.8 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,405.0 | 11,155.0 | 1.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,280.0 | 4,860.0 | 1.29× faster |
| integer floor divide | 1,024 elements, int64 | 8,585.9 | 6,636.5 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,300.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,800.0 | 17,500.0 | 1.30× faster |
| Output reuse: invert | 512 × 3, int64 | 1,160.0 | 890.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.0 | 132.0 | 1.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,745.0 | 5,145.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.0 | 17,100.0 | 1.31× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 11,800.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.0 | 16,950.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,100.0 | 17,550.0 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 7,200.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,850.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,400.0 | 12,300.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 1,065.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 7,100.0 | 1.34× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,840.0 | 2,120.0 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,650.0 | 16,900.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,200.0 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,200.0 | 1.34× faster |
| integer operator.equal | 1,024 elements, int64 | 867.1 | 644.2 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.0 | 17,300.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 16,700.0 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 12,600.0 | 1.35× faster |
| operator.floordiv | 1,024 elements | 8,100.8 | 6,000.3 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,500.0 | 16,650.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 865.0 | 640.0 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,360.0 | 1,740.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,600.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,300.0 | 1.36× faster |
| fmin | 1,024 elements | 908.0 | 665.5 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 600.0 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| rint | 1,024 elements | 781.5 | 567.5 | 1.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,750.0 | 1,270.0 | 1.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 11,800.0 | 1.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| Output reuse: sign | 512 × 3, float64 | 1,750.0 | 1,265.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,205.0 | 870.0 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 899.8 | 645.9 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 906.2 | 650.4 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 7,150.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| minimum | 1,024 elements | 841.1 | 600.3 | 1.40× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,800.0 | 12,700.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 3,600.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 7,200.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 7,200.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 7,250.0 | 1.41× faster |
| maximum | 1,024 elements | 836.4 | 594.2 | 1.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,775.0 | 2,680.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,427.0 | 2,428.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,320.0 | 3,060.0 | 1.41× faster |
| fmax | 1,024 elements | 922.5 | 653.0 | 1.41× faster |
| integer operator.less | 1,024 elements, int64 | 898.2 | 632.4 | 1.42× faster |
| log2 | 3 elements | 432.0 | 304.0 | 1.42× faster |
| fmin.different | 1,024 elements | 876.5 | 615.5 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 1,100.0 | 1.43× faster |
| float64 | scalar 1,024 | 133.5 | 93.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,500.0 | 1.43× faster |
| copysign | 1,024 elements | 2,859.5 | 2,000.5 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 6,700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,600.0 | 1.43× faster |
| float64 | scalar 3 | 133.5 | 93.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 390.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 217.2 | 151.1 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,610.0 | 1,120.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 6,800.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,655.0 | 4,600.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,800.0 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,625.0 | 1,120.0 | 1.45× faster |
| count nonzero | 1,024 elements | 1,030.0 | 708.5 | 1.45× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,050.0 | 11,700.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 3,250.0 | 1.46× faster |
| true divide | 1,024 elements | 1,026.8 | 699.8 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.0 | 3,100.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,400.0 | 1.47× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 340.0 | 1.47× faster |
| divide | 1,024 elements | 1,031.5 | 700.5 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,900.0 | 1.47× faster |
| iterable | 1,024 elements | 128.0 | 86.5 | 1.48× faster |
| integer operator.greater | 1,024 elements, int64 | 950.8 | 641.8 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,850.0 | 12,700.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,300.0 | 1.48× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,390.0 | 18,440.0 | 1.49× faster |
| iterable | 3 elements | 128.0 | 86.0 | 1.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,815.0 | 1,890.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 12,200.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 13,900.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,685.0 | 3,130.0 | 1.50× faster |
| power | 3 elements | 477.7 | 319.1 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 4,200.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| pow | 3 elements | 476.2 | 316.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,150.0 | 12,700.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,450.0 | 12,200.0 | 1.51× faster |
| Output reuse: round | 512 × 3, float64 | 1,710.0 | 1,130.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,900.0 | 1.52× faster |
| random.seed | seed value | 1,404.0 | 923.5 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 4,400.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,800.0 | 1.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 11,300.0 | 1.53× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,850.0 | 4,470.0 | 1.53× faster |
| sqrt | 1,024 elements | 1,191.9 | 777.7 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 13,300.0 | 1.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,900.0 | 17,500.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,900.0 | 1.54× faster |
| right shift | 1,024 elements | 2,028.7 | 1,318.0 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,700.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| random.randint | 1,024 elements | 12,328.0 | 7,992.5 | 1.54× faster |
| integer negative | 1,024 elements, int64 | 737.4 | 477.7 | 1.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,100.0 | 13,650.0 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,500.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,050.0 | 3,900.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,450.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 4,500.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,600.0 | 1.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,105.0 | 19,330.0 | 1.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 820.0 | 1.56× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,940.0 | 1,880.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 510.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 820.7 | 521.9 | 1.57× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 810.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,650.0 | 13,700.0 | 1.58× faster |
| fromiter | 1,024 elements | 17,893.0 | 11,317.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 1,440.0 | 910.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,000.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| remainder | 3 elements | 465.4 | 292.8 | 1.59× faster |
| round.decimals | 1,024 elements | 4,120.0 | 2,589.5 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 12,300.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,700.0 | 1.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,150.0 | 2,600.0 | 1.60× faster |
| integer operator.negative | 1,024 elements, int64 | 741.0 | 464.1 | 1.60× faster |
| Array method: ravel | 1,024 elements | 147.7 | 92.4 | 1.60× faster |
| Arguments: fromiter count | 512 Python integers | 8,955.0 | 5,600.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,350.0 | 12,700.0 | 1.60× faster |
| Array method: reshape | 3 elements | 218.0 | 135.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| atleast 1d | 3 elements | 301.5 | 187.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| trunc | 1,024 elements | 760.0 | 471.5 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 842.8 | 522.2 | 1.61× faster |
| atleast 1d | 1,024 elements | 301.0 | 186.5 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| around.decimals | 1,024 elements | 4,148.0 | 2,567.0 | 1.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 11,500.0 | 1.62× faster |
| multiply | 3 elements | 423.1 | 261.3 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 6,000.0 | 3,700.0 | 1.62× faster |
| Array method: prod | 1,024 elements | 1,822.0 | 1,118.5 | 1.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 11,400.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,400.0 | 13,700.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Array method: ravel | 3 elements | 150.6 | 91.8 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 249.0 | 151.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,450.0 | 3,300.0 | 1.65× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,805.0 | 16,220.0 | 1.65× faster |
| subtract | 3 elements | 420.2 | 254.0 | 1.65× faster |
| mod | 3 elements | 464.7 | 280.8 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,000.0 | 10,850.0 | 1.66× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 440.0 | 1.66× faster |
| Output reuse: degrees | 8 × 3, float64 | 415.0 | 250.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,750.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 254.5 | 152.0 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,250.0 | 3,725.0 | 1.68× faster |
| logical xor | 1,024 elements | 2,144.5 | 1,277.5 | 1.68× faster |
| add | 3 elements | 425.5 | 253.3 | 1.68× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 815.0 | 1.68× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,100.0 | 1.68× faster |
| bitwise or | 1,024 elements | 1,131.3 | 670.8 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,600.0 | 13,400.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| arange | 1,024 elements | 821.6 | 486.2 | 1.69× faster |
| operator.right shift | 1,024 elements | 2,063.1 | 1,216.1 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 15,200.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 4,150.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,146.9 | 674.6 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 14,400.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 13,400.0 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,950.0 | 15,800.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,350.0 | 13,100.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,400.0 | 1.71× faster |
| ceil | 1,024 elements | 757.3 | 442.4 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,150.0 | 15,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.0 | 15,200.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 15,200.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 15,300.0 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,750.0 | 15,500.0 | 1.73× faster |
| nvarray | 3 elements | 186.8 | 107.9 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,400.0 | 1.74× faster |
| logical or | 1,024 elements | 1,558.4 | 897.9 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 12,900.0 | 1.74× faster |
| frombuffer | 3 elements | 269.0 | 154.5 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,750.0 | 1.75× faster |
| zeros | 3 elements | 186.7 | 106.9 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| integer true divide | 1,024 elements, int64 | 2,583.6 | 1,474.1 | 1.75× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,250.0 | 14,400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,150.0 | 13,200.0 | 1.75× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,320.0 | 750.0 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 1,100.0 | 1.77× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| flip | 1,024 elements | 489.0 | 275.5 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| zeros | 1,024 elements | 328.4 | 184.7 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 13,100.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,109.4 | 3,993.3 | 1.78× faster |
| floor | 1,024 elements | 789.8 | 443.3 | 1.78× faster |
| negative | 1,024 elements | 711.6 | 399.1 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,095.8 | 614.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,500.0 | 12,600.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| squeeze | 1 × 16 × 64 | 363.5 | 203.5 | 1.79× faster |
| where(condition): 1d | 8 elements | 420.0 | 235.0 | 1.79× faster |
| empty | 3 elements | 188.3 | 105.3 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,261.8 | 2,381.7 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,099.1 | 613.9 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,400.0 | 1.79× faster |
| in-place floor divide | 1,024 elements | 2,150.0 | 1,200.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 12,600.0 | 1.79× faster |
| frombuffer | 1,024 elements | 274.0 | 152.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 4,450.0 | 1.80× faster |
| flip | 3 elements | 489.0 | 272.0 | 1.80× faster |
| floor divide | 3 elements | 464.7 | 258.3 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 3,600.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,700.0 | 1.81× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,062.7 | 585.7 | 1.81× faster |
| isinf | 1,024 elements | 1,031.5 | 568.0 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 600.0 | 1.82× faster |
| fabs | 3 elements | 424.5 | 233.5 | 1.82× faster |
| Output reuse: stack | 512 × 3, float64 | 7,630.0 | 4,190.0 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 450.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 10,700.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 10,600.0 | 1.83× faster |
| var | 1,024 elements | 11,917.5 | 6,506.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 2,671.9 | 1,452.7 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 10,900.0 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 4,400.0 | 1.84× faster |
| Output reuse: square | 8 × 3, float64 | 405.0 | 220.0 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,870.0 | 15,075.0 | 1.85× faster |
| copysign | 3 elements | 447.0 | 241.5 | 1.85× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 900.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| fmin | 3 elements | 470.0 | 253.0 | 1.86× faster |
| divide | 3 elements | 413.9 | 222.4 | 1.86× faster |
| sign | 1,024 elements | 1,594.1 | 855.9 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,200.0 | 1.86× faster |
| normalize | 1,024 elements | 3,211.0 | 1,722.5 | 1.86× faster |
| unique | 1,024 elements | 14,074.5 | 7,533.3 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,305.0 | 7,100.0 | 1.87× faster |
| empty like | 3 elements | 334.5 | 178.5 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,300.0 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| trunc | 3 elements | 420.5 | 223.5 | 1.88× faster |
| add | 1,024 elements | 817.3 | 433.7 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,500.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,750.0 | 1.89× faster |
| multiply | 1,024 elements | 844.8 | 447.7 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| square | 3 elements | 435.5 | 230.5 | 1.89× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,720.0 | 910.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,750.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| abs | 1,024 elements | 744.9 | 393.4 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,755.0 | 15,180.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 950.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| true divide | 3 elements | 416.8 | 219.1 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,487.5 | 27,047.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| absolute | 1,024 elements | 745.9 | 391.6 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 420.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,640.9 | 860.3 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| subtract | 1,024 elements | 823.7 | 431.2 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 2,161.9 | 1,128.6 | 1.92× faster |
| diagonal | 32 × 32 | 687.5 | 358.5 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,410.0 | 6,990.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,700.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,156.3 | 1,123.2 | 1.92× faster |
| Arguments: take clip | 8 × 3, float64 | 1,230.0 | 640.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,000.0 | 1.93× faster |
| fmax | 3 elements | 476.5 | 247.5 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,758.4 | 1,427.4 | 1.93× faster |
| size | 3 elements | 244.5 | 126.5 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| ndim | 1,024 elements | 214.0 | 110.5 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| isscalar | 3 elements | 652.0 | 336.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,300.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,150.0 | 1.94× faster |
| Array protocol: unpickle | 3 int64 elements | 3,860.5 | 1,987.6 | 1.94× faster |
| remainder | 1,024 elements | 14,282.0 | 7,351.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,650.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 4,000.0 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 1,000.0 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 3,090.0 | 1,580.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 535.0 | 1.96× faster |
| arcsinh | 3 elements | 475.5 | 242.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,950.0 | 1,500.0 | 1.97× faster |
| isscalar | 1,024 elements | 640.5 | 325.5 | 1.97× faster |
| diagonal | 1 × 3 | 703.5 | 357.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,070.0 | 11,665.0 | 1.98× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,020.0 | 515.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 5,200.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,350.0 | 2,700.0 | 1.98× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,550.0 | 2,800.0 | 1.98× faster |
| nvarray | 1,024 elements | 331.2 | 166.6 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,350.0 | 5,200.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 473.1 | 236.9 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 850.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,260.0 | 630.0 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,730.0 | 14,315.0 | 2.01× faster |
| Array method: max | 1,024 elements | 980.5 | 488.5 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 475.6 | 236.2 | 2.01× faster |
| concatenate | 3 elements | 799.5 | 396.5 | 2.02× faster |
| integer mod | 1,024 elements, int64 | 7,989.7 | 3,955.7 | 2.02× faster |
| mod | 1,024 elements | 14,891.5 | 7,370.0 | 2.02× faster |
| Array method: min | 1,024 elements | 937.7 | 464.0 | 2.02× faster |
| integer remainder | 1,024 elements, int64 | 7,949.6 | 3,932.3 | 2.02× faster |
| bitwise and | 1,024 elements | 1,124.7 | 556.0 | 2.02× faster |
| left shift | 1,024 elements | 1,631.7 | 805.1 | 2.03× faster |
| empty | 1,024 elements | 236.4 | 116.6 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,800.0 | 13,700.0 | 2.03× faster |
| 3D vector addition | pre-existing rows | 478.1 | 235.6 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 484.9 | 237.8 | 2.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,041.1 | 3,942.6 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 479.7 | 235.0 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,300.6 | 1,125.2 | 2.04× faster |
| 2D vector addition | pre-existing rows | 479.7 | 234.4 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| rint | 3 elements | 415.0 | 202.5 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| arcsin | 3 elements | 441.0 | 215.0 | 2.05× faster |
| var | 3 elements | 10,104.0 | 4,925.0 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,605.0 | 2,725.0 | 2.06× faster |
| fromiter | 3 elements | 691.5 | 336.0 | 2.06× faster |
| Array method: flatten | 3 elements | 276.5 | 134.2 | 2.06× faster |
| bitwise xor | 1,024 elements | 1,147.2 | 556.4 | 2.06× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,300.0 | 2,570.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| square | 1,024 elements | 803.5 | 387.5 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,950.0 | 1,900.0 | 2.08× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,020.0 | 490.0 | 2.08× faster |
| fmin.different | 3 elements | 429.0 | 206.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sinh | 3 elements | 452.0 | 216.5 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,650.0 | 13,700.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 950.0 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 625.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,850.0 | 12,800.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| expm1 | 3 elements | 445.5 | 212.0 | 2.10× faster |
| logical xor | 3 elements | 427.9 | 203.2 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 460.0 | 2.11× faster |
| isnan | 1,024 elements | 1,010.5 | 479.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 600.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,450.0 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 490.0 | 2.12× faster |
| rad2deg | 3 elements | 379.2 | 178.6 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,430.0 | 1,140.0 | 2.13× faster |
| arctan | 3 elements | 445.5 | 209.0 | 2.13× faster |
| degrees | 3 elements | 388.0 | 181.9 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,148.2 | 536.9 | 2.14× faster |
| log1p | 3 elements | 408.5 | 191.0 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 463.0 | 216.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,950.0 | 1,840.0 | 2.15× faster |
| logical or | 3 elements | 432.1 | 200.5 | 2.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,180.0 | 1,475.0 | 2.16× faster |
| operator.left shift | 1,024 elements | 1,715.7 | 795.8 | 2.16× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| array | 3 elements | 400.4 | 185.1 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 451.8 | 208.5 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 6,061.0 | 2,794.9 | 2.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 880.0 | 2.17× faster |
| exp | 3 elements | 424.5 | 195.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| concatenate | 1,024 elements | 1,320.0 | 607.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,850.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| matmul | 1,024 elements | 1,053.6 | 483.7 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,525.0 | 700.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,500.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 1,136.3 | 519.3 | 2.19× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,510.0 | 690.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,650.0 | 2.19× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,640.0 | 1,205.0 | 2.19× faster |
| prod | 1,024 elements | 2,576.0 | 1,175.0 | 2.19× faster |
| size | 1,024 elements | 283.0 | 129.0 | 2.19× faster |
| Array method: copy | 3 elements | 279.1 | 127.1 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,950.0 | 8,600.0 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 595.0 | 270.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| log10 | 3 elements | 425.0 | 192.5 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| in-place mod | 1,024 elements | 8,650.0 | 3,900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,100.0 | 8,600.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| atleast 2d | 3 elements | 616.5 | 277.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 613.5 | 275.5 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 650.0 | 2.23× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,475.0 | 660.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| bitwise invert | 1,024 elements | 1,059.0 | 473.7 | 2.24× faster |
| invert | 1,024 elements | 1,059.0 | 473.4 | 2.24× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,480.0 | 660.0 | 2.24× faster |
| integer less equal | 3 elements, int64 | 426.5 | 190.0 | 2.24× faster |
| radians | 3 elements | 388.7 | 173.1 | 2.25× faster |
| Array method: astype | 1,024 elements | 1,013.1 | 450.9 | 2.25× faster |
| deg2rad | 3 elements | 389.2 | 173.1 | 2.25× faster |
| argmax | 1,024 elements | 1,264.0 | 562.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| array equal | 1,024 elements | 2,275.0 | 1,011.0 | 2.25× faster |
| log | 3 elements | 431.0 | 191.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,550.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 11,600.0 | 2.26× faster |
| integer not equal | 3 elements, int64 | 423.0 | 187.2 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| integer equal | 3 elements, int64 | 434.1 | 191.8 | 2.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,030.0 | 14,120.0 | 2.27× faster |
| sqrt out | 8 elements | 420.0 | 185.0 | 2.27× faster |
| integer less | 3 elements, int64 | 426.3 | 187.7 | 2.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,090.0 | 2,240.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 220.0 | 2.27× faster |
| cumprod | 1,024 elements | 5,049.2 | 2,220.6 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 180.0 | 2.28× faster |
| left shift | 3 elements | 420.8 | 184.6 | 2.28× faster |
| integer greater | 3 elements, int64 | 427.7 | 187.4 | 2.28× faster |
| integer greater equal | 3 elements, int64 | 430.5 | 188.6 | 2.28× faster |
| bitwise not | 1,024 elements | 1,085.3 | 475.2 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| arctan2 | 3 elements | 462.0 | 201.8 | 2.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,820.0 | 1,230.0 | 2.29× faster |
| integer remainder | 3 elements, int64 | 435.5 | 189.9 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| equal | 3 elements | 445.6 | 194.0 | 2.30× faster |
| isnan | 3 elements | 452.5 | 197.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,650.0 | 2.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,730.0 | 750.0 | 2.31× faster |
| less | 3 elements | 436.8 | 189.3 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 650.0 | 2.31× faster |
| less equal | 3 elements | 439.9 | 190.6 | 2.31× faster |
| integer pow | 3 elements, int64 | 416.9 | 180.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,000.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| bitwise xor | 3 elements | 418.8 | 180.7 | 2.32× faster |
| integer power | 3 elements, int64 | 422.1 | 182.1 | 2.32× faster |
| isfinite | 3 elements | 443.5 | 191.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 8,000.0 | 2.33× faster |
| squeeze | 1 × 3 | 460.5 | 198.0 | 2.33× faster |
| greater equal | 3 elements | 441.0 | 189.5 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 11,600.0 | 2.33× faster |
| array equiv | 1,024 elements | 2,405.0 | 1,032.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,050.0 | 11,600.0 | 2.33× faster |
| bitwise and | 3 elements | 422.0 | 180.9 | 2.33× faster |
| right shift | 3 elements | 437.0 | 187.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer add | 3 elements, int64 | 419.3 | 179.4 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 469.8 | 201.0 | 2.34× faster |
| greater | 3 elements | 442.0 | 188.9 | 2.34× faster |
| operator.xor | 1,024 elements | 1,255.9 | 535.7 | 2.34× faster |
| integer multiply | 3 elements, int64 | 418.9 | 178.5 | 2.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,740.0 | 740.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| isinf | 3 elements | 442.5 | 188.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,950.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,950.0 | 11,000.0 | 2.36× faster |
| integer subtract | 3 elements, int64 | 418.2 | 177.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: bincount weights | 8 elements | 640.0 | 270.0 | 2.37× faster |
| signbit | 1,024 elements | 1,018.5 | 429.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,850.0 | 11,300.0 | 2.38× faster |
| bitwise or | 3 elements | 431.6 | 181.3 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 11,000.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,700.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,400.0 | 5,200.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,350.0 | 11,050.0 | 2.38× faster |
| not equal | 3 elements | 448.3 | 187.9 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer operator.invert | 1,024 elements, int64 | 1,070.8 | 448.0 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 472.3 | 197.6 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,750.0 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| integer mod | 3 elements, int64 | 447.3 | 186.1 | 2.40× faster |
| Array method: astype | 3 elements | 371.4 | 154.4 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| signbit | 3 elements | 452.0 | 186.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| column stack | 1,024 elements | 3,562.5 | 1,464.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,227.4 | 504.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,050.0 | 2.44× faster |
| dot | 1,024 elements | 896.3 | 366.8 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| minimum | 3 elements | 438.2 | 179.2 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,150.0 | 2,100.0 | 2.45× faster |
| maximum | 3 elements | 438.0 | 178.3 | 2.46× faster |
| logical and | 3 elements | 430.6 | 175.1 | 2.46× faster |
| bincount | 3 elements | 497.0 | 202.0 | 2.46× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 650.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| floor | 3 elements | 398.4 | 161.3 | 2.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 1,800.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,300.0 | 2.48× faster |
| ceil | 3 elements | 400.3 | 161.5 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,020.0 | 2,020.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,750.0 | 1,900.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 320.0 | 2.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,150.0 | 22,000.0 | 2.51× faster |
| hypot | 3 elements | 435.4 | 172.7 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,800.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: amin | 512 × 3, float64 | 16,470.0 | 6,485.0 | 2.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 310.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,062.0 | 12,504.0 | 2.56× faster |
| Output reuse: amax | 512 × 3, float64 | 16,435.0 | 6,395.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| arange | 3 elements | 470.6 | 182.9 | 2.57× faster |
| operator.divmod | 3 elements | 1,148.3 | 446.1 | 2.57× faster |
| around.decimals | 3 elements | 2,646.0 | 1,027.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| integer divmod | 3 elements, int64 | 1,087.2 | 421.4 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,760.0 | 1,455.0 | 2.58× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,140.0 | 1,600.0 | 2.59× faster |
| round.decimals | 3 elements | 2,737.0 | 1,057.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 450.5 | 174.0 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 400.0 | 2.60× faster |
| nanmax | 1,024 elements, finite/NaN | 3,338.0 | 1,281.0 | 2.61× faster |
| interp.unordered | 1,024 elements | 37,837.5 | 14,503.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,450.0 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 4,900.0 | 2.61× faster |
| Array method: flatten | 1,024 elements | 529.2 | 201.7 | 2.62× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 400.0 | 2.62× faster |
| operator.floordiv | 3 elements | 495.5 | 188.2 | 2.63× faster |
| copy | 3 elements | 554.5 | 210.5 | 2.63× faster |
| Array method: copy | 1,024 elements | 531.8 | 201.7 | 2.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,800.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| arccos | 3 elements | 404.2 | 153.1 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| nanmin | 1,024 elements, finite/NaN | 3,369.0 | 1,264.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| invert | 3 elements | 392.8 | 146.7 | 2.68× faster |
| integer positive | 3 elements, int64 | 382.5 | 142.8 | 2.68× faster |
| nonzero | 1,024 elements | 4,629.0 | 1,727.5 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 473.7 | 176.6 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| Array protocol: iter | 1,024 int64 elements | 32,254.0 | 12,011.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 4,800.0 | 2.69× faster |
| transpose | 1 × 3 | 406.5 | 151.0 | 2.69× faster |
| result type | 3 elements | 215.7 | 80.1 | 2.69× faster |
| tan | 3 elements | 395.2 | 146.7 | 2.69× faster |
| where(condition): 2d | 512 × 2 | 6,520.0 | 2,420.0 | 2.69× faster |
| shape | 1,024 elements | 231.0 | 85.5 | 2.70× faster |
| result type | 1,024 elements | 216.6 | 80.1 | 2.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 380.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| positive | 3 elements | 394.8 | 145.4 | 2.72× faster |
| sin | 3 elements | 391.2 | 144.0 | 2.72× faster |
| bitwise not | 3 elements | 389.1 | 143.2 | 2.72× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| squared length | 1,024 elements | 978.8 | 358.6 | 2.73× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 60,100.0 | 22,000.0 | 2.73× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| transpose | 16 × 64 | 413.0 | 151.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| nonzero | 3 elements | 595.5 | 217.5 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 430.0 | 2.74× faster |
| count nonzero | 3 elements | 313.0 | 114.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| bitwise invert | 3 elements | 394.4 | 143.3 | 2.75× faster |
| integer operator.bitwise or | 3 elements, int64 | 476.5 | 172.7 | 2.76× faster |
| squared distance | 1,024 elements | 2,105.0 | 762.9 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| integer negative | 3 elements, int64 | 393.2 | 142.4 | 2.76× faster |
| cos | 3 elements | 393.0 | 142.3 | 2.76× faster |
| operator.matmul | 1,024 elements | 1,136.5 | 410.5 | 2.77× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 220.0 | 2.77× faster |
| flatnonzero | 1,024 elements | 5,035.0 | 1,814.0 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 483.3 | 174.1 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 21,175.0 | 7,615.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,300.0 | 2.78× faster |
| operator.right shift | 3 elements | 475.4 | 170.8 | 2.78× faster |
| operator.left shift | 3 elements | 473.5 | 170.1 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 469.6 | 167.9 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 479.7 | 171.3 | 2.80× faster |
| unravel index | 3 elements | 907.0 | 323.5 | 2.80× faster |
| inner | 1,024 elements | 1,119.0 | 399.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 472.6 | 168.4 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,600.0 | 2.81× faster |
| sign | 3 elements | 409.3 | 145.7 | 2.81× faster |
| integer abs | 3 elements, int64 | 386.3 | 137.3 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 486.0 | 172.6 | 2.82× faster |
| ndim | 3 elements | 308.5 | 109.5 | 2.82× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| operator.xor | 3 elements | 474.9 | 168.3 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,300.0 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 474.3 | 167.8 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 473.0 | 167.3 | 2.83× faster |
| shape | 3 elements | 242.0 | 85.5 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| logical not | 3 elements | 396.5 | 139.9 | 2.83× faster |
| integer absolute | 3 elements, int64 | 389.0 | 137.2 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| reshape | 1,024 elements | 721.0 | 253.5 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 475.9 | 167.3 | 2.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 2,000.0 | 2.85× faster |
| integer maximum | 3 elements, int64 | 430.2 | 150.6 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,900.0 | 4,500.0 | 2.87× faster |
| integer minimum | 3 elements, int64 | 432.4 | 150.8 | 2.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 2,300.0 | 2.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,150.0 | 400.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,413.8 | 490.4 | 2.88× faster |
| empty like | 1,024 elements | 498.5 | 172.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| where | 1,024 elements | 2,164.5 | 741.7 | 2.92× faster |
| integer operator.add | 3 elements, int64 | 463.9 | 158.5 | 2.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| integer operator.subtract | 3 elements, int64 | 470.5 | 159.9 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,000.0 | 4,400.0 | 2.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,670.0 | 900.0 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 474.0 | 159.6 | 2.97× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,150.0 | 5,400.0 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 5,100.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.0 | 360.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,950.0 | 5,300.0 | 3.01× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,500.0 | 3.03× faster |
| sqrt | 3 elements | 385.4 | 127.0 | 3.03× faster |
| reshape | 3 elements | 727.0 | 239.5 | 3.04× faster |
| negative | 3 elements | 409.3 | 134.7 | 3.04× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,435.0 | 800.0 | 3.04× faster |
| abs | 3 elements | 409.6 | 133.1 | 3.08× faster |
| Array protocol: contains | 1,024 int64 elements | 2,428.1 | 788.0 | 3.08× faster |
| absolute | 3 elements | 410.0 | 133.0 | 3.08× faster |
| 2D vector absolute value | pre-existing rows | 413.7 | 133.8 | 3.09× faster |
| isneginf | 1,024 elements | 2,732.5 | 883.5 | 3.09× faster |
| Array method: prod | 3 elements | 682.5 | 220.5 | 3.10× faster |
| 3D vector absolute value | pre-existing rows | 413.8 | 133.3 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| argmin | 1,024 elements | 1,340.0 | 428.5 | 3.13× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,450.0 | 3.14× faster |
| round | 1,024 elements | 1,582.3 | 503.4 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,800.0 | 3.19× faster |
| around | 1,024 elements | 1,679.5 | 526.0 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 411.6 | 128.7 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| indices | 32 × 32 | 4,223.0 | 1,316.5 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 418.4 | 129.9 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 6,900.0 | 2,140.0 | 3.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 350.0 | 3.23× faster |
| integer add | 1,024 elements, int64 | 1,157.9 | 357.6 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,540.0 | 2,940.0 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 407.1 | 125.3 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| integer subtract | 1,024 elements, int64 | 1,158.6 | 356.4 | 3.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,580.0 | 1,100.0 | 3.25× faster |
| 2D vector unary plus | pre-existing rows | 422.0 | 129.5 | 3.26× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,380.0 | 2,260.0 | 3.27× faster |
| take | 1,024 elements | 4,466.5 | 1,366.5 | 3.27× faster |
| copy | 1,024 elements | 891.5 | 272.5 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,800.0 | 3.29× faster |
| bool | scalar 1,024 | 286.5 | 87.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 985.5 | 298.5 | 3.30× faster |
| integer operator.absolute | 3 elements, int64 | 400.2 | 121.2 | 3.30× faster |
| 3D vector unary plus | pre-existing rows | 426.2 | 129.0 | 3.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 940.0 | 3.31× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 305.0 | 3.31× faster |
| Array method: all | 1,024 elements | 2,523.7 | 761.9 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,925.0 | 880.0 | 3.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,965.0 | 4,500.0 | 3.33× faster |
| frombuffer.offset | 3 elements | 566.0 | 170.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place power | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 640.0 | 3.34× faster |
| frombuffer.offset | 1,024 elements | 567.0 | 169.5 | 3.35× faster |
| unique: return counts | 512 elements | 14,365.0 | 4,290.0 | 3.35× faster |
| bool | scalar 3 | 286.0 | 85.0 | 3.36× faster |
| Arguments: index range | 512 × 3, float64 | 30,170.0 | 8,940.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,700.0 | 3.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,595.0 | 1,060.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 285.0 | 3.40× faster |
| isclose | 1,024 elements | 20,129.0 | 5,902.0 | 3.41× faster |
| random.rand | 3 elements | 689.5 | 202.0 | 3.41× faster |
| array equiv | 3 elements | 1,886.0 | 551.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,750.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 3,700.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,100.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| array equal | 3 elements | 1,602.0 | 465.0 | 3.45× faster |
| Array method: min | 3 elements | 689.0 | 199.8 | 3.45× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,188.9 | 344.7 | 3.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,580.0 | 1,905.0 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,600.0 | 3.47× faster |
| diag | 3 elements | 1,324.5 | 381.5 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 4,000.0 | 3.48× faster |
| flatnonzero | 3 elements | 1,081.5 | 311.0 | 3.48× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.5 | 107.5 | 3.48× faster |
| column stack | 3 elements | 2,344.5 | 671.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 4,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Array method: max | 3 elements | 722.5 | 206.4 | 3.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,720.0 | 490.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,650.0 | 3,600.0 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 8,655.0 | 2,460.0 | 3.52× faster |
| vstack | 1,024 elements | 3,281.0 | 932.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 4,000.0 | 3.52× faster |
| linspace: dtype=bool | 512 samples | 8,110.0 | 2,300.0 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,450.0 | 3,800.0 | 3.54× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| fliplr | 1,024 elements | 430.0 | 121.0 | 3.55× faster |
| integer operator.add | 1,024 elements, int64 | 1,224.2 | 344.3 | 3.56× faster |
| eye | 32 × 32 | 1,694.5 | 476.5 | 3.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 340.0 | 3.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,155.0 | 605.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| Array method: sum | 1,024 elements | 986.6 | 276.3 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,475.0 | 690.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 3,700.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: take clip | 512 × 3, float64 | 6,300.0 | 1,750.0 | 3.60× faster |
| linspace: retstep=True | 512 samples | 6,450.0 | 1,790.0 | 3.60× faster |
| fliplr | 3 elements | 429.5 | 119.0 | 3.61× faster |
| moveaxis | 16 × 64 | 2,433.0 | 672.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: clip | 8 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| cumsum | 1,024 elements | 4,295.5 | 1,182.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,600.0 | 3.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,550.0 | 700.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,100.0 | 3.66× faster |
| 3D vector negation | pre-existing rows | 436.3 | 119.2 | 3.66× faster |
| vstack | 3 elements | 2,413.0 | 659.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,550.0 | 3,700.0 | 3.66× faster |
| diag | 32 elements | 1,670.0 | 455.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,300.0 | 3.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,205.0 | 3.68× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,060.0 | 560.0 | 3.68× faster |
| 2D vector negation | pre-existing rows | 440.1 | 119.1 | 3.70× faster |
| divmod | 3 elements | 1,141.6 | 308.6 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 5,525.0 | 1,490.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,014.1 | 273.1 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,650.0 | 1,250.0 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,570.0 | 690.0 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 4,000.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,300.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,100.0 | 3.73× faster |
| Arguments: index range | 8 × 3, float64 | 2,320.0 | 620.0 | 3.74× faster |
| isposinf | 1,024 elements | 3,327.5 | 889.0 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,016.0 | 271.4 | 3.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,520.0 | 940.0 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,043.8 | 278.6 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 994.3 | 264.8 | 3.75× faster |
| moveaxis | 1 × 3 | 2,463.5 | 655.0 | 3.76× faster |
| distance | 1,024 elements | 2,968.9 | 788.1 | 3.77× faster |
| ptp | 1,024 elements | 3,066.0 | 813.5 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,950.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,645.0 | 700.0 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,010.9 | 267.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,300.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,021.9 | 269.6 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 611.7 | 160.9 | 3.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,395.0 | 1,680.0 | 3.81× faster |
| Array method: any | 3 elements | 1,399.5 | 367.5 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,470.0 | 1,960.0 | 3.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.0 | 950.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,025.7 | 268.2 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,056.0 | 276.1 | 3.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,240.0 | 845.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,200.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 999.2 | 259.2 | 3.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,620.0 | 420.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,054.1 | 273.1 | 3.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,053.4 | 272.4 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,650.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,050.0 | 3,100.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,057.4 | 271.8 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 3,700.0 | 3.89× faster |
| diff | 3 elements | 2,158.0 | 554.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.9 | 266.6 | 3.90× faster |
| unique: return index | 512 elements | 16,620.0 | 4,250.0 | 3.91× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,760.0 | 450.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,054.6 | 269.6 | 3.91× faster |
| Output reuse: take | 512 × 3, float64 | 6,030.0 | 1,540.0 | 3.92× faster |
| int64 | scalar 1,024 | 333.0 | 85.0 | 3.92× faster |
| amax | 1,024 elements | 1,626.0 | 415.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,150.0 | 3,600.0 | 3.93× faster |
| determinant | 32 × 32 | 10,815.5 | 2,749.2 | 3.93× faster |
| allclose | 1,024 elements | 22,780.0 | 5,777.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,046.5 | 265.2 | 3.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,165.0 | 3.95× faster |
| eye | 2 × 2 | 1,442.5 | 365.0 | 3.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,750.0 | 1,200.0 | 3.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,300.0 | 3.96× faster |
| int64 | scalar 3 | 334.0 | 84.0 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,097.2 | 275.8 | 3.98× faster |
| intp | scalar 3 | 336.5 | 84.5 | 3.98× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,830.0 | 710.0 | 3.99× faster |
| intp | scalar 1,024 | 335.5 | 84.0 | 3.99× faster |
| trace | 32 × 32 | 1,291.5 | 323.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,120.0 | 280.0 | 4.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 195.0 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,945.0 | 3,485.0 | 4.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,890.0 | 720.0 | 4.01× faster |
| linalg.det | 32 × 32 | 11,032.0 | 2,746.1 | 4.02× faster |
| amin | 1,024 elements | 1,615.6 | 401.5 | 4.02× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,485.0 | 1,860.0 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 878.9 | 215.7 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 3,600.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 320.0 | 4.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| broadcast arrays | 1,024 elements | 1,418.5 | 346.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| positive | 1,024 elements | 891.0 | 214.3 | 4.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,550.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| clip | 1,024 elements | 2,920.2 | 696.6 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| identity | 2 × 2 | 1,705.0 | 403.0 | 4.23× faster |
| trace | 1 × 3 | 1,264.0 | 298.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 6,100.0 | 4.26× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,710.0 | 870.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 768.7 | 179.7 | 4.28× faster |
| ravel multi index | 3 elements | 1,143.0 | 267.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| stack | 1,024 elements | 3,554.4 | 828.7 | 4.29× faster |
| identity | 32 × 32 | 2,227.5 | 518.5 | 4.30× faster |
| diff | 1,024 elements | 3,070.5 | 714.5 | 4.30× faster |
| rollaxis | 16 × 64 | 793.0 | 184.5 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 777.4 | 180.8 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| Output reuse: stack | 8 × 3, float64 | 2,930.0 | 680.0 | 4.31× faster |
| ix  | 1,024 elements | 2,186.4 | 507.3 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 819.5 | 189.8 | 4.32× faster |
| take | 3 elements | 1,079.5 | 250.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 5,000.0 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 774.7 | 179.3 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 782.8 | 181.1 | 4.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 804.6 | 186.0 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as left operand | 783.7 | 181.1 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 819.3 | 187.7 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 1,500.0 | 4.37× faster |
| cross | 1,024 × 3 | 27,568.5 | 6,312.9 | 4.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 811.5 | 185.7 | 4.37× faster |
| rad2deg | 1,024 elements | 2,061.1 | 470.5 | 4.38× faster |
| rollaxis | 1 × 3 | 802.0 | 183.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 810.4 | 184.9 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 819.5 | 186.6 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 805.2 | 182.7 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.1 | 173.9 | 4.41× faster |
| broadcast arrays | 3 elements | 1,515.5 | 343.5 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 530.0 | 4.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,505.0 | 340.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| integer positive | 1,024 elements, int64 | 925.5 | 208.9 | 4.43× faster |
| all | 1,024 elements | 3,299.3 | 743.3 | 4.44× faster |
| 2D vector addition | existing row, tuple as left operand | 794.8 | 178.8 | 4.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 830.0 | 186.7 | 4.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,205.0 | 1,620.0 | 4.45× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,830.0 | 410.0 | 4.46× faster |
| ix  | 3 elements | 2,202.8 | 492.7 | 4.47× faster |
| Output reuse: sum | 512 × 3, float64 | 7,805.0 | 1,745.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,800.0 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,400.0 | 5,000.0 | 4.48× faster |
| degrees | 1,024 elements | 2,152.8 | 479.8 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,350.0 | 300.0 | 4.50× faster |
| 2D vector subtraction | existing row, tuple as right operand | 821.9 | 182.5 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,600.0 | 4.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,850.0 | 5,050.0 | 4.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,450.0 | 2,750.0 | 4.53× faster |
| full like | 3 elements | 1,168.5 | 258.0 | 4.53× faster |
| integer divide | 3 elements, int64 | 995.1 | 219.6 | 4.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 5,050.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,600.0 | 4.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 4,950.0 | 4.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,850.0 | 5,000.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| expand dims | 3 elements | 1,511.5 | 330.5 | 4.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,690.0 | 1,680.0 | 4.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,700.0 | 4,300.0 | 4.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 2,700.0 | 4.63× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 570.0 | 4.63× faster |
| expand dims | 1,024 elements | 1,535.5 | 331.5 | 4.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 5,300.0 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 5,600.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,500.0 | 320.0 | 4.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,200.0 | 4,300.0 | 4.70× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,665.0 | 2,055.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,065.0 | 1,710.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| full | 3 elements | 917.0 | 192.5 | 4.76× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,280.0 | 2,360.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 510.0 | 4.80× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,565.0 | 1,990.0 | 4.81× faster |
| integer true divide | 3 elements, int64 | 1,009.1 | 209.2 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 410.0 | 4.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,300.0 | 4,800.0 | 4.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 350.0 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,800.0 | 4,900.0 | 4.86× faster |
| meshgrid | two 32-element vectors | 14,240.0 | 2,931.0 | 4.86× faster |
| interp.unordered | 3 elements | 974.0 | 199.5 | 4.88× faster |
| vecdot | 3 elements | 866.0 | 176.5 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,700.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,600.0 | 4,800.0 | 4.92× faster |
| where | 3 elements | 935.2 | 189.8 | 4.93× faster |
| broadcast shapes | 1,024 elements | 1,392.5 | 282.5 | 4.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,200.0 | 4,700.0 | 4.94× faster |
| matmul | 3 elements | 918.8 | 185.2 | 4.96× faster |
| interp | 3 elements | 1,054.5 | 212.0 | 4.97× faster |
| full | 1,024 elements | 1,214.0 | 243.5 | 4.99× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,490.0 | 700.0 | 4.99× faster |
| broadcast shapes | 3 elements | 1,398.5 | 280.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| full like | 1,024 elements | 1,504.5 | 300.5 | 5.01× faster |
| searchsorted | 1,024 elements | 15,574.5 | 3,080.5 | 5.06× faster |
| outer | 1,024 elements | 16,741.0 | 3,295.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,305.0 | 650.0 | 5.08× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,140.0 | 420.0 | 5.10× faster |
| broadcast to | 1,024 elements | 2,419.0 | 474.0 | 5.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,830.0 | 5,825.0 | 5.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,900.0 | 5,830.0 | 5.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,500.0 | 1,460.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 4,600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,400.0 | 5.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,370.0 | 650.0 | 5.18× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,595.0 | 500.0 | 5.19× faster |
| Arguments: std correction | 512 × 3, float64 | 29,510.0 | 5,685.0 | 5.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,435.0 | 660.0 | 5.20× faster |
| broadcast to | 3 elements | 2,365.0 | 453.5 | 5.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,140.0 | 410.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| in-place bitwise and | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| in-place right shift | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: unique equal nan | 512 elements | 13,785.0 | 2,620.0 | 5.26× faster |
| Output reuse: std | 512 × 3, float64 | 31,435.0 | 5,970.0 | 5.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,910.0 | 5,465.0 | 5.29× faster |
| Arguments: var correction | 512 × 3, float64 | 28,835.0 | 5,425.0 | 5.32× faster |
| integer operator.positive | 1,024 elements, int64 | 960.8 | 180.7 | 5.32× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,940.0 | 5,440.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| Array method: mean | 1,024 elements | 2,894.5 | 541.0 | 5.35× faster |
| fabs | 1,024 elements | 2,699.0 | 504.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| stack | 3 elements | 2,750.3 | 509.3 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| repeat | 1,024 elements | 6,949.5 | 1,282.0 | 5.42× faster |
| integer operator.true divide | 3 elements, int64 | 1,062.1 | 195.4 | 5.44× faster |
| Array protocol: repr | 1,024 int64 elements | 34,288.0 | 6,303.1 | 5.44× faster |
| Output reuse: var | 512 × 3, float64 | 30,230.0 | 5,555.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| searchsorted | 3 elements | 1,121.5 | 203.5 | 5.51× faster |
| hstack | 1,024 elements | 2,474.6 | 443.9 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,030.0 | 1,790.0 | 5.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 760.0 | 5.63× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,070.0 | 190.0 | 5.63× faster |
| argmax | 3 elements | 1,059.0 | 188.0 | 5.63× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,500.0 | 620.0 | 5.65× faster |
| integer operator.matmul | 3 elements, int64 | 925.2 | 163.4 | 5.66× faster |
| argmin | 3 elements | 1,032.0 | 181.5 | 5.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,985.0 | 520.0 | 5.74× faster |
| repeat | 3 elements | 1,121.0 | 195.0 | 5.75× faster |
| sum | 1,024 elements | 1,700.5 | 294.6 | 5.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D vector cross product | pre-existing rows | 489.7 | 84.2 | 5.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,240.0 | 1,070.0 | 5.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| Array method: sum | 3 elements | 662.8 | 112.5 | 5.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 740.0 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 1,252.0 | 211.5 | 5.92× faster |
| array | 1,024 elements | 36,329.0 | 6,116.6 | 5.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,705.0 | 790.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 260.0 | 6.00× faster |
| Output reuse: prod | 512 × 3, float64 | 6,865.0 | 1,140.0 | 6.02× faster |
| zeros like: dtype=bool | 8 elements | 1,280.0 | 210.0 | 6.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,400.0 | 1,050.0 | 6.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,745.0 | 12,075.0 | 6.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,470.0 | 730.0 | 6.12× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,295.0 | 3,310.0 | 6.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,000.0 | 3,900.0 | 6.15× faster |
| around | 3 elements | 1,124.0 | 180.0 | 6.24× faster |
| Array method: any | 1,024 elements | 2,353.0 | 376.5 | 6.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,675.0 | 11,925.0 | 6.26× faster |
| split | 3 elements | 6,985.5 | 1,109.5 | 6.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,610.0 | 10,330.0 | 6.35× faster |
| array split | 1,024 elements | 7,474.0 | 1,174.0 | 6.37× faster |
| meshgrid | two 3-element vectors | 12,696.5 | 1,978.5 | 6.42× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| radians | 1,024 elements | 2,063.6 | 320.9 | 6.43× faster |
| deg2rad | 1,024 elements | 2,051.2 | 318.8 | 6.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,700.0 | 6.47× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 330.0 | 6.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,200.0 | 4,000.0 | 6.55× faster |
| split | 1,024 elements | 8,028.5 | 1,224.0 | 6.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,405.0 | 10,580.0 | 6.56× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 200.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| Output reuse: amin | 8 × 3, float64 | 2,125.0 | 320.0 | 6.64× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,572.5 | 3,848.5 | 6.64× faster |
| array split | 3 elements | 6,469.5 | 972.0 | 6.66× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,800.0 | 1,020.0 | 6.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.0 | 460.0 | 6.67× faster |
| Array method: all | 3 elements | 1,334.6 | 198.2 | 6.73× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,300.0 | 3,010.0 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: mean | 512 × 3, float64 | 11,190.0 | 1,650.0 | 6.78× faster |
| ravel multi index | 1,024 elements | 6,188.0 | 908.0 | 6.81× faster |
| zeros like: dtype=int | 8 elements | 1,305.0 | 190.0 | 6.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,160.0 | 460.0 | 6.87× faster |
| argwhere | 1,024 elements | 7,639.8 | 1,108.7 | 6.89× faster |
| zeros like: dtype=int | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,575.0 | 1,965.0 | 6.91× faster |
| nansum | 1,024 elements, finite/NaN | 10,636.5 | 1,536.5 | 6.92× faster |
| operator.matmul | 3 elements | 968.0 | 139.5 | 6.94× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 210.0 | 6.95× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,260.0 | 460.0 | 7.09× faster |
| Array method: mean | 3 elements | 2,499.0 | 349.0 | 7.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 260.0 | 7.19× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,155.0 | 4,745.0 | 7.20× faster |
| ones | 1,024 elements | 1,339.1 | 185.4 | 7.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,415.5 | 193.5 | 7.32× faster |
| std | 1,024 elements | 12,876.5 | 1,758.0 | 7.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,445.0 | 470.0 | 7.33× faster |
| Arguments: unique options | 512 elements | 33,935.0 | 4,590.0 | 7.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,590.0 | 350.0 | 7.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,930.0 | 260.0 | 7.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,320.0 | 850.0 | 7.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,010.0 | 670.0 | 7.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 316,210.0 | 41,870.0 | 7.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,900.0 | 2,100.0 | 7.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,900.0 | 250.0 | 7.60× faster |
| ones like | 1,024 elements | 1,839.0 | 239.5 | 7.68× faster |
| prod | 3 elements | 1,394.0 | 181.5 | 7.68× faster |
| zeros like | 1,024 elements | 1,413.5 | 184.0 | 7.68× faster |
| Output reuse: sum | 8 × 3, float64 | 2,005.0 | 260.0 | 7.71× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,167.5 | 2,742.5 | 7.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,990.0 | 640.0 | 7.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 180.0 | 7.83× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,805.0 | 230.0 | 7.85× faster |
| round | 3 elements | 1,110.9 | 140.7 | 7.90× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,490.0 | 940.0 | 7.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,000.0 | 2,000.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,160.0 | 270.0 | 8.00× faster |
| random.uniform | 3 elements | 2,127.5 | 264.0 | 8.06× faster |
| cumsum | 3 elements | 1,624.0 | 200.0 | 8.12× faster |
| inner | 3 elements | 1,027.5 | 126.0 | 8.15× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,310.0 | 405.0 | 8.17× faster |
| Arguments: interp period | 8 elements | 11,130.0 | 1,360.0 | 8.18× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,815.0 | 580.0 | 8.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| isneginf | 3 elements | 1,533.5 | 184.0 | 8.33× faster |
| indices | 2 × 2 | 2,876.5 | 343.5 | 8.37× faster |
| ones | 3 elements | 1,008.4 | 120.2 | 8.39× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,160.0 | 600.0 | 8.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,725.0 | 200.0 | 8.62× faster |
| mean | 1,024 elements | 3,366.0 | 389.0 | 8.65× faster |
| outer | 3 elements | 2,025.0 | 234.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 190.0 | 8.79× faster |
| Output reuse: all | 8 × 3, float64 | 2,120.0 | 240.0 | 8.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,490.0 | 620.0 | 8.85× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 240.0 | 8.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,090.0 | 570.0 | 8.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| zeros like | 3 elements | 1,125.7 | 124.9 | 9.01× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| clip | 3 elements | 2,179.2 | 238.8 | 9.13× faster |
| any | 3 elements | 2,180.5 | 237.5 | 9.18× faster |
| hstack | 3 elements | 1,762.8 | 191.3 | 9.21× faster |
| dot | 3 elements | 759.9 | 82.4 | 9.22× faster |
| 3D vector dot product | pre-existing rows | 766.4 | 82.7 | 9.27× faster |
| linspace | 1,024 elements | 6,778.2 | 729.8 | 9.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,800.0 | 190.0 | 9.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| Output reuse: any | 8 × 3, float64 | 2,200.0 | 230.0 | 9.57× faster |
| amin | 3 elements | 1,314.1 | 137.3 | 9.57× faster |
| linspace: dtype=int64 | 8 samples | 7,140.0 | 740.0 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| diagflat | 32 elements | 5,124.5 | 530.0 | 9.67× faster |
| ptp | 3 elements | 2,505.5 | 258.0 | 9.71× faster |
| unique: return index | 8 elements | 5,925.0 | 610.0 | 9.71× faster |
| amax | 3 elements | 1,324.8 | 135.8 | 9.76× faster |
| 2D vector dot product | pre-existing rows | 802.8 | 82.2 | 9.77× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,690.0 | 580.0 | 9.81× faster |
| interp.periodic | 3 elements | 11,968.5 | 1,218.0 | 9.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,700.0 | 1,900.0 | 9.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,540.0 | 2,185.0 | 9.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,700.0 | 9.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,900.0 | 1,900.0 | 9.95× faster |
| tile | 1,024 elements | 3,521.5 | 354.0 | 9.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,150.0 | 1,700.0 | 10.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,050.0 | 400.0 | 10.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,675.0 | 550.0 | 10.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| cumprod | 3 elements | 1,490.0 | 143.3 | 10.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,955.0 | 2,110.0 | 10.41× faster |
| sum | 3 elements | 1,350.1 | 129.6 | 10.42× faster |
| diagflat | 3 elements | 4,469.0 | 425.5 | 10.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,115.0 | 200.0 | 10.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,335.0 | 1,965.0 | 10.86× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,235.0 | 5,145.0 | 10.93× faster |
| isposinf | 3 elements | 1,971.0 | 180.0 | 10.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,305.0 | 210.0 | 10.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,495.0 | 5,130.0 | 11.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,730.0 | 520.0 | 11.02× faster |
| linspace: dtype=float64 | 8 samples | 6,305.0 | 570.0 | 11.06× faster |
| Output reuse: all | 512 × 3, float64 | 10,350.0 | 930.0 | 11.13× faster |
| unique: axis=0, return counts | 512 × 2 | 235,110.0 | 20,710.0 | 11.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,960.0 | 5,240.0 | 11.44× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,150.0 | 5,370.0 | 11.57× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,265.0 | 5,180.0 | 11.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,165.0 | 5,110.0 | 11.77× faster |
| squared length | 3 elements | 844.9 | 71.7 | 11.78× faster |
| 3D vector squared length | pre-existing rows | 849.2 | 71.9 | 11.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,015.0 | 5,015.0 | 11.97× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,400.0 | 2,200.0 | 12.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,385.0 | 5,020.0 | 12.03× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,650.0 | 220.0 | 12.05× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,585.0 | 380.0 | 12.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,730.0 | 390.0 | 12.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,300.0 | 2,000.0 | 12.15× faster |
| unique: axis=0, return index | 512 × 2 | 253,875.0 | 20,750.0 | 12.23× faster |
| 2D vector squared length | pre-existing rows | 868.6 | 70.8 | 12.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,530.0 | 1,500.0 | 12.35× faster |
| linspace: dtype=bool | 8 samples | 6,575.0 | 530.0 | 12.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,355.0 | 270.0 | 12.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,370.0 | 270.0 | 12.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| nansum | 3 elements, finite/NaN | 4,522.0 | 353.0 | 12.81× faster |
| mean | 3 elements | 2,839.5 | 218.0 | 13.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 1,000.0 | 13.10× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 268,375.0 | 20,400.0 | 13.16× faster |
| linspace: endpoint=False | 8 samples | 5,050.0 | 380.0 | 13.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| unravel index | 1,024 elements | 15,257.0 | 1,124.5 | 13.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 1,000.0 | 13.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| linspace: retstep=True | 8 samples | 5,720.0 | 400.0 | 14.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,200.0 | 1,100.0 | 14.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,000.0 | 4,065.0 | 14.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,700.0 | 250.0 | 14.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.0 | 1,000.0 | 14.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,080.0 | 4,000.0 | 15.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,050.0 | 1,000.0 | 15.05× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,630.0 | 3,935.0 | 15.41× faster |
| all | 3 elements | 2,222.8 | 142.6 | 15.59× faster |
| tile | 3 elements | 3,027.5 | 194.0 | 15.61× faster |
| distance | 3 elements | 2,207.7 | 141.2 | 15.64× faster |
| linalg.norm | 3 elements | 1,466.6 | 93.4 | 15.70× faster |
| determinant | 3 × 3 | 2,930.4 | 186.6 | 15.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,105.0 | 3,820.0 | 16.00× faster |
| any | 1,024 elements | 3,801.0 | 237.0 | 16.04× faster |
| linalg.det | 3 × 3 | 2,948.2 | 183.2 | 16.09× faster |
| 2D vector length (norm) | pre-existing rows | 1,471.4 | 91.3 | 16.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,505.1 | 93.3 | 16.13× faster |
| roll | 1,024 elements | 9,446.5 | 584.5 | 16.16× faster |
| squared distance | 3 elements | 1,450.7 | 88.2 | 16.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,155.0 | 190.0 | 16.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| 3D vector squared distance | pre-existing rows | 1,483.6 | 88.3 | 16.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| 3D vector distance | pre-existing rows | 2,350.3 | 138.2 | 17.01× faster |
| 2D vector distance | pre-existing rows | 2,323.4 | 136.0 | 17.08× faster |
| argwhere | 3 elements | 2,578.6 | 150.4 | 17.14× faster |
| 2D vector squared distance | pre-existing rows | 1,479.9 | 85.5 | 17.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,345.0 | 980.0 | 17.70× faster |
| Output reuse: mean | 8 × 3, float64 | 4,610.0 | 260.0 | 17.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| random.randint | 3 elements | 5,185.0 | 283.5 | 18.29× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,850.0 | 210.0 | 18.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,900.0 | 700.0 | 18.43× faster |
| nanmin | 3 elements, finite/NaN | 3,015.5 | 162.0 | 18.61× faster |
| nanmax | 3 elements, finite/NaN | 2,956.5 | 158.5 | 18.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 750.0 | 18.67× faster |
| normalize | 3 elements | 2,450.0 | 128.8 | 19.02× faster |
| Output reuse: var | 8 × 3, float64 | 10,955.0 | 560.0 | 19.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,560.0 | 230.0 | 19.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,950.0 | 2,865.0 | 19.88× faster |
| Output reuse: std | 8 × 3, float64 | 11,350.0 | 570.0 | 19.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 700.0 | 20.00× faster |
| 2D vector normalization | pre-existing rows | 2,535.7 | 126.5 | 20.05× faster |
| 3D vector normalization | pre-existing rows | 2,540.0 | 126.7 | 20.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| roll | 3 elements | 8,441.5 | 411.5 | 20.51× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,350.0 | 600.0 | 20.58× faster |
| Output reuse: any | 512 × 3, float64 | 9,885.0 | 480.0 | 20.59× faster |
| unique: return counts | 8 elements | 10,980.0 | 520.0 | 21.12× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,615.0 | 260.0 | 21.60× faster |
| linspace | 3 elements | 5,351.4 | 245.0 | 21.84× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,915.0 | 2,545.0 | 21.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,700.0 | 600.0 | 22.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,800.0 | 600.0 | 23.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 550.0 | 23.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,565.0 | 2,465.0 | 23.35× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,720.0 | 840.0 | 23.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,090.0 | 470.0 | 23.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,120.0 | 2,450.0 | 23.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 500.0 | 23.80× faster |
| Arguments: unique equal nan | 8 elements | 10,330.0 | 430.0 | 24.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,150.0 | 500.0 | 24.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,150.0 | 500.0 | 24.30× faster |
| Array protocol: contains | 3 int64 elements | 1,797.3 | 72.2 | 24.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: var correction | 8 × 3, float64 | 10,860.0 | 430.0 | 25.26× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,535.0 | 450.0 | 25.63× faster |
| Arguments: unique options | 8 elements | 19,680.0 | 750.0 | 26.24× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,080.0 | 400.0 | 27.70× faster |
| Arguments: std correction | 8 × 3, float64 | 11,320.0 | 405.0 | 27.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,585.0 | 400.0 | 28.96× faster |
| unique | 3 elements | 7,700.0 | 262.8 | 29.30× faster |
| std | 3 elements | 10,530.0 | 308.0 | 34.19× faster |
| isclose | 3 elements | 15,543.0 | 423.5 | 36.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,155.0 | 930.0 | 47.48× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 58,790.0 | 1,000.0 | 58.79× faster |
| unique: axis=0, return counts | 8 × 2 | 46,210.0 | 710.0 | 65.08× faster |
| allclose | 3 elements | 17,571.0 | 265.5 | 66.18× faster |
| unique: axis=0, return index | 8 × 2 | 42,965.0 | 615.0 | 69.86× faster |
| cross | 3 elements | 17,866.5 | 136.4 | 130.99× faster |
| 3D vector cross product | pre-existing rows | 19,058.0 | 135.9 | 140.24× faster |
| Array protocol: repr | 3 int64 elements | 22,388.5 | 104.8 | 213.63× faster |
| coplanar | 4 points | 23,748.0 | 69.0 | 344.17× faster |
| coplanar | 1,024 points | 1,580,813.0 | 2,011.0 | 786.08× faster |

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
