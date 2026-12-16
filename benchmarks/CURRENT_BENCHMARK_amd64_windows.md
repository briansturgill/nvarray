# nvarray full benchmark (amd64, windows)

**2026-12-16 01:47 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **5.01× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| divmod **NumPy wins** | 1,024 elements | 14,359.0 | 15,721.5 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 95.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 93.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 17,065.0 | 17,068.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 52.9 | 52.5 | 1.01× faster |
| power | 1,024 elements | 19,797.0 | 19,513.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.4 | 52.4 | 1.02× faster |
| arcsinh | 1,024 elements | 18,669.0 | 18,012.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 102.9 | 97.5 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,940.0 | 18,880.0 | 1.06× faster |
| arccos | 1,024 elements | 6,255.6 | 5,885.9 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,310.0 | 12,475.0 | 1.07× faster |
| tan | 1,024 elements | 6,315.2 | 5,914.2 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,851.0 | 12,896.0 | 1.07× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,345.0 | 3,110.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,790.0 | 7,210.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,480.0 | 7,845.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,960.0 | 7,350.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 27,660.0 | 25,535.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,520.0 | 11,510.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,885.0 | 9,055.0 | 1.09× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,095.0 | 25,690.0 | 1.09× faster |
| hypot | 1,024 elements | 5,330.6 | 4,870.9 | 1.09× faster |
| Array method: tolist | 3 elements | 137.7 | 125.6 | 1.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,480.0 | 9,535.0 | 1.10× faster |
| log2 | 1,024 elements | 9,054.5 | 8,202.5 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| log10 | 1,024 elements | 6,010.5 | 5,436.5 | 1.11× faster |
| log1p | 1,024 elements | 7,599.0 | 6,865.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,537.0 | 80,414.5 | 1.11× faster |
| sinh | 1,024 elements | 9,014.5 | 8,092.0 | 1.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,350.0 | 8,375.0 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 261.7 | 233.1 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,420.0 | 5,710.0 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 12,700.0 | 1.13× faster |
| cos | 1,024 elements | 4,110.5 | 3,643.6 | 1.13× faster |
| Output reuse: ceil | 512 × 3, float64 | 825.0 | 730.0 | 1.13× faster |
| sin out | 512 elements | 2,950.0 | 2,610.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,407.0 | 5,645.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 8,330.0 | 1.14× faster |
| log | 1,024 elements | 5,631.5 | 4,945.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,997.5 | 68,486.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 337.3 | 295.0 | 1.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,410.0 | 21,165.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 580.0 | 1.16× faster |
| Output reuse: floor | 512 × 3, float64 | 840.0 | 720.0 | 1.17× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,770.0 | 6,640.0 | 1.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,700.0 | 5,710.0 | 1.17× faster |
| exp | 1,024 elements | 5,597.5 | 4,762.5 | 1.18× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 680.0 | 1.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 13,400.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,712.0 | 2,291.6 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,993.5 | 59,123.0 | 1.18× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,290.0 | 6,980.0 | 1.19× faster |
| Array method: tolist | 1,024 elements | 17,337.0 | 14,548.0 | 1.19× faster |
| invert | 1,024 elements | 1,043.7 | 875.2 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| arcsin | 1,024 elements | 7,429.0 | 6,184.0 | 1.20× faster |
| floor divide | 1,024 elements | 15,044.5 | 12,500.0 | 1.20× faster |
| logical and | 1,024 elements | 1,709.1 | 1,418.7 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 1,270.0 | 1.20× faster |
| bitwise not | 1,024 elements | 1,016.5 | 843.7 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,430.0 | 5,320.0 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,764.5 | 46,958.0 | 1.21× faster |
| sin | 1,024 elements | 4,300.4 | 3,532.3 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 206.5 | 169.5 | 1.22× faster |
| bitwise invert | 1,024 elements | 1,023.5 | 837.0 | 1.22× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 13,100.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 249.5 | 202.5 | 1.23× faster |
| Array method: transpose | 3 elements | 246.0 | 199.0 | 1.24× faster |
| vecdot | 1,024 elements | 996.0 | 805.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,300.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,500.0 | 1.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,095.0 | 4,890.0 | 1.25× faster |
| arctan | 1,024 elements | 6,205.0 | 4,972.5 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,680.0 | 3,750.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 12,200.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,290.0 | 1.26× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 530.0 | 1.26× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,010.0 | 2,380.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,780.0 | 10,860.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,150.0 | 7,200.0 | 1.27× faster |
| integer operator.invert | 1,024 elements, int64 | 1,092.1 | 855.1 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 3,800.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,100.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,550.0 | 4,300.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| copysign | 1,024 elements | 2,903.0 | 2,222.5 | 1.31× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 650.0 | 1.31× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 450.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,905.0 | 10,600.0 | 1.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,310.0 | 4,800.0 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.5 | 133.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,300.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,700.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 7,100.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.0 | 3,400.0 | 1.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 13,200.0 | 1.35× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,350.0 | 6,900.0 | 1.36× faster |
| maximum | 1,024 elements | 866.1 | 637.7 | 1.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,380.0 | 3,220.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,600.0 | 1.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 13,350.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,220.0 | 880.0 | 1.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 13,600.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| Output reuse: arctan | 8 × 3, float64 | 515.0 | 370.0 | 1.39× faster |
| Output reuse: sin | 512 × 3, float64 | 4,990.0 | 3,580.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,374.2 | 2,411.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,500.0 | 1.40× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 400.0 | 1.40× faster |
| minimum | 1,024 elements | 905.0 | 645.1 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 370.0 | 1.41× faster |
| float64 | scalar 1,024 | 131.0 | 93.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,450.0 | 6,700.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 13,100.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,600.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| fmin.different | 1,024 elements | 860.5 | 606.0 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 11,400.0 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 11,400.0 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,350.0 | 10,800.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 4,000.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 131.5 | 92.0 | 1.43× faster |
| fmin | 1,024 elements | 929.0 | 649.0 | 1.43× faster |
| fmax | 1,024 elements | 931.0 | 648.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 10,950.0 | 1.44× faster |
| logical not | 1,024 elements | 1,207.6 | 834.0 | 1.45× faster |
| fromiter | 1,024 elements | 17,606.5 | 12,093.5 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 525.0 | 360.0 | 1.46× faster |
| pow | 3 elements | 508.4 | 348.6 | 1.46× faster |
| true divide | 1,024 elements | 1,007.4 | 690.3 | 1.46× faster |
| Array method: reshape | 1,024 elements | 222.2 | 152.1 | 1.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,600.0 | 18,165.0 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 990.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,450.0 | 6,450.0 | 1.47× faster |
| divide | 1,024 elements | 1,036.2 | 706.6 | 1.47× faster |
| power | 3 elements | 471.0 | 320.8 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 9,130.0 | 6,205.0 | 1.47× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 13,500.0 | 1.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,680.0 | 3,140.0 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.0 | 2,900.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,200.0 | 1.50× faster |
| iterable | 1,024 elements | 139.5 | 93.0 | 1.50× faster |
| logical xor | 1,024 elements | 2,170.4 | 1,444.2 | 1.50× faster |
| multiply | 3 elements | 433.2 | 286.7 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 3,700.0 | 1.51× faster |
| subtract | 3 elements | 422.8 | 279.1 | 1.51× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| iterable | 3 elements | 139.5 | 92.0 | 1.52× faster |
| integer floor divide | 1,024 elements, int64 | 8,081.9 | 5,299.7 | 1.52× faster |
| add | 3 elements | 424.3 | 278.2 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,650.0 | 3,700.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,400.0 | 19,170.0 | 1.53× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 16,000.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,300.0 | 1.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,200.0 | 1.55× faster |
| sqrt | 1,024 elements | 1,175.8 | 759.3 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,650.0 | 3,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 8,234.1 | 5,298.4 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 2,900.0 | 1.57× faster |
| isnan | 1,024 elements | 669.5 | 426.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 827.4 | 525.8 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 15,900.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 3,500.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 251.5 | 158.5 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,610.0 | 4,160.0 | 1.59× faster |
| trunc | 1,024 elements | 845.0 | 528.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,350.0 | 840.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 690.0 | 1.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,240.0 | 770.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,350.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,300.0 | 13,200.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 152.9 | 94.5 | 1.62× faster |
| atleast 1d | 1,024 elements | 301.0 | 186.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 186.0 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 940.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 460.0 | 1.63× faster |
| mod | 3 elements | 493.0 | 302.3 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Array method: prod | 1,024 elements | 1,926.0 | 1,178.0 | 1.63× faster |
| Output reuse: round | 512 × 3, float64 | 1,670.0 | 1,020.0 | 1.64× faster |
| Array method: reshape | 3 elements | 221.3 | 135.0 | 1.64× faster |
| Array method: ravel | 3 elements | 152.8 | 93.2 | 1.64× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,335.0 | 1,420.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 13,800.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,880.0 | 2,350.0 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 490.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 640.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 3,100.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| where(condition): 1d | 8 elements | 400.0 | 240.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| integer maximum | 1,024 elements, int64 | 878.7 | 526.9 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 5,900.0 | 1.68× faster |
| around.decimals | 1,024 elements | 4,122.5 | 2,453.0 | 1.68× faster |
| round.decimals | 1,024 elements | 4,231.0 | 2,508.0 | 1.69× faster |
| arange | 1,024 elements | 808.5 | 479.0 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,790.0 | 1,650.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 2,800.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 1,000.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 264.5 | 155.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 5,800.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,050.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| ceil | 1,024 elements | 729.0 | 426.3 | 1.71× faster |
| multiply | 1,024 elements | 893.0 | 522.0 | 1.71× faster |
| signbit | 1,024 elements | 690.5 | 403.5 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 2,600.0 | 1.71× faster |
| rint | 1,024 elements | 797.5 | 464.5 | 1.72× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,750.0 | 13,200.0 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,055.8 | 609.9 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,850.0 | 2,800.0 | 1.73× faster |
| nvarray | 3 elements | 191.9 | 110.5 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,149.5 | 2,386.9 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 13,400.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,950.0 | 1.74× faster |
| bitwise or | 1,024 elements | 1,169.8 | 670.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| logical or | 1,024 elements | 1,627.9 | 929.5 | 1.75× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 1,010.0 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,010.0 | 14,835.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,965.0 | 1,690.0 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 2,700.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 540.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,500.0 | 1.76× faster |
| frombuffer | 1,024 elements | 279.0 | 158.5 | 1.76× faster |
| divide | 3 elements | 415.0 | 235.5 | 1.76× faster |
| frombuffer | 3 elements | 279.5 | 158.5 | 1.76× faster |
| zeros | 3 elements | 191.1 | 108.3 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 1,077.4 | 609.5 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,900.0 | 13,500.0 | 1.77× faster |
| empty | 3 elements | 179.9 | 101.6 | 1.77× faster |
| flip | 1,024 elements | 518.5 | 292.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 450.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 13,100.0 | 1.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 2,500.0 | 1.78× faster |
| copysign | 3 elements | 437.0 | 245.5 | 1.78× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| zeros | 1,024 elements | 331.4 | 186.1 | 1.78× faster |
| trunc | 3 elements | 436.5 | 245.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| flip | 3 elements | 518.0 | 290.0 | 1.79× faster |
| negative | 1,024 elements | 711.0 | 397.4 | 1.79× faster |
| floor | 1,024 elements | 723.4 | 404.2 | 1.79× faster |
| true divide | 3 elements | 412.3 | 230.3 | 1.79× faster |
| squeeze | 1 × 3 | 380.5 | 212.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,665.0 | 14,845.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,185.0 | 7,340.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 3,500.0 | 1.80× faster |
| isfinite | 1,024 elements | 744.5 | 413.5 | 1.80× faster |
| remainder | 3 elements | 492.8 | 273.2 | 1.80× faster |
| Array method: min | 1,024 elements | 969.6 | 536.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,500.0 | 13,000.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| square | 3 elements | 400.5 | 221.5 | 1.81× faster |
| add | 1,024 elements | 825.8 | 456.7 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 265.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 265.0 | 1.81× faster |
| less equal | 3 elements | 441.7 | 243.6 | 1.81× faster |
| 3D vector addition | pre-existing rows | 464.2 | 256.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,100.0 | 3,900.0 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 469.5 | 257.1 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 467.2 | 255.7 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,830.0 | 7,565.0 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 465.7 | 254.4 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| sign | 1,024 elements | 1,570.8 | 855.8 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 465.2 | 253.1 | 1.84× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,101.1 | 599.0 | 1.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,480.0 | 14,940.0 | 1.84× faster |
| floor divide | 3 elements | 466.9 | 253.6 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 380.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 3,900.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 465.0 | 251.3 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| in-place power | 1,024 elements | 1,300.0 | 700.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,400.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| subtract | 1,024 elements | 795.8 | 427.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,104.5 | 3,811.8 | 1.86× faster |
| unique | 1,024 elements | 13,908.5 | 7,458.8 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,700.0 | 1.86× faster |
| fmin | 3 elements | 465.5 | 249.5 | 1.87× faster |
| diagonal | 32 × 32 | 734.5 | 393.5 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| size | 1,024 elements | 266.0 | 142.5 | 1.87× faster |
| interp.periodic | 1,024 elements | 49,961.5 | 26,764.0 | 1.87× faster |
| ndim | 1,024 elements | 222.5 | 119.0 | 1.87× faster |
| integer true divide | 1,024 elements, int64 | 2,708.9 | 1,448.0 | 1.87× faster |
| fmax | 3 elements | 469.0 | 250.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| ndim | 3 elements | 222.5 | 118.5 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 2,728.9 | 1,453.3 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,200.0 | 1.88× faster |
| arcsinh | 3 elements | 452.5 | 240.5 | 1.88× faster |
| var | 1,024 elements | 12,025.0 | 6,384.0 | 1.88× faster |
| size | 3 elements | 267.0 | 141.5 | 1.89× faster |
| fabs | 3 elements | 415.5 | 220.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| abs | 1,024 elements | 739.6 | 390.5 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,577.3 | 832.4 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,050.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,950.0 | 11,500.0 | 1.91× faster |
| Array method: max | 1,024 elements | 946.3 | 495.7 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,500.0 | 12,300.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,600.0 | 12,300.0 | 1.92× faster |
| absolute | 1,024 elements | 745.8 | 388.6 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,266.4 | 658.1 | 1.92× faster |
| empty like | 3 elements | 336.5 | 174.5 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 3,000.0 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 3,744.0 | 1,936.3 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 11,050.0 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,765.5 | 1,426.1 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 11,800.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 5,150.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 10,900.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,050.0 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,750.0 | 10,600.0 | 1.96× faster |
| concatenate | 3 elements | 780.5 | 398.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,200.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| bitwise and | 1,024 elements | 1,074.2 | 545.3 | 1.97× faster |
| nvarray | 1,024 elements | 349.5 | 177.3 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 3,600.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.0 | 11,300.0 | 1.97× faster |
| mod | 1,024 elements | 15,678.0 | 7,932.8 | 1.98× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,840.0 | 930.0 | 1.98× faster |
| isscalar | 3 elements | 647.0 | 327.0 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,235.0 | 2,640.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 11,800.0 | 1.98× faster |
| isscalar | 1,024 elements | 648.5 | 327.0 | 1.98× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,825.0 | 920.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 10,450.0 | 1.99× faster |
| empty | 1,024 elements | 226.3 | 113.3 | 2.00× faster |
| not equal | 1,024 elements | 785.8 | 393.4 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,600.0 | 11,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 950.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 620.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 205.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 205.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,250.0 | 5,100.0 | 2.01× faster |
| fmin.different | 3 elements | 423.5 | 210.5 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,460.0 | 1,220.0 | 2.02× faster |
| Arguments: take clip | 8 × 3, float64 | 1,295.0 | 640.0 | 2.02× faster |
| diagonal | 1 × 3 | 731.5 | 361.5 | 2.02× faster |
| integer remainder | 1,024 elements, int64 | 8,131.3 | 4,018.2 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,350.0 | 13,000.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 1,800.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,800.0 | 11,700.0 | 2.03× faster |
| fromiter | 3 elements | 687.0 | 337.0 | 2.04× faster |
| sinh | 3 elements | 443.5 | 217.5 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 240.0 | 2.04× faster |
| remainder | 1,024 elements | 14,566.0 | 7,131.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,880.0 | 920.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,850.0 | 900.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| integer mod | 1,024 elements, int64 | 8,075.6 | 3,926.6 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,500.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| normalize | 1,024 elements | 3,266.3 | 1,586.2 | 2.06× faster |
| logical or | 3 elements | 434.3 | 210.9 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,350.0 | 2.06× faster |
| logical xor | 3 elements | 424.6 | 206.1 | 2.06× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,199.6 | 3,979.6 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| less equal | 1,024 elements | 797.9 | 386.4 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,500.0 | 12,800.0 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| bitwise xor | 1,024 elements | 1,133.6 | 545.6 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,650.0 | 3,200.0 | 2.08× faster |
| arctan | 3 elements | 438.5 | 211.0 | 2.08× faster |
| Output reuse: stack | 512 × 3, float64 | 8,130.0 | 3,910.0 | 2.08× faster |
| degrees | 3 elements | 372.8 | 179.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| Array method: flatten | 3 elements | 286.5 | 137.4 | 2.09× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,765.0 | 11,395.0 | 2.09× faster |
| log1p | 3 elements | 414.0 | 198.5 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 460.0 | 2.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,670.0 | 14,210.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,400.0 | 2.09× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| rint | 3 elements | 414.0 | 198.0 | 2.09× faster |
| Array method: copy | 3 elements | 283.7 | 135.6 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,250.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| exp | 3 elements | 430.5 | 205.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,150.0 | 2.10× faster |
| log2 | 3 elements | 435.0 | 207.5 | 2.10× faster |
| arcsin | 3 elements | 443.5 | 211.5 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 437.2 | 208.4 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| expm1 | 3 elements | 434.0 | 206.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| frombuffer.offset | 3 elements | 551.5 | 261.5 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 1,107.2 | 524.0 | 2.11× faster |
| rad2deg | 3 elements | 387.1 | 183.1 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate | 1,024 elements | 1,286.0 | 607.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 250.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| var | 3 elements | 10,622.0 | 5,004.5 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 640.0 | 2.12× faster |
| Output reuse: abs | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,910.0 | 2,780.0 | 2.13× faster |
| square | 1,024 elements | 758.5 | 356.5 | 2.13× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,240.0 | 1,520.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,920.0 | 900.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 1,110.0 | 520.0 | 2.13× faster |
| log | 3 elements | 417.5 | 195.5 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 720.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| array | 3 elements | 397.0 | 185.1 | 2.14× faster |
| deg2rad | 3 elements | 370.2 | 172.6 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| greater | 1,024 elements | 733.6 | 341.0 | 2.15× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 720.0 | 2.15× faster |
| less | 1,024 elements | 726.0 | 337.2 | 2.15× faster |
| radians | 3 elements | 385.3 | 178.9 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 438.1 | 203.4 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,530.0 | 710.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| sqrt out | 8 elements | 410.0 | 190.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| greater equal | 1,024 elements | 732.4 | 339.2 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,850.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,350.0 | 2,000.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,800.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,050.0 | 9,200.0 | 2.18× faster |
| log10 | 3 elements | 428.0 | 196.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 4,300.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 690.0 | 2.19× faster |
| prod | 1,024 elements | 2,595.5 | 1,186.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,500.0 | 8,900.0 | 2.19× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 680.0 | 2.19× faster |
| right shift | 3 elements | 416.3 | 189.9 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,100.0 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,800.0 | 2.19× faster |
| equal | 1,024 elements | 741.4 | 337.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 458.7 | 208.2 | 2.20× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 440.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,350.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 870.0 | 2.22× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| atleast 2d | 3 elements | 609.5 | 274.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,900.0 | 12,100.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,750.0 | 2.23× faster |
| isinf | 1,024 elements | 746.0 | 334.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 615.0 | 275.0 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 457.6 | 204.6 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,900.0 | 2.24× faster |
| operator.xor | 1,024 elements | 1,195.7 | 534.5 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 670.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,120.0 | 500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 9,000.0 | 2.24× faster |
| arctan2 | 3 elements | 465.6 | 207.4 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| matmul | 1,024 elements | 1,047.0 | 464.6 | 2.25× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,820.0 | 2,580.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,450.0 | 11,700.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| integer power | 3 elements, int64 | 410.9 | 181.5 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 8,400.0 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 6,175.8 | 2,721.3 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 826.7 | 363.5 | 2.27× faster |
| signbit | 3 elements | 413.0 | 181.5 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,150.0 | 4,450.0 | 2.28× faster |
| where(condition): 2d | 512 × 2 | 6,390.0 | 2,800.0 | 2.28× faster |
| empty like | 1,024 elements | 385.0 | 168.5 | 2.28× faster |
| left shift | 3 elements | 422.8 | 185.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| integer greater | 1,024 elements, int64 | 804.4 | 351.7 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,670.0 | 730.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,900.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 340.0 | 2.29× faster |
| integer less | 1,024 elements, int64 | 804.3 | 350.4 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 8,700.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 420.0 | 182.2 | 2.31× faster |
| isinf | 3 elements | 415.0 | 180.0 | 2.31× faster |
| Output reuse: take | 8 × 3, float64 | 1,995.0 | 865.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,000.0 | 2,600.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,200.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 8,650.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,735.0 | 14,145.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 817.7 | 352.7 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,400.0 | 11,800.0 | 2.32× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,235.7 | 530.7 | 2.33× faster |
| integer equal | 3 elements, int64 | 429.9 | 184.5 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,050.0 | 11,600.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 441.9 | 189.4 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,100.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,100.0 | 11,600.0 | 2.34× faster |
| integer power | 1,024 elements, int64 | 2,180.4 | 933.1 | 2.34× faster |
| in-place mod | 1,024 elements | 9,000.0 | 3,850.0 | 2.34× faster |
| isnan | 3 elements | 387.5 | 165.5 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,450.0 | 1,900.0 | 2.34× faster |
| isfinite | 3 elements | 412.5 | 176.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,650.0 | 2,400.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,800.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,100.0 | 8,500.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 11,400.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,000.0 | 11,400.0 | 2.37× faster |
| integer greater | 3 elements, int64 | 426.6 | 179.9 | 2.37× faster |
| cumprod | 1,024 elements | 5,177.4 | 2,183.0 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,216.7 | 931.8 | 2.38× faster |
| bitwise xor | 3 elements | 423.1 | 177.6 | 2.38× faster |
| integer add | 3 elements, int64 | 417.2 | 175.1 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| bitwise or | 3 elements | 433.0 | 181.1 | 2.39× faster |
| integer not equal | 3 elements, int64 | 432.3 | 180.8 | 2.39× faster |
| bitwise and | 3 elements | 425.5 | 177.8 | 2.39× faster |
| floor | 3 elements | 401.7 | 167.8 | 2.39× faster |
| integer remainder | 3 elements, int64 | 454.9 | 190.0 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 16,065.0 | 6,705.0 | 2.40× faster |
| Output reuse: amin | 512 × 3, float64 | 15,345.0 | 6,395.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| column stack | 1,024 elements | 3,559.5 | 1,479.5 | 2.41× faster |
| integer less equal | 3 elements, int64 | 429.5 | 178.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,450.0 | 2.41× faster |
| integer less | 3 elements, int64 | 426.4 | 176.8 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| logical and | 3 elements | 456.5 | 189.2 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 4,600.0 | 2.41× faster |
| ceil | 3 elements | 384.4 | 159.3 | 2.41× faster |
| Array method: astype | 1,024 elements | 1,088.4 | 451.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,100.0 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,218.7 | 504.2 | 2.42× faster |
| equal | 3 elements | 441.3 | 182.4 | 2.42× faster |
| integer subtract | 3 elements, int64 | 420.9 | 173.7 | 2.42× faster |
| Output reuse: left shift | 8 × 3, int64 | 800.0 | 330.0 | 2.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 330.0 | 2.42× faster |
| Array method: astype | 3 elements | 381.4 | 157.2 | 2.43× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,760.0 | 725.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 280.0 | 2.43× faster |
| integer negative | 1,024 elements, int64 | 699.1 | 287.7 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 383.5 | 157.5 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 430.4 | 176.6 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| greater | 3 elements | 443.6 | 181.9 | 2.44× faster |
| bincount | 3 elements | 510.0 | 209.0 | 2.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,800.0 | 22,400.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,900.0 | 2.45× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| hypot | 3 elements | 433.1 | 176.7 | 2.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| around.decimals | 3 elements | 2,606.0 | 1,061.0 | 2.46× faster |
| count nonzero | 3 elements | 315.0 | 128.0 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| dot | 1,024 elements | 853.9 | 346.6 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| integer multiply | 3 elements, int64 | 425.8 | 172.6 | 2.47× faster |
| copy | 3 elements | 543.0 | 220.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 400.0 | 2.48× faster |
| greater equal | 3 elements | 442.0 | 178.1 | 2.48× faster |
| less | 3 elements | 438.6 | 176.5 | 2.48× faster |
| arccos | 3 elements | 363.4 | 146.2 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,725.0 | 1,490.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,550.0 | 21,800.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,750.0 | 2.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,550.0 | 2,200.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,500.0 | 590.0 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| operator.divmod | 3 elements | 1,151.5 | 452.0 | 2.55× faster |
| operator.matmul | 1,024 elements | 1,053.0 | 412.5 | 2.55× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,087.0 | 425.2 | 2.56× faster |
| invert | 3 elements | 371.7 | 144.7 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| nonzero | 3 elements | 581.5 | 225.5 | 2.58× faster |
| maximum | 3 elements | 475.1 | 184.2 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,010.0 | 390.0 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 791.8 | 305.7 | 2.59× faster |
| integer operator.less | 1,024 elements, int64 | 865.7 | 334.0 | 2.59× faster |
| integer operator.power | 1,024 elements, int64 | 2,315.4 | 893.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| round.decimals | 3 elements | 2,722.5 | 1,046.5 | 2.60× faster |
| bitwise not | 3 elements | 373.5 | 143.4 | 2.60× faster |
| not equal | 3 elements | 498.3 | 190.6 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| integer equal | 1,024 elements, int64 | 814.8 | 311.4 | 2.62× faster |
| operator.floordiv | 3 elements | 492.1 | 187.9 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 3,413.5 | 1,302.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,600.0 | 2.62× faster |
| Array method: flatten | 1,024 elements | 546.8 | 207.8 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| transpose | 1 × 3 | 444.0 | 167.5 | 2.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,670.0 | 630.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 260.0 | 2.65× faster |
| bitwise invert | 3 elements | 373.1 | 140.5 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,900.0 | 2.66× faster |
| indices | 32 × 32 | 4,186.5 | 1,574.5 | 2.66× faster |
| cos | 3 elements | 377.6 | 142.0 | 2.66× faster |
| sin | 3 elements | 388.8 | 146.2 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 6,800.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,800.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 4,500.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place floor divide | 3 elements | 1,200.0 | 450.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| integer positive | 3 elements, int64 | 386.2 | 144.8 | 2.67× faster |
| integer negative | 3 elements, int64 | 392.7 | 147.1 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 440.5 | 165.0 | 2.67× faster |
| tan | 3 elements | 398.5 | 149.2 | 2.67× faster |
| Arguments: interp period | 512 elements | 21,695.0 | 8,120.0 | 2.67× faster |
| Output reuse: multiply | 8 × 3, float64 | 695.0 | 260.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,000.0 | 10,100.0 | 2.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| arange | 3 elements | 471.4 | 175.9 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| positive | 3 elements | 389.5 | 145.2 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 10,100.0 | 2.68× faster |
| Array method: copy | 1,024 elements | 549.8 | 204.9 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,750.0 | 2.69× faster |
| sign | 3 elements | 404.6 | 150.3 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,850.0 | 1,800.0 | 2.69× faster |
| transpose | 16 × 64 | 444.0 | 164.5 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 905.9 | 334.9 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.0 | 7,200.0 | 2.71× faster |
| squared length | 1,024 elements | 919.5 | 339.3 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,650.0 | 10,200.0 | 2.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 950.4 | 350.3 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,350.0 | 9,700.0 | 2.72× faster |
| shape | 3 elements | 250.0 | 92.0 | 2.72× faster |
| integer operator.greater | 1,024 elements, int64 | 908.1 | 334.1 | 2.72× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| result type | 3 elements | 217.1 | 79.8 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| result type | 1,024 elements | 216.5 | 79.5 | 2.72× faster |
| shape | 1,024 elements | 251.0 | 92.0 | 2.73× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,150.0 | 7,000.0 | 2.74× faster |
| nanmax | 1,024 elements, finite/NaN | 3,454.0 | 1,262.5 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| operator.left shift | 3 elements | 467.6 | 170.8 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,300.0 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 430.0 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 4,700.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,760.0 | 1,730.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,150.0 | 4,400.0 | 2.76× faster |
| unravel index | 3 elements | 907.0 | 328.0 | 2.77× faster |
| Output reuse: subtract | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| operator.right shift | 3 elements | 469.7 | 169.5 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 9,600.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 9,600.0 | 2.78× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 255.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| inner | 1,024 elements | 1,145.0 | 411.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,150.0 | 9,700.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,427.9 | 509.6 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 488.1 | 173.9 | 2.81× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 9,500.0 | 2.81× faster |
| logical not | 3 elements | 404.6 | 143.8 | 2.81× faster |
| interp.unordered | 1,024 elements | 42,755.0 | 15,193.5 | 2.81× faster |
| integer operator.negative | 1,024 elements, int64 | 753.5 | 267.7 | 2.81× faster |
| operator.xor | 3 elements | 472.6 | 167.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 6,550.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 471.2 | 166.3 | 2.83× faster |
| reshape | 1,024 elements | 753.5 | 265.0 | 2.84× faster |
| integer maximum | 3 elements, int64 | 432.3 | 152.0 | 2.84× faster |
| integer absolute | 3 elements, int64 | 387.2 | 136.1 | 2.84× faster |
| integer abs | 3 elements, int64 | 388.1 | 135.9 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 472.1 | 165.3 | 2.86× faster |
| integer minimum | 3 elements, int64 | 435.7 | 152.3 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,680.0 | 930.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 477.9 | 165.8 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 390.0 | 2.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,615.0 | 900.0 | 2.91× faster |
| integer operator.not equal | 3 elements, int64 | 468.8 | 161.2 | 2.91× faster |
| where | 1,024 elements | 2,187.8 | 751.3 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 470.1 | 161.2 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 474.8 | 161.7 | 2.94× faster |
| argmax | 1,024 elements | 1,696.5 | 576.5 | 2.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,030.0 | 350.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| integer operator.greater equal | 3 elements, int64 | 476.3 | 161.2 | 2.95× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,360.0 | 460.0 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,400.0 | 2.96× faster |
| integer operator.add | 3 elements, int64 | 463.2 | 156.4 | 2.96× faster |
| integer operator.subtract | 3 elements, int64 | 468.4 | 156.9 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| integer operator.equal | 1,024 elements, int64 | 854.7 | 284.6 | 3.00× faster |
| sqrt | 3 elements | 385.5 | 127.8 | 3.02× faster |
| abs | 3 elements | 403.0 | 133.6 | 3.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 874.2 | 289.6 | 3.02× faster |
| 3D vector absolute value | pre-existing rows | 396.4 | 131.3 | 3.02× faster |
| Array protocol: contains | 1,024 int64 elements | 2,379.7 | 786.8 | 3.02× faster |
| integer operator.multiply | 3 elements, int64 | 473.3 | 156.2 | 3.03× faster |
| integer operator.less equal | 3 elements, int64 | 493.6 | 162.7 | 3.03× faster |
| absolute | 3 elements | 401.6 | 132.3 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 398.9 | 131.3 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,650.0 | 1,200.0 | 3.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| random.rand | 1,024 elements | 7,192.0 | 2,363.0 | 3.04× faster |
| argmin | 1,024 elements | 1,295.0 | 425.0 | 3.05× faster |
| integer operator.less | 3 elements, int64 | 494.9 | 162.3 | 3.05× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 360.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,950.0 | 3.07× faster |
| reshape | 3 elements | 767.5 | 249.5 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| negative | 3 elements | 405.7 | 131.5 | 3.09× faster |
| integer subtract | 1,024 elements, int64 | 1,090.8 | 353.5 | 3.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 550.0 | 3.09× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,400.0 | 5,300.0 | 3.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,660.0 | 1,170.0 | 3.13× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 416.7 | 132.9 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: less | 8 × 3, float64 | 725.0 | 230.0 | 3.15× faster |
| squared distance | 1,024 elements | 2,101.1 | 666.5 | 3.15× faster |
| integer operator.invert | 3 elements, int64 | 416.7 | 132.0 | 3.16× faster |
| integer operator.negative | 3 elements, int64 | 422.8 | 133.9 | 3.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,100.0 | 980.0 | 3.16× faster |
| linspace: dtype=float64 | 512 samples | 6,775.0 | 2,140.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 675.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 305.0 | 3.18× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,150.0 | 360.0 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 419.1 | 131.1 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| operator.divmod | 1,024 elements | 9,329.2 | 2,907.2 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 9,203.2 | 2,859.4 | 3.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| bool | scalar 1,024 | 278.5 | 86.5 | 3.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,560.0 | 1,105.0 | 3.22× faster |
| unique: return counts | 512 elements | 16,360.0 | 5,060.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| array equal | 3 elements | 1,527.5 | 472.0 | 3.24× faster |
| Arguments: index range | 512 × 3, float64 | 29,530.0 | 9,115.0 | 3.24× faster |
| take | 1,024 elements | 4,505.0 | 1,388.5 | 3.24× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,550.0 | 5,100.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 973.0 | 299.5 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| bool | scalar 3 | 279.5 | 86.0 | 3.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,070.0 | 1,250.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 560.0 | 171.5 | 3.27× faster |
| Array method: all | 1,024 elements | 2,587.9 | 792.5 | 3.27× faster |
| 2D vector unary plus | pre-existing rows | 424.9 | 130.1 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: invert | 512 × 3, int64 | 1,340.0 | 410.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: prod | 3 elements | 685.0 | 209.0 | 3.28× faster |
| copy | 1,024 elements | 955.5 | 291.0 | 3.28× faster |
| minimum | 3 elements | 685.2 | 208.6 | 3.28× faster |
| integer add | 1,024 elements, int64 | 1,181.5 | 359.1 | 3.29× faster |
| count nonzero | 1,024 elements | 1,054.0 | 320.0 | 3.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,600.0 | 3.30× faster |
| isneginf | 1,024 elements | 2,297.5 | 695.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 1,600.0 | 3.34× faster |
| bincount | 1,024 elements | 1,624.5 | 485.0 | 3.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,380.0 | 4,590.0 | 3.35× faster |
| array equiv | 3 elements | 1,890.5 | 563.5 | 3.35× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,990.0 | 890.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| diag | 3 elements | 1,290.0 | 383.0 | 3.37× faster |
| vstack | 1,024 elements | 3,280.5 | 970.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| integer operator.add | 1,024 elements, int64 | 1,158.2 | 340.9 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,265.0 | 960.0 | 3.40× faster |
| integer operator.absolute | 3 elements, int64 | 420.5 | 123.2 | 3.41× faster |
| Array method: min | 3 elements | 693.2 | 202.9 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| array equal | 1,024 elements | 2,222.0 | 641.5 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| isclose | 1,024 elements | 20,171.5 | 5,814.0 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| linspace: dtype=bool | 512 samples | 7,885.0 | 2,270.0 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 983.6 | 283.1 | 3.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,400.0 | 690.0 | 3.48× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,234.0 | 9,535.1 | 3.49× faster |
| array equiv | 1,024 elements | 2,536.5 | 727.0 | 3.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,200.0 | 630.0 | 3.49× faster |
| linspace: dtype=int64 | 512 samples | 8,285.0 | 2,370.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,835.0 | 2,810.0 | 3.50× faster |
| Array method: max | 3 elements | 713.6 | 203.6 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,000.1 | 284.4 | 3.52× faster |
| column stack | 3 elements | 2,272.5 | 645.5 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 984.1 | 279.4 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,029.8 | 291.6 | 3.53× faster |
| random.uniform | 1,024 elements | 9,386.0 | 2,653.0 | 3.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,495.0 | 705.0 | 3.54× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,480.0 | 700.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 1,900.0 | 3.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 450.0 | 3.56× faster |
| linspace: retstep=True | 512 samples | 6,305.0 | 1,770.0 | 3.56× faster |
| fliplr | 3 elements | 454.5 | 127.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,195.0 | 2,015.0 | 3.57× faster |
| Output reuse: clip | 8 × 3, float64 | 2,180.0 | 610.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 981.4 | 274.1 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,004.4 | 280.2 | 3.58× faster |
| vstack | 3 elements | 2,544.0 | 708.5 | 3.59× faster |
| moveaxis | 16 × 64 | 2,565.0 | 713.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,090.0 | 580.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,003.7 | 278.5 | 3.60× faster |
| flatnonzero | 3 elements | 1,098.0 | 304.5 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,013.7 | 280.9 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| random.rand | 3 elements | 678.0 | 187.0 | 3.63× faster |
| Array method: sum | 1,024 elements | 1,013.2 | 279.1 | 3.63× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,780.0 | 490.0 | 3.63× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 550.0 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,038.2 | 285.5 | 3.64× faster |
| divmod | 3 elements | 1,156.0 | 317.3 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,028.8 | 282.3 | 3.64× faster |
| cumsum | 1,024 elements | 3,740.0 | 1,025.5 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,033.4 | 283.3 | 3.65× faster |
| fliplr | 1,024 elements | 458.0 | 125.5 | 3.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,243.4 | 340.5 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,016.7 | 277.8 | 3.66× faster |
| eye | 32 × 32 | 1,743.5 | 476.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| around | 1,024 elements | 1,665.5 | 454.0 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,038.7 | 282.9 | 3.67× faster |
| ptp | 1,024 elements | 2,985.5 | 812.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,500.0 | 3.69× faster |
| 3D vector negation | pre-existing rows | 432.4 | 117.3 | 3.69× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,230.0 | 2,230.0 | 3.69× faster |
| moveaxis | 1 × 3 | 2,507.5 | 679.0 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 33,429.5 | 9,043.9 | 3.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 7,000.0 | 3.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 390.5 | 105.0 | 3.72× faster |
| linspace: endpoint=False | 512 samples | 5,480.0 | 1,470.0 | 3.73× faster |
| Arguments: index range | 8 × 3, float64 | 2,350.0 | 630.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,049.1 | 281.2 | 3.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,950.0 | 6,950.0 | 3.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,445.0 | 920.0 | 3.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,885.0 | 770.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,475.0 | 925.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,150.0 | 3,500.0 | 3.76× faster |
| 2D vector negation | pre-existing rows | 433.6 | 115.3 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 998.9 | 264.9 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 730.0 | 3.78× faster |
| round | 1,024 elements | 1,589.0 | 419.8 | 3.79× faster |
| diag | 32 elements | 1,734.0 | 458.0 | 3.79× faster |
| distance | 1,024 elements | 2,959.2 | 781.6 | 3.79× faster |
| diff | 3 elements | 2,237.0 | 590.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 3,800.0 | 3.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 3,800.0 | 3.80× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,890.0 | 760.0 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 210.0 | 3.81× faster |
| stack | 1,024 elements | 3,252.4 | 853.6 | 3.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,575.0 | 1,200.0 | 3.81× faster |
| Array method: any | 3 elements | 1,386.5 | 362.5 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 786.5 | 205.1 | 3.83× faster |
| allclose | 1,024 elements | 22,318.0 | 5,816.0 | 3.84× faster |
| amin | 1,024 elements | 1,569.3 | 408.9 | 3.84× faster |
| unique: return index | 512 elements | 18,500.0 | 4,815.0 | 3.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 760.9 | 196.4 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| eye | 2 × 2 | 1,424.0 | 367.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,037.0 | 267.1 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 1,350.0 | 3.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 3,600.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,250.0 | 5,700.0 | 3.90× faster |
| int64 | scalar 1,024 | 328.0 | 84.0 | 3.90× faster |
| intp | scalar 1,024 | 332.0 | 85.0 | 3.91× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,050.0 | 5,900.0 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,380.0 | 1,120.0 | 3.91× faster |
| Array protocol: iter | 3 int64 elements | 612.4 | 156.5 | 3.91× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 5,800.0 | 3.91× faster |
| intp | scalar 3 | 337.0 | 86.0 | 3.92× faster |
| clip | 1,024 elements | 2,780.0 | 708.8 | 3.92× faster |
| trace | 32 × 32 | 1,261.0 | 321.5 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,455.0 | 1,130.0 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 809.9 | 204.8 | 3.95× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 465.0 | 3.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 5,700.0 | 3.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,500.0 | 3.97× faster |
| int64 | scalar 3 | 332.0 | 83.5 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 775.9 | 194.9 | 3.98× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 5,700.0 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 804.3 | 201.6 | 3.99× faster |
| amax | 1,024 elements | 1,583.2 | 396.8 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,800.0 | 5,700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,120.0 | 280.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 830.6 | 207.4 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,050.0 | 3,250.0 | 4.02× faster |
| positive | 1,024 elements | 851.2 | 211.9 | 4.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,490.0 | 3,345.0 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 766.7 | 189.7 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,950.0 | 3,200.0 | 4.05× faster |
| 3D vector addition | existing row, tuple as right operand | 813.7 | 201.0 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,800.0 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,300.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 812.6 | 199.8 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,675.0 | 410.0 | 4.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.0 | 330.0 | 4.09× faster |
| ravel multi index | 3 elements | 1,105.0 | 269.0 | 4.11× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,315.0 | 320.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 787.0 | 191.5 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 887.4 | 214.7 | 4.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,110.0 | 4.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,600.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 350.0 | 4.14× faster |
| Output reuse: sum | 512 × 3, float64 | 7,370.0 | 1,775.0 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,010.0 | 2,410.0 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,780.0 | 910.0 | 4.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 3,750.0 | 4.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.0 | 3,600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: stack | 8 × 3, float64 | 2,920.0 | 700.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 809.8 | 194.0 | 4.17× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| cross | 1,024 × 3 | 25,766.0 | 6,159.8 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 820.1 | 195.8 | 4.19× faster |
| ix  | 1,024 elements | 2,132.3 | 508.4 | 4.19× faster |
| diff | 1,024 elements | 3,057.5 | 728.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,000.0 | 4.20× faster |
| broadcast arrays | 1,024 elements | 1,508.5 | 358.5 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,050.0 | 3,100.0 | 4.21× faster |
| identity | 2 × 2 | 1,707.5 | 405.5 | 4.21× faster |
| take | 3 elements | 1,068.5 | 253.5 | 4.21× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,415.0 | 1,520.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,450.0 | 5,500.0 | 4.26× faster |
| broadcast arrays | 3 elements | 1,527.0 | 358.0 | 4.27× faster |
| rollaxis | 16 × 64 | 828.0 | 194.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| rollaxis | 1 × 3 | 833.5 | 195.0 | 4.27× faster |
| identity | 32 × 32 | 2,244.0 | 524.5 | 4.28× faster |
| isposinf | 1,024 elements | 2,982.0 | 696.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: take clip | 512 × 3, float64 | 6,430.0 | 1,500.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,700.0 | 5,500.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,250.0 | 3,300.0 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 775.7 | 179.3 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,850.0 | 5,500.0 | 4.34× faster |
| right shift | 1,024 elements | 1,886.8 | 434.9 | 4.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,295.0 | 2,600.0 | 4.34× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 771.3 | 177.4 | 4.35× faster |
| Output reuse: take | 512 × 3, float64 | 6,540.0 | 1,500.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 797.2 | 182.7 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| ix  | 3 elements | 2,144.0 | 489.0 | 4.38× faster |
| trace | 1 × 3 | 1,265.5 | 288.5 | 4.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 5,400.0 | 4.39× faster |
| rad2deg | 1,024 elements | 2,048.3 | 465.9 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 540.0 | 4.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,200.0 | 4.41× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,300.0 | 1,655.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| integer positive | 1,024 elements, int64 | 923.1 | 208.3 | 4.43× faster |
| operator.right shift | 1,024 elements | 1,931.5 | 433.6 | 4.45× faster |
| degrees | 1,024 elements | 2,143.3 | 480.3 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 807.0 | 180.6 | 4.47× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 5,500.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,750.0 | 1,715.0 | 4.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,000.0 | 3,300.0 | 4.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,910.0 | 420.0 | 4.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 900.0 | 4.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,600.0 | 3,200.0 | 4.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.0 | 3,200.0 | 4.56× faster |
| expand dims | 3 elements | 1,603.5 | 351.0 | 4.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,250.0 | 2,900.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| full | 3 elements | 897.5 | 195.5 | 4.59× faster |
| all | 1,024 elements | 3,316.7 | 718.3 | 4.62× faster |
| full like | 3 elements | 1,190.5 | 257.0 | 4.63× faster |
| expand dims | 1,024 elements | 1,614.5 | 348.5 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| where | 3 elements | 947.9 | 204.2 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 2,800.0 | 4.64× faster |
| integer divide | 3 elements, int64 | 1,014.3 | 217.6 | 4.66× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,170.0 | 680.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.0 | 3,200.0 | 4.67× faster |
| stack | 3 elements | 2,481.1 | 530.9 | 4.67× faster |
| integer true divide | 3 elements, int64 | 1,018.0 | 217.8 | 4.67× faster |
| meshgrid | two 32-element vectors | 14,038.5 | 2,999.5 | 4.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,450.0 | 3,300.0 | 4.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,920.0 | 410.0 | 4.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,820.0 | 600.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,665.0 | 2,045.0 | 4.73× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 325.0 | 4.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 2,700.0 | 4.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,180.0 | 670.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| interp | 3 elements | 1,042.0 | 218.0 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,350.0 | 700.0 | 4.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,500.0 | 520.0 | 4.81× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,010.0 | 1,660.0 | 4.83× faster |
| left shift | 1,024 elements | 1,623.4 | 336.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,200.0 | 5,000.0 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,200.0 | 5,000.0 | 4.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 3,200.0 | 4.84× faster |
| searchsorted | 1,024 elements | 15,745.0 | 3,250.0 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,440.0 | 710.0 | 4.85× faster |
| determinant | 32 × 32 | 11,146.0 | 2,296.4 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 550.0 | 4.89× faster |
| vecdot | 3 elements | 861.0 | 176.0 | 4.89× faster |
| interp.unordered | 3 elements | 979.5 | 200.0 | 4.90× faster |
| matmul | 3 elements | 892.9 | 182.3 | 4.90× faster |
| flatnonzero | 1,024 elements | 5,001.5 | 1,020.5 | 4.90× faster |
| broadcast shapes | 3 elements | 1,456.5 | 297.0 | 4.90× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 4,800.0 | 4.94× faster |
| broadcast shapes | 1,024 elements | 1,467.0 | 297.0 | 4.94× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 2,400.0 | 4.96× faster |
| integer operator.positive | 1,024 elements, int64 | 971.3 | 195.3 | 4.97× faster |
| broadcast to | 3 elements | 2,516.0 | 504.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| full like | 1,024 elements | 1,530.5 | 306.0 | 5.00× faster |
| linalg.det | 32 × 32 | 11,530.5 | 2,299.8 | 5.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,080.0 | 410.0 | 5.07× faster |
| nonzero | 1,024 elements | 4,717.0 | 929.5 | 5.07× faster |
| broadcast to | 1,024 elements | 2,557.0 | 503.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| full | 1,024 elements | 1,233.0 | 242.0 | 5.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,320.0 | 650.0 | 5.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,380.0 | 660.0 | 5.12× faster |
| Output reuse: std | 512 × 3, float64 | 30,255.0 | 5,890.0 | 5.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,215.0 | 5,880.0 | 5.14× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: var | 512 × 3, float64 | 29,195.0 | 5,670.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 650.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,200.0 | 4,500.0 | 5.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,200.0 | 4,500.0 | 5.16× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,500.0 | 5.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,750.0 | 4,600.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,800.0 | 4,600.0 | 5.17× faster |
| outer | 1,024 elements | 16,702.0 | 3,218.0 | 5.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,450.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,290.0 | 5,825.0 | 5.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,140.0 | 410.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 820.0 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,400.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.0 | 200.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 33,015.5 | 6,277.9 | 5.26× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,480.0 | 660.0 | 5.27× faster |
| Arguments: std correction | 512 × 3, float64 | 29,890.0 | 5,650.0 | 5.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 800.0 | 5.30× faster |
| operator.left shift | 1,024 elements | 1,734.3 | 326.9 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 410.0 | 5.34× faster |
| Array method: mean | 1,024 elements | 2,786.0 | 520.5 | 5.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,310.0 | 1,360.0 | 5.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,570.0 | 5,490.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| hstack | 1,024 elements | 2,372.2 | 438.5 | 5.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,170.0 | 770.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: var correction | 512 × 3, float64 | 29,480.0 | 5,440.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,860.0 | 520.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,555.0 | 3,915.0 | 5.51× faster |
| integer operator.true divide | 3 elements, int64 | 1,080.3 | 195.5 | 5.53× faster |
| fabs | 1,024 elements | 2,553.5 | 461.5 | 5.53× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,050.0 | 5,430.0 | 5.53× faster |
| repeat | 3 elements | 1,061.5 | 191.5 | 5.54× faster |
| integer operator.matmul | 3 elements, int64 | 937.3 | 168.3 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: prod | 512 × 3, float64 | 6,550.0 | 1,175.0 | 5.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,870.0 | 1,770.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| searchsorted | 3 elements | 1,125.0 | 200.5 | 5.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 760.0 | 5.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,650.0 | 470.0 | 5.64× faster |
| argmax | 3 elements | 1,031.0 | 182.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| interp | 1,024 elements | 7,855.0 | 1,379.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,000.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 210.0 | 5.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,650.0 | 1,150.0 | 5.78× faster |
| argmin | 3 elements | 1,079.0 | 186.5 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| argsort | 3 elements, non-monotonic | 1,259.0 | 216.5 | 5.82× faster |
| Array method: sum | 3 elements | 668.9 | 114.7 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| Arguments: unique equal nan | 512 elements | 14,605.0 | 2,490.0 | 5.87× faster |
| Output reuse: amin | 8 × 3, float64 | 2,200.0 | 375.0 | 5.87× faster |
| sum | 1,024 elements | 1,698.1 | 289.2 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,415.0 | 3,295.0 | 5.89× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,285.0 | 3,090.0 | 5.92× faster |
| 2D vector cross product | pre-existing rows | 485.4 | 81.8 | 5.93× faster |
| random.randint | 1,024 elements | 12,480.0 | 2,102.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,220.0 | 370.0 | 6.00× faster |
| repeat | 1,024 elements | 6,908.0 | 1,151.0 | 6.00× faster |
| array | 1,024 elements | 35,969.5 | 5,945.5 | 6.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,580.0 | 260.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,460.0 | 11,730.0 | 6.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,064.5 | 3,442.5 | 6.12× faster |
| std | 1,024 elements | 12,853.5 | 2,099.0 | 6.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,100.0 | 6.14× faster |
| split | 1,024 elements | 8,052.0 | 1,311.5 | 6.14× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,527.0 | 4,131.5 | 6.18× faster |
| array split | 1,024 elements | 7,353.0 | 1,187.5 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| around | 3 elements | 1,145.5 | 184.0 | 6.23× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 210.0 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| array split | 3 elements | 6,363.0 | 1,018.0 | 6.25× faster |
| meshgrid | two 3-element vectors | 12,551.0 | 2,003.0 | 6.27× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,900.0 | 300.0 | 6.33× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,825.0 | 10,535.0 | 6.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,910.0 | 300.0 | 6.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,640.0 | 1,985.0 | 6.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,200.0 | 1,600.0 | 6.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,800.0 | 1,060.0 | 6.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,300.0 | 980.0 | 6.43× faster |
| radians | 1,024 elements | 2,039.0 | 316.9 | 6.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,820.0 | 11,620.0 | 6.44× faster |
| Output reuse: mean | 512 × 3, float64 | 10,710.0 | 1,650.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,145.0 | 10,615.0 | 6.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,490.0 | 840.0 | 6.54× faster |
| Array method: all | 3 elements | 1,358.4 | 207.8 | 6.54× faster |
| deg2rad | 1,024 elements | 1,987.8 | 303.9 | 6.54× faster |
| Output reuse: sum | 8 × 3, float64 | 1,970.0 | 300.0 | 6.57× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,750.0 | 2,700.0 | 6.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,840.0 | 3,015.0 | 6.58× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,915.0 | 1,040.0 | 6.65× faster |
| argwhere | 1,024 elements | 7,531.3 | 1,132.5 | 6.65× faster |
| ravel multi index | 1,024 elements | 6,182.5 | 916.5 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| split | 3 elements | 7,313.5 | 1,082.5 | 6.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,410.0 | 500.0 | 6.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,650.0 | 3,600.0 | 6.85× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,700.0 | 6.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 2,300.0 | 6.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,570.0 | 4,590.0 | 6.88× faster |
| zeros like: dtype=int | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 280.0 | 6.96× faster |
| nansum | 1,024 elements, finite/NaN | 10,345.0 | 1,485.0 | 6.97× faster |
| operator.matmul | 3 elements | 959.0 | 137.5 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| ones | 1,024 elements | 1,254.1 | 179.1 | 7.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,230.0 | 460.0 | 7.02× faster |
| Array method: mean | 3 elements | 2,489.0 | 354.0 | 7.03× faster |
| Array method: any | 1,024 elements | 2,575.0 | 366.0 | 7.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,650.0 | 800.0 | 7.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,465.0 | 910.0 | 7.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,420.0 | 480.0 | 7.12× faster |
| prod | 3 elements | 1,392.5 | 195.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 2,200.0 | 7.18× faster |
| ones like | 3 elements | 1,340.0 | 186.5 | 7.18× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,880.0 | 540.0 | 7.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,320.0 | 460.0 | 7.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,790.0 | 800.0 | 7.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,610.0 | 360.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,500.0 | 3,600.0 | 7.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: unique options | 512 elements | 34,720.0 | 4,700.0 | 7.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,370.0 | 450.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| ones like | 1,024 elements | 1,768.0 | 234.0 | 7.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,745.0 | 230.0 | 7.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 312,995.0 | 41,175.0 | 7.60× faster |
| isneginf | 3 elements | 1,438.5 | 188.5 | 7.63× faster |
| zeros like | 1,024 elements | 1,414.3 | 183.4 | 7.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,560.0 | 980.0 | 7.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,930.0 | 250.0 | 7.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,770.0 | 740.0 | 7.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,730.0 | 600.0 | 7.88× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 270.0 | 7.93× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,220.0 | 280.0 | 7.93× faster |
| round | 3 elements | 1,117.3 | 140.9 | 7.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 180.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 10,490.0 | 1,310.0 | 8.01× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| inner | 3 elements | 1,021.0 | 125.5 | 8.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,920.0 | 600.0 | 8.20× faster |
| cumsum | 3 elements | 1,416.5 | 172.0 | 8.24× faster |
| Arguments: interp period | 8 elements | 11,215.0 | 1,350.0 | 8.31× faster |
| ones | 3 elements | 958.6 | 113.1 | 8.48× faster |
| Output reuse: any | 8 × 3, float64 | 2,300.0 | 270.0 | 8.52× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| unique: return index | 8 elements | 6,450.0 | 750.0 | 8.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| indices | 2 × 2 | 2,977.0 | 342.5 | 8.69× faster |
| clip | 3 elements | 2,083.2 | 239.0 | 8.72× faster |
| mean | 1,024 elements | 3,419.0 | 392.0 | 8.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 190.0 | 8.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,690.0 | 190.0 | 8.89× faster |
| random.uniform | 3 elements | 2,132.0 | 237.5 | 8.98× faster |
| zeros like | 3 elements | 1,111.1 | 123.0 | 9.03× faster |
| any | 3 elements | 2,177.5 | 241.0 | 9.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,645.0 | 620.0 | 9.10× faster |
| hstack | 3 elements | 1,733.2 | 189.3 | 9.16× faster |
| outer | 3 elements | 2,256.0 | 246.0 | 9.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,450.0 | 2,000.0 | 9.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 400.0 | 9.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,520.0 | 6,090.0 | 9.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,665.0 | 6,100.0 | 9.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,600.0 | 2,000.0 | 9.30× faster |
| linspace | 1,024 elements | 6,688.1 | 711.2 | 9.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,880.0 | 6,785.0 | 9.41× faster |
| dot | 3 elements | 743.5 | 78.9 | 9.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,080.0 | 6,800.0 | 9.42× faster |
| squared length | 3 elements | 800.5 | 84.1 | 9.52× faster |
| amin | 3 elements | 1,286.9 | 135.0 | 9.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,680.0 | 6,440.0 | 9.58× faster |
| 3D vector dot product | pre-existing rows | 784.6 | 81.6 | 9.62× faster |
| 2D vector dot product | pre-existing rows | 769.0 | 79.8 | 9.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amax | 3 elements | 1,328.8 | 136.4 | 9.74× faster |
| ptp | 3 elements | 2,470.0 | 253.5 | 9.74× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,220.0 | 6,180.0 | 9.74× faster |
| interp.periodic | 3 elements | 12,027.0 | 1,231.5 | 9.77× faster |
| diagflat | 32 elements | 5,165.5 | 528.5 | 9.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,600.0 | 1,900.0 | 9.79× faster |
| 3D vector squared length | pre-existing rows | 846.9 | 86.4 | 9.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,900.0 | 9.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,620.0 | 5,570.0 | 9.99× faster |
| tile | 1,024 elements | 3,255.5 | 326.0 | 9.99× faster |
| Output reuse: all | 512 × 3, float64 | 9,685.0 | 960.0 | 10.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,895.0 | 2,060.0 | 10.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,170.0 | 1,985.0 | 10.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,840.0 | 180.0 | 10.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,245.0 | 1,980.0 | 10.22× faster |
| linspace: dtype=int64 | 8 samples | 6,990.0 | 680.0 | 10.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,840.0 | 5,755.0 | 10.40× faster |
| cumprod | 3 elements | 1,502.7 | 143.4 | 10.48× faster |
| unique: axis=0, return counts | 512 × 2 | 225,505.0 | 21,465.0 | 10.51× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,970.0 | 560.0 | 10.66× faster |
| sum | 3 elements | 1,372.3 | 127.9 | 10.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,160.0 | 200.0 | 10.80× faster |
| diagflat | 3 elements | 4,636.0 | 426.5 | 10.87× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,300.0 | 210.0 | 10.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,830.0 | 530.0 | 11.00× faster |
| isposinf | 3 elements | 1,925.0 | 174.5 | 11.03× faster |
| linspace: dtype=float64 | 8 samples | 6,075.0 | 550.0 | 11.05× faster |
| unique: axis=0, return index | 512 × 2 | 239,700.0 | 21,390.0 | 11.21× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,100.0 | 2,200.0 | 11.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,600.0 | 570.0 | 11.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,900.0 | 2,400.0 | 11.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,495.0 | 380.0 | 11.83× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 263,275.0 | 22,015.0 | 11.96× faster |
| 2D vector squared length | pre-existing rows | 838.0 | 69.6 | 12.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,805.0 | 1,470.0 | 12.11× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,615.0 | 380.0 | 12.14× faster |
| linspace: dtype=bool | 8 samples | 6,620.0 | 540.0 | 12.26× faster |
| nansum | 3 elements, finite/NaN | 4,487.5 | 364.0 | 12.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,390.0 | 270.0 | 12.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,660.0 | 210.0 | 12.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,460.0 | 270.0 | 12.81× faster |
| mean | 3 elements | 2,888.0 | 225.0 | 12.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,440.0 | 560.0 | 13.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,050.0 | 13.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,790.0 | 280.0 | 13.54× faster |
| linspace: retstep=True | 8 samples | 5,565.0 | 410.0 | 13.57× faster |
| linspace: endpoint=False | 8 samples | 5,110.0 | 370.0 | 13.81× faster |
| unravel index | 1,024 elements | 15,404.5 | 1,106.0 | 13.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,150.0 | 1,000.0 | 14.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,455.0 | 4,450.0 | 14.48× faster |
| all | 3 elements | 2,019.5 | 139.4 | 14.49× faster |
| random.seed | seed value | 1,430.0 | 98.0 | 14.59× faster |
| any | 1,024 elements | 3,540.5 | 242.5 | 14.60× faster |
| tile | 3 elements | 2,856.0 | 190.5 | 14.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,000.0 | 15.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,000.0 | 15.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,555.0 | 3,840.0 | 15.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,000.0 | 15.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,020.0 | 3,930.0 | 15.53× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,960.0 | 3,865.0 | 15.77× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,000.0 | 190.0 | 15.79× faster |
| linalg.norm | 3 elements | 1,442.4 | 90.0 | 16.03× faster |
| roll | 1,024 elements | 8,970.0 | 554.0 | 16.19× faster |
| Output reuse: mean | 8 × 3, float64 | 4,880.0 | 300.0 | 16.27× faster |
| 3D vector distance | pre-existing rows | 2,217.3 | 136.2 | 16.28× faster |
| distance | 3 elements | 2,172.7 | 133.4 | 16.29× faster |
| 2D vector distance | pre-existing rows | 2,188.0 | 133.6 | 16.38× faster |
| 2D vector length (norm) | pre-existing rows | 1,476.6 | 89.8 | 16.44× faster |
| 3D vector length (norm) | pre-existing rows | 1,502.9 | 91.2 | 16.48× faster |
| determinant | 3 × 3 | 3,029.0 | 182.3 | 16.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,470.0 | 980.0 | 16.81× faster |
| linalg.det | 3 × 3 | 3,056.7 | 181.7 | 16.82× faster |
| argwhere | 3 elements | 2,529.9 | 150.2 | 16.84× faster |
| squared distance | 3 elements | 1,450.4 | 86.0 | 16.87× faster |
| 3D vector squared distance | pre-existing rows | 1,449.5 | 85.4 | 16.97× faster |
| random.randint | 3 elements | 5,153.5 | 294.0 | 17.53× faster |
| 2D vector squared distance | pre-existing rows | 1,471.0 | 82.3 | 17.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,760.0 | 210.0 | 17.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,550.0 | 800.0 | 18.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 800.0 | 18.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 800.0 | 18.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 750.0 | 18.93× faster |
| Output reuse: var | 8 × 3, float64 | 11,470.0 | 600.0 | 19.12× faster |
| nanmax | 3 elements, finite/NaN | 3,039.5 | 158.0 | 19.24× faster |
| Output reuse: any | 512 × 3, float64 | 9,235.0 | 480.0 | 19.24× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,850.0 | 300.0 | 19.50× faster |
| normalize | 3 elements | 2,406.4 | 123.3 | 19.52× faster |
| unique: return counts | 8 elements | 12,210.0 | 620.0 | 19.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,520.0 | 4,025.0 | 19.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,760.0 | 240.0 | 19.83× faster |
| nanmin | 3 elements, finite/NaN | 3,077.0 | 151.0 | 20.38× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,975.0 | 3,620.0 | 20.44× faster |
| 3D vector normalization | pre-existing rows | 2,578.7 | 124.6 | 20.70× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,910.0 | 2,790.0 | 20.76× faster |
| roll | 3 elements | 8,575.5 | 413.0 | 20.76× faster |
| 2D vector normalization | pre-existing rows | 2,560.4 | 122.9 | 20.83× faster |
| Output reuse: std | 8 × 3, float64 | 12,030.0 | 570.0 | 21.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 600.0 | 21.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,900.0 | 600.0 | 21.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 700.0 | 21.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,875.0 | 1,050.0 | 21.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,100.0 | 600.0 | 21.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,675.0 | 2,550.0 | 21.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,150.0 | 600.0 | 21.92× faster |
| linspace | 3 elements | 5,245.6 | 238.8 | 21.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 700.0 | 22.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,315.0 | 3,390.0 | 22.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,470.0 | 505.0 | 22.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,540.0 | 2,480.0 | 22.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,345.0 | 490.0 | 23.15× faster |
| Arguments: unique equal nan | 8 elements | 10,820.0 | 465.0 | 23.27× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,150.0 | 600.0 | 23.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,495.0 | 2,470.0 | 23.68× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,545.0 | 3,480.0 | 23.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,650.0 | 600.0 | 24.42× faster |
| Arguments: unique options | 8 elements | 19,950.0 | 810.0 | 24.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,793.0 | 70.8 | 25.32× faster |
| Arguments: var correction | 8 × 3, float64 | 11,150.0 | 440.0 | 25.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,055.0 | 450.0 | 26.79× faster |
| Arguments: std correction | 8 × 3, float64 | 11,830.0 | 420.0 | 28.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,090.0 | 420.0 | 28.79× faster |
| unique | 3 elements | 7,700.0 | 259.8 | 29.64× faster |
| std | 3 elements | 10,919.5 | 300.5 | 36.34× faster |
| isclose | 3 elements | 15,389.0 | 417.5 | 36.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,005.0 | 950.0 | 48.43× faster |
| unique: axis=0, return index | 8 × 2 | 33,435.0 | 660.0 | 50.66× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,345.0 | 925.0 | 55.51× faster |
| unique: axis=0, return counts | 8 × 2 | 40,830.0 | 670.0 | 60.94× faster |
| allclose | 3 elements | 17,702.0 | 263.0 | 67.31× faster |
| 3D vector cross product | pre-existing rows | 17,983.0 | 133.9 | 134.30× faster |
| cross | 3 elements | 17,572.0 | 126.4 | 139.02× faster |
| Array protocol: repr | 3 int64 elements | 22,147.0 | 106.1 | 208.74× faster |
| coplanar | 4 points | 24,376.5 | 70.0 | 348.24× faster |
| coplanar | 1,024 points | 1,564,140.5 | 2,108.5 | 741.83× faster |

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
