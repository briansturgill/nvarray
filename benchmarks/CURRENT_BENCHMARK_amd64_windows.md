# nvarray full benchmark (amd64, windows)

**2026-12-16 03:55 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.34× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 91.5 | 94.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 92.0 | 94.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 98.8 | 99.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 54.5 | 54.5 | same speed |
| asarray | 1,024 elements | 93.0 | 93.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 55.1 | 55.0 | 1.00× faster |
| Output reuse: log | 512 × 3, float64 | 7,860.0 | 7,610.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,850.0 | 18,870.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 27,675.0 | 25,950.0 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,370.0 | 8,780.0 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,350.0 | 12,480.0 | 1.07× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,490.0 | 8,820.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,510.0 | 11,560.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 250.9 | 226.6 | 1.11× faster |
| log | 1,024 elements | 5,664.0 | 5,085.5 | 1.11× faster |
| log2 | 1,024 elements | 9,055.5 | 8,107.5 | 1.12× faster |
| log10 | 1,024 elements | 5,987.0 | 5,353.5 | 1.12× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,090.0 | 25,100.0 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,460.0 | 5,750.0 | 1.12× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,720.0 | 7,690.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 16,418.0 | 14,474.5 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,480.0 | 8,355.0 | 1.13× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,145.0 | 9,805.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,616.6 | 2,300.0 | 1.14× faster |
| sinh | 1,024 elements | 8,828.0 | 7,755.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,571.0 | 79,560.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 340.0 | 298.5 | 1.14× faster |
| sin out | 512 elements | 2,950.0 | 2,580.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,535.0 | 67,732.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,030.0 | 6,950.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| arcsinh | 1,024 elements | 19,629.5 | 16,824.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,397.5 | 60,313.5 | 1.17× faster |
| expm1 | 1,024 elements | 6,776.5 | 5,801.0 | 1.17× faster |
| Array method: tolist | 3 elements | 139.5 | 119.2 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 740.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,436.0 | 47,509.0 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 710.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 710.0 | 1.20× faster |
| exp | 1,024 elements | 5,745.5 | 4,799.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| arcsin | 1,024 elements | 7,197.0 | 5,979.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 209.7 | 173.4 | 1.21× faster |
| Array method: transpose | 1,024 elements | 268.0 | 219.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 3 elements | 269.0 | 218.0 | 1.23× faster |
| Output reuse: exp | 512 × 3, float64 | 9,025.0 | 7,290.0 | 1.24× faster |
| arctan | 1,024 elements | 6,026.5 | 4,867.0 | 1.24× faster |
| copysign | 1,024 elements | 2,770.0 | 2,225.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,740.0 | 3,790.0 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 238.0 | 189.5 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,085.0 | 11,045.0 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,270.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,120.0 | 10,880.0 | 1.30× faster |
| log1p | 1,024 elements | 9,039.0 | 6,954.5 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 4,975.0 | 3,820.0 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| trunc | 1,024 elements | 783.5 | 583.5 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 171.0 | 127.0 | 1.35× faster |
| fmax | 1,024 elements | 885.0 | 656.5 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,300.0 | 1.35× faster |
| fmin | 1,024 elements | 881.0 | 649.5 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,750.0 | 2,000.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 210.6 | 153.1 | 1.38× faster |
| fmin.different | 1,024 elements | 845.0 | 612.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| minimum | 1,024 elements | 841.8 | 597.8 | 1.41× faster |
| maximum | 1,024 elements | 844.2 | 599.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,339.7 | 2,366.6 | 1.41× faster |
| float64 | scalar 3 | 131.5 | 93.0 | 1.41× faster |
| float64 | scalar 1,024 | 132.0 | 92.5 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 580.0 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,350.0 | 3,030.0 | 1.44× faster |
| integer maximum | 1,024 elements, int64 | 783.0 | 543.2 | 1.44× faster |
| logical not | 1,024 elements | 1,201.8 | 832.1 | 1.44× faster |
| true divide | 1,024 elements | 1,023.3 | 707.1 | 1.45× faster |
| Array method: ravel | 3 elements | 144.4 | 99.6 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,100.0 | 1.45× faster |
| divide | 1,024 elements | 1,025.8 | 704.8 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,335.0 | 1,600.0 | 1.46× faster |
| Array method: ravel | 1,024 elements | 144.4 | 98.7 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 1,500.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,350.0 | 1,600.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,450.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| isnan | 1,024 elements | 742.0 | 500.5 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,865.0 | 1,895.0 | 1.51× faster |
| add | 3 elements | 423.0 | 279.7 | 1.51× faster |
| sign | 1,024 elements | 1,569.0 | 1,031.8 | 1.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,640.0 | 18,020.0 | 1.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 840.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,980.0 | 1,940.0 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 800.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| pow | 3 elements | 486.8 | 315.4 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| subtract | 3 elements | 422.2 | 271.4 | 1.56× faster |
| power | 3 elements | 490.6 | 315.2 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 778.3 | 498.7 | 1.56× faster |
| sqrt | 1,024 elements | 1,177.1 | 754.2 | 1.56× faster |
| multiply | 3 elements | 421.6 | 269.5 | 1.56× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,400.0 | 1.57× faster |
| iterable | 3 elements | 136.0 | 86.5 | 1.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,005.0 | 18,925.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| iterable | 1,024 elements | 139.0 | 87.5 | 1.59× faster |
| isfinite | 1,024 elements | 776.0 | 487.0 | 1.59× faster |
| bitwise and | 1,024 elements | 1,071.5 | 670.1 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,550.0 | 955.0 | 1.62× faster |
| atleast 1d | 3 elements | 300.0 | 184.5 | 1.63× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 300.5 | 184.5 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 900.0 | 1.63× faster |
| sqrt out | 512 elements | 820.0 | 500.0 | 1.64× faster |
| frombuffer.writable | 3 elements | 266.5 | 162.5 | 1.64× faster |
| logical xor | 1,024 elements | 2,151.2 | 1,311.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,930.0 | 2,390.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,680.0 | 1,010.0 | 1.66× faster |
| mod | 3 elements | 463.5 | 278.5 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 305.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 485.0 | 290.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,750.0 | 1.67× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| remainder | 3 elements | 466.5 | 277.2 | 1.68× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,600.0 | 1.69× faster |
| floor | 1,024 elements | 743.7 | 440.7 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,300.0 | 12,600.0 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 750.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 1,560.0 | 920.0 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| fabs | 3 elements | 422.5 | 248.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 13,200.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,050.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,400.0 | 1.71× faster |
| nvarray | 3 elements | 191.6 | 112.1 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,900.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 420.0 | 245.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 276.0 | 161.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 1,026.5 | 598.3 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 3,000.0 | 1.72× faster |
| zeros | 3 elements | 192.5 | 112.0 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| around.decimals | 1,024 elements | 4,371.5 | 2,534.0 | 1.73× faster |
| ceil | 1,024 elements | 759.9 | 440.1 | 1.73× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,930.0 | 1,690.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 1,160.4 | 669.2 | 1.73× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 1,020.0 | 1.74× faster |
| empty | 3 elements | 187.8 | 107.8 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,148.3 | 657.4 | 1.75× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,660.0 | 950.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,690.0 | 7,805.0 | 1.75× faster |
| round.decimals | 1,024 elements | 4,378.5 | 2,495.0 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,190.0 | 7,515.0 | 1.76× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,550.0 | 3,730.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,300.0 | 14,400.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,408.4 | 2,500.0 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,310.0 | 15,480.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| negative | 1,024 elements | 695.5 | 393.3 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,400.0 | 12,100.0 | 1.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,665.0 | 940.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,575.0 | 15,490.0 | 1.78× faster |
| flip | 1,024 elements | 511.0 | 287.0 | 1.78× faster |
| copysign | 3 elements | 440.0 | 246.5 | 1.78× faster |
| 3D vector addition | pre-existing rows | 463.8 | 259.7 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,000.8 | 560.2 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,800.0 | 12,150.0 | 1.79× faster |
| frombuffer | 1,024 elements | 283.5 | 158.0 | 1.79× faster |
| logical or | 1,024 elements | 1,589.6 | 884.7 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,150.0 | 2,300.0 | 1.80× faster |
| zeros | 1,024 elements | 319.0 | 176.7 | 1.81× faster |
| true divide | 3 elements | 412.6 | 228.4 | 1.81× faster |
| flip | 3 elements | 514.0 | 284.5 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D vector addition | pre-existing rows | 466.3 | 257.8 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,700.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| greater | 1,024 elements | 707.5 | 389.8 | 1.82× faster |
| trunc | 3 elements | 419.5 | 231.0 | 1.82× faster |
| interp.periodic | 1,024 elements | 51,703.0 | 28,456.5 | 1.82× faster |
| floor divide | 3 elements | 464.1 | 255.3 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 610.0 | 1.82× faster |
| Output reuse: round | 512 × 3, float64 | 1,630.0 | 895.0 | 1.82× faster |
| divide | 3 elements | 415.3 | 228.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,526.9 | 1,386.7 | 1.82× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,090.3 | 597.1 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,307.8 | 3,997.5 | 1.83× faster |
| fmax | 3 elements | 470.0 | 257.0 | 1.83× faster |
| frombuffer | 3 elements | 290.0 | 158.5 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,539.1 | 1,387.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,607.9 | 870.7 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,035.0 | 560.0 | 1.85× faster |
| Output reuse: isnan | 512 × 3, float64 | 685.0 | 370.0 | 1.85× faster |
| diagonal | 32 × 32 | 711.0 | 384.0 | 1.85× faster |
| logical and | 1,024 elements | 1,562.2 | 843.5 | 1.85× faster |
| operator.xor | 1,024 elements | 1,166.8 | 629.3 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 468.0 | 252.4 | 1.85× faster |
| greater equal | 1,024 elements | 722.8 | 389.6 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 2,500.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 473.9 | 254.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,700.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,250.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,100.0 | 11,300.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,950.0 | 1.87× faster |
| empty like | 3 elements | 332.5 | 177.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,075.0 | 1,640.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 467.4 | 248.5 | 1.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| ndim | 3 elements | 210.5 | 111.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 5,400.0 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 450.0 | 1.89× faster |
| size | 1,024 elements | 246.5 | 130.5 | 1.89× faster |
| size | 3 elements | 246.0 | 130.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,400.0 | 13,400.0 | 1.90× faster |
| fmin | 3 elements | 476.0 | 251.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| abs | 1,024 elements | 738.9 | 388.9 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 425.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 476.4 | 249.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,732.9 | 1,429.0 | 1.91× faster |
| Array method: min | 1,024 elements | 896.2 | 468.5 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,050.0 | 11,000.0 | 1.91× faster |
| ndim | 1,024 elements | 210.5 | 110.0 | 1.91× faster |
| var | 1,024 elements | 11,965.5 | 6,251.5 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,625.0 | 14,945.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,450.0 | 1.92× faster |
| absolute | 1,024 elements | 748.7 | 390.1 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,900.0 | 11,400.0 | 1.92× faster |
| square | 3 elements | 431.5 | 224.5 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,250.0 | 11,000.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,250.0 | 5,300.0 | 1.93× faster |
| Output reuse: isinf | 512 × 3, float64 | 735.0 | 380.0 | 1.93× faster |
| less | 1,024 elements | 719.3 | 370.3 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,250.0 | 1.94× faster |
| arcsinh | 3 elements | 464.0 | 238.5 | 1.95× faster |
| signbit | 1,024 elements | 749.5 | 385.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 380.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,700.0 | 3,950.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| isscalar | 3 elements | 639.5 | 327.0 | 1.96× faster |
| nvarray | 1,024 elements | 333.7 | 170.4 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,750.0 | 1.97× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 400.0 | 1.97× faster |
| remainder | 1,024 elements | 14,958.5 | 7,567.3 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,500.0 | 12,900.0 | 1.98× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,800.0 | 910.0 | 1.98× faster |
| mod | 1,024 elements | 14,944.0 | 7,552.9 | 1.98× faster |
| Array method: max | 1,024 elements | 899.6 | 454.6 | 1.98× faster |
| diagonal | 1 × 3 | 743.0 | 375.0 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 3,000.0 | 1.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,610.0 | 14,920.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 835.0 | 420.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,350.0 | 12,700.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| isscalar | 1,024 elements | 646.0 | 323.0 | 2.00× faster |
| Array protocol: unpickle | 3 int64 elements | 4,011.4 | 1,999.2 | 2.01× faster |
| add | 1,024 elements | 792.3 | 394.3 | 2.01× faster |
| empty | 1,024 elements | 236.6 | 117.6 | 2.01× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,290.0 | 640.0 | 2.02× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,695.0 | 11,725.0 | 2.02× faster |
| equal | 1,024 elements | 749.8 | 370.1 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 380.0 | 2.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 435.8 | 214.4 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| sinh | 3 elements | 437.5 | 215.0 | 2.03× faster |
| nanmax | 1,024 elements, finite/NaN | 3,388.0 | 1,661.5 | 2.04× faster |
| arctan | 3 elements | 400.0 | 196.0 | 2.04× faster |
| log10 | 3 elements | 422.5 | 207.0 | 2.04× faster |
| rint | 1,024 elements | 773.5 | 378.0 | 2.05× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 420.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,520.0 | 1,230.0 | 2.05× faster |
| rint | 3 elements | 413.0 | 201.5 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,740.0 | 2,800.0 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 195.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| logical xor | 3 elements | 424.4 | 205.8 | 2.06× faster |
| fmin.different | 3 elements | 425.0 | 206.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| expm1 | 3 elements | 429.0 | 207.5 | 2.07× faster |
| subtract | 1,024 elements | 794.4 | 384.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 720.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,850.0 | 12,000.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| pow | 1,024 elements | 17,610.5 | 8,494.2 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,650.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| log1p | 3 elements | 417.5 | 200.0 | 2.09× faster |
| normalize | 1,024 elements | 3,394.8 | 1,625.9 | 2.09× faster |
| Array method: copy | 3 elements | 270.9 | 129.6 | 2.09× faster |
| log2 | 3 elements | 439.0 | 210.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,350.0 | 12,600.0 | 2.09× faster |
| not equal | 1,024 elements | 723.6 | 345.7 | 2.09× faster |
| Array method: flatten | 3 elements | 273.3 | 130.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,750.0 | 3,700.0 | 2.09× faster |
| multiply | 1,024 elements | 806.8 | 384.8 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,550.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| power | 1,024 elements | 18,013.0 | 8,561.2 | 2.10× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 380.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| fromiter | 3 elements | 668.0 | 317.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| arcsin | 3 elements | 435.0 | 206.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,750.0 | 8,400.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 1,106.9 | 523.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,345.0 | 635.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 424.5 | 200.2 | 2.12× faster |
| logical or | 3 elements | 430.8 | 203.0 | 2.12× faster |
| array | 3 elements | 410.7 | 193.5 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| radians | 3 elements | 387.5 | 182.1 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 450.0 | 2.13× faster |
| degrees | 3 elements | 387.0 | 181.3 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 3,700.0 | 2.14× faster |
| integer add | 3 elements, int64 | 422.6 | 197.9 | 2.14× faster |
| log | 3 elements | 411.5 | 192.5 | 2.14× faster |
| rad2deg | 3 elements | 388.0 | 181.4 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| bitwise or | 1,024 elements | 1,184.0 | 551.9 | 2.15× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 515.0 | 240.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 402.9 | 187.7 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,350.0 | 11,800.0 | 2.15× faster |
| exp | 3 elements | 433.0 | 201.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| arctan2 | 1,024 elements | 13,867.0 | 6,412.7 | 2.16× faster |
| hypot | 3 elements | 427.0 | 197.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,800.0 | 9,600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| var | 3 elements | 10,419.0 | 4,805.0 | 2.17× faster |
| right shift | 3 elements | 431.3 | 198.9 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 6,213.4 | 2,860.7 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,850.0 | 9,100.0 | 2.18× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| left shift | 3 elements | 435.1 | 199.3 | 2.18× faster |
| isfinite | 3 elements | 444.5 | 203.5 | 2.18× faster |
| integer multiply | 3 elements, int64 | 407.4 | 186.3 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| deg2rad | 3 elements | 388.8 | 177.5 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| less equal | 1,024 elements | 753.2 | 343.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 3,600.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,550.0 | 4,800.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,500.0 | 2.20× faster |
| isinf | 1,024 elements | 780.5 | 354.5 | 2.20× faster |
| atleast 2d | 3 elements | 608.5 | 275.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,900.0 | 8,100.0 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,680.0 | 760.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 505.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| arctan2 | 3 elements | 460.5 | 206.9 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,600.0 | 9,700.0 | 2.23× faster |
| square | 1,024 elements | 809.0 | 362.5 | 2.23× faster |
| atleast 2d | 1,024 elements | 616.0 | 276.0 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,095.0 | 490.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 977.8 | 437.4 | 2.24× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 2,500.0 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,135.0 | 2,290.0 | 2.24× faster |
| signbit | 3 elements | 433.5 | 193.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,350.0 | 4,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,935.0 | 860.0 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 751.0 | 333.6 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,700.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,700.0 | 10,950.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,600.0 | 10,900.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,300.0 | 8,100.0 | 2.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,200.0 | 8,050.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,200.0 | 12,900.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 1,700.0 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 466.8 | 206.1 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,520.0 | 670.0 | 2.27× faster |
| integer mod | 1,024 elements, int64 | 7,761.5 | 3,416.8 | 2.27× faster |
| integer power | 1,024 elements, int64 | 2,043.7 | 898.9 | 2.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,660.0 | 730.0 | 2.27× faster |
| integer remainder | 1,024 elements, int64 | 7,772.7 | 3,418.1 | 2.27× faster |
| integer pow | 3 elements, int64 | 411.7 | 181.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,350.0 | 12,900.0 | 2.28× faster |
| cumprod | 1,024 elements | 4,948.2 | 2,174.1 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| matmul | 1,024 elements | 1,093.6 | 480.1 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 11,700.0 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 760.3 | 333.0 | 2.28× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,151.7 | 3,569.1 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| isnan | 3 elements | 443.5 | 194.0 | 2.29× faster |
| Output reuse: greater | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,200.0 | 14,000.0 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 464.9 | 202.1 | 2.30× faster |
| argmax | 1,024 elements | 1,280.5 | 555.0 | 2.31× faster |
| in-place mod | 1,024 elements | 9,000.0 | 3,900.0 | 2.31× faster |
| integer power | 3 elements, int64 | 407.9 | 176.7 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| isinf | 3 elements | 445.5 | 192.5 | 2.31× faster |
| integer mod | 3 elements, int64 | 420.9 | 181.8 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 475.0 | 2.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 410.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,300.0 | 10,900.0 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 770.7 | 332.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,233.6 | 531.1 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,650.0 | 2,000.0 | 2.33× faster |
| bitwise and | 3 elements | 421.6 | 181.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer remainder | 3 elements, int64 | 424.7 | 181.8 | 2.34× faster |
| integer pow | 1,024 elements, int64 | 2,147.7 | 918.6 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,750.0 | 11,000.0 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| bitwise or | 3 elements | 424.6 | 180.8 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: amax | 512 × 3, float64 | 15,885.0 | 6,740.0 | 2.36× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,251.7 | 530.8 | 2.36× faster |
| floor divide | 1,024 elements | 15,065.5 | 6,381.2 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,650.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 424.0 | 179.2 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 3,000.0 | 2.37× faster |
| integer not equal | 3 elements, int64 | 427.1 | 180.4 | 2.37× faster |
| logical and | 3 elements | 431.5 | 182.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| floor | 3 elements | 396.4 | 166.9 | 2.38× faster |
| ceil | 3 elements | 396.6 | 166.9 | 2.38× faster |
| integer less equal | 3 elements, int64 | 392.5 | 165.1 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| greater | 3 elements | 437.9 | 183.2 | 2.39× faster |
| column stack | 1,024 elements | 3,546.5 | 1,483.0 | 2.39× faster |
| dot | 1,024 elements | 883.1 | 368.0 | 2.40× faster |
| Array method: astype | 3 elements | 360.2 | 150.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| minimum | 3 elements | 439.5 | 182.5 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 407.8 | 169.3 | 2.41× faster |
| greater equal | 3 elements | 438.7 | 182.0 | 2.41× faster |
| bitwise xor | 3 elements | 435.4 | 180.6 | 2.41× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer less | 3 elements, int64 | 432.5 | 179.2 | 2.41× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 650.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| nanmin | 1,024 elements, finite/NaN | 3,474.5 | 1,437.0 | 2.42× faster |
| bincount | 3 elements | 509.0 | 210.5 | 2.42× faster |
| maximum | 3 elements | 439.1 | 181.5 | 2.42× faster |
| integer greater | 3 elements, int64 | 405.3 | 167.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| not equal | 3 elements | 437.7 | 180.1 | 2.43× faster |
| equal | 3 elements | 436.4 | 179.2 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: amin | 512 × 3, float64 | 16,015.0 | 6,570.0 | 2.44× faster |
| copy | 3 elements | 522.5 | 214.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| integer equal | 1,024 elements, int64 | 751.7 | 307.5 | 2.44× faster |
| integer less | 1,024 elements, int64 | 800.9 | 327.1 | 2.45× faster |
| less | 3 elements | 437.5 | 178.5 | 2.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 458.4 | 186.4 | 2.46× faster |
| less equal | 3 elements | 440.1 | 178.4 | 2.47× faster |
| round.decimals | 3 elements | 2,885.0 | 1,168.0 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,795.0 | 1,530.0 | 2.48× faster |
| around.decimals | 3 elements | 2,882.5 | 1,157.0 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,585.0 | 2,640.0 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,905.0 | 1,965.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 280.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,086.9 | 434.2 | 2.50× faster |
| reshape | 1,024 elements | 723.5 | 288.5 | 2.51× faster |
| squeeze | 1 × 16 × 64 | 385.0 | 153.5 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| count nonzero | 3 elements | 310.5 | 123.5 | 2.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Array method: copy | 1,024 elements | 510.7 | 201.5 | 2.53× faster |
| reshape | 3 elements | 744.0 | 293.5 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 2,050.0 | 2.54× faster |
| interp.unordered | 1,024 elements | 37,776.5 | 14,875.5 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,850.0 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 6,375.0 | 2,505.0 | 2.54× faster |
| integer divmod | 3 elements, int64 | 1,090.2 | 427.8 | 2.55× faster |
| operator.matmul | 1,024 elements | 1,076.5 | 421.5 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,900.0 | 11,300.0 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 2,500.0 | 2.56× faster |
| integer operator.power | 1,024 elements, int64 | 2,306.0 | 900.2 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,600.0 | 9,600.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| integer not equal | 1,024 elements, int64 | 792.8 | 309.3 | 2.56× faster |
| arccos | 3 elements | 403.7 | 157.1 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| Array method: flatten | 1,024 elements | 519.3 | 201.9 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 6,900.0 | 2.58× faster |
| Output reuse: less equal | 512 × 3, float64 | 955.0 | 370.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 466.2 | 180.4 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| operator.floordiv | 3 elements | 473.5 | 182.5 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,850.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,050.0 | 11,550.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 442.5 | 170.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,650.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,400.0 | 9,750.0 | 2.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 380.0 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 462.8 | 177.6 | 2.61× faster |
| nonzero | 3 elements | 590.5 | 226.5 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| Arguments: interp period | 512 elements | 21,725.0 | 8,310.0 | 2.61× faster |
| tan | 3 elements | 392.5 | 150.1 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| integer negative | 3 elements, int64 | 395.8 | 151.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,600.0 | 4,800.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,150.0 | 8,800.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,000.0 | 7,600.0 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,650.0 | 11,250.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,850.0 | 7,900.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,550.0 | 9,300.0 | 2.64× faster |
| sin | 3 elements | 389.7 | 147.6 | 2.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| integer operator.less | 1,024 elements, int64 | 889.2 | 336.6 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| concatenate | 1,024 elements | 1,335.5 | 505.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| operator.right shift | 3 elements | 468.4 | 176.8 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| result type | 1,024 elements | 217.0 | 81.7 | 2.66× faster |
| bitwise not | 3 elements | 386.1 | 145.2 | 2.66× faster |
| result type | 3 elements | 217.4 | 81.7 | 2.66× faster |
| invert | 3 elements | 386.4 | 145.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 894.1 | 334.6 | 2.67× faster |
| cos | 3 elements | 389.9 | 145.6 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,700.0 | 10,700.0 | 2.68× faster |
| integer positive | 3 elements, int64 | 361.2 | 134.6 | 2.68× faster |
| concatenate | 3 elements | 803.0 | 299.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| logical not | 3 elements | 396.9 | 147.5 | 2.69× faster |
| operator.left shift | 3 elements | 468.0 | 173.9 | 2.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 906.7 | 336.8 | 2.69× faster |
| unravel index | 3 elements | 891.5 | 331.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,400.0 | 7,200.0 | 2.69× faster |
| positive | 3 elements | 389.2 | 144.2 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| shape | 3 elements | 229.5 | 85.0 | 2.70× faster |
| bitwise invert | 3 elements | 391.3 | 144.9 | 2.70× faster |
| shape | 1,024 elements | 235.0 | 87.0 | 2.70× faster |
| integer operator.greater | 1,024 elements, int64 | 901.4 | 333.7 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 9,400.0 | 2.70× faster |
| integer operator.negative | 1,024 elements, int64 | 758.8 | 280.5 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,550.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,550.0 | 2.71× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 435.0 | 2.71× faster |
| transpose | 1 × 3 | 426.0 | 157.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| sign | 3 elements | 396.2 | 145.9 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,300.0 | 7,100.0 | 2.72× faster |
| inner | 1,024 elements | 1,131.0 | 415.5 | 2.72× faster |
| transpose | 16 × 64 | 428.5 | 157.0 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,300.0 | 6,300.0 | 2.75× faster |
| squared length | 1,024 elements | 975.5 | 355.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.bitwise and | 3 elements, int64 | 471.1 | 170.3 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 483.1 | 174.6 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,030.0 | 1,450.0 | 2.78× faster |
| invert | 1,024 elements | 1,045.6 | 375.5 | 2.78× faster |
| integer absolute | 3 elements, int64 | 380.3 | 136.5 | 2.79× faster |
| integer negative | 1,024 elements, int64 | 724.1 | 259.2 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| integer operator.bitwise or | 3 elements, int64 | 478.4 | 170.5 | 2.81× faster |
| bitwise not | 1,024 elements | 1,048.6 | 373.7 | 2.81× faster |
| integer operator.power | 3 elements, int64 | 475.2 | 169.0 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| integer abs | 3 elements, int64 | 368.5 | 130.7 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,550.0 | 2.82× faster |
| bitwise invert | 1,024 elements | 1,050.3 | 371.9 | 2.82× faster |
| integer subtract | 1,024 elements, int64 | 1,024.4 | 362.7 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| operator.xor | 3 elements | 471.5 | 166.4 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,425.9 | 501.3 | 2.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,590.0 | 910.0 | 2.85× faster |
| integer minimum | 3 elements, int64 | 411.1 | 144.2 | 2.85× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 469.7 | 164.3 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 470.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 6,300.0 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,590.0 | 900.0 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 360.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 380.0 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,700.0 | 5,750.0 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 474.7 | 162.7 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 473.5 | 162.2 | 2.92× faster |
| empty like | 1,024 elements | 496.5 | 170.0 | 2.92× faster |
| integer maximum | 3 elements, int64 | 421.9 | 144.3 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 475.6 | 162.6 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 476.1 | 162.6 | 2.93× faster |
| integer operator.not equal | 3 elements, int64 | 474.0 | 161.8 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,350.0 | 2,500.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 220.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,600.0 | 5,600.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,400.0 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 404.5 | 136.2 | 2.97× faster |
| absolute | 3 elements | 400.5 | 134.8 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,750.0 | 2.97× faster |
| integer operator.equal | 1,024 elements, int64 | 856.7 | 287.7 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,400.0 | 4,500.0 | 2.98× faster |
| sqrt | 3 elements | 385.5 | 129.0 | 2.99× faster |
| random.rand | 1,024 elements | 7,225.0 | 2,417.0 | 2.99× faster |
| integer operator.not equal | 1,024 elements, int64 | 867.1 | 289.7 | 2.99× faster |
| argmin | 1,024 elements | 1,326.0 | 443.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 450.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| abs | 3 elements | 403.9 | 134.6 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 405.5 | 134.8 | 3.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,410.0 | 800.0 | 3.01× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 725.0 | 240.0 | 3.02× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 410.0 | 3.02× faster |
| bincount | 1,024 elements | 1,593.5 | 526.0 | 3.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 330.0 | 3.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,050.0 | 1,005.0 | 3.03× faster |
| squared distance | 1,024 elements | 2,069.6 | 681.8 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,000.0 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,795.0 | 2,230.0 | 3.05× faster |
| negative | 3 elements | 403.3 | 132.2 | 3.05× faster |
| Array protocol: contains | 1,024 int64 elements | 2,403.4 | 787.4 | 3.05× faster |
| Arguments: index range | 512 × 3, float64 | 29,600.0 | 9,685.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 750.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| integer operator.invert | 1,024 elements, int64 | 1,086.3 | 351.1 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Array method: prod | 1,024 elements | 1,972.0 | 636.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,450.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 235.0 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| copy | 1,024 elements | 886.0 | 284.0 | 3.12× faster |
| integer operator.negative | 3 elements, int64 | 428.1 | 137.1 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,450.0 | 4,300.0 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 414.2 | 132.0 | 3.14× faster |
| Output reuse: divide | 8 × 3, float64 | 675.0 | 215.0 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,990.0 | 950.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| where | 1,024 elements | 2,301.9 | 725.1 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 423.2 | 133.2 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,300.0 | 5,100.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 427.4 | 133.4 | 3.20× faster |
| 2D vector unary plus | pre-existing rows | 426.8 | 133.1 | 3.21× faster |
| indices | 32 × 32 | 4,198.5 | 1,309.0 | 3.21× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 215.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 650.0 | 3.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,545.0 | 480.0 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 2,125.0 | 660.0 | 3.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,140.0 | 975.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| take | 1,024 elements | 4,556.5 | 1,409.5 | 3.23× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 460.0 | 3.24× faster |
| Arguments: fromiter count | 512 Python integers | 8,950.0 | 2,760.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| array equiv | 3 elements | 2,007.5 | 616.5 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 9,256.3 | 2,840.7 | 3.26× faster |
| operator.divmod | 1,024 elements | 8,994.6 | 2,755.7 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,670.0 | 1,120.0 | 3.28× faster |
| bool | scalar 1,024 | 283.5 | 86.5 | 3.28× faster |
| Array method: all | 1,024 elements | 2,469.2 | 752.4 | 3.28× faster |
| divmod | 1,024 elements | 14,185.0 | 4,317.4 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 4,100.0 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 2,000.0 | 3.30× faster |
| Array method: prod | 3 elements | 797.5 | 241.5 | 3.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,600.0 | 1,090.0 | 3.30× faster |
| bool | scalar 3 | 287.5 | 87.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,360.0 | 4,620.0 | 3.32× faster |
| unique: return counts | 512 elements | 14,730.0 | 4,430.0 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 6,990.0 | 2,100.0 | 3.33× faster |
| sort | 3 elements, non-monotonic | 1,012.5 | 304.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| squeeze | 1 × 3 | 379.0 | 113.5 | 3.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 1,900.0 | 3.34× faster |
| arange | 3 elements | 476.0 | 142.2 | 3.35× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 460.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| frombuffer.offset | 1,024 elements | 611.5 | 182.5 | 3.35× faster |
| frombuffer.offset | 3 elements | 608.5 | 181.5 | 3.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 650.0 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,485.0 | 740.0 | 3.36× faster |
| Array method: min | 3 elements | 676.9 | 201.4 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| eye | 32 × 32 | 1,655.5 | 490.0 | 3.38× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 290.0 | 3.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| vecdot | 1,024 elements | 995.5 | 293.5 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,227.0 | 360.6 | 3.40× faster |
| Array method: max | 3 elements | 681.1 | 200.0 | 3.41× faster |
| column stack | 3 elements | 2,271.5 | 666.5 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.0 | 360.0 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,010.0 | 2,920.0 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 422.9 | 123.3 | 3.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,540.0 | 740.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,500.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,008.9 | 292.1 | 3.45× faster |
| Output reuse: sum | 512 × 3, float64 | 7,455.0 | 2,155.0 | 3.46× faster |
| isclose | 1,024 elements | 19,999.0 | 5,768.5 | 3.47× faster |
| fromiter | 1,024 elements | 17,698.5 | 5,102.0 | 3.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 510.0 | 3.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 695.0 | 200.0 | 3.48× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,530.0 | 440.0 | 3.48× faster |
| count nonzero | 1,024 elements | 1,078.0 | 309.5 | 3.48× faster |
| random.uniform | 1,024 elements | 9,381.5 | 2,688.0 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,010.1 | 288.9 | 3.50× faster |
| diag | 3 elements | 1,301.5 | 372.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 7,809.1 | 2,231.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,019.8 | 291.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,650.0 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| array equal | 3 elements | 1,650.0 | 466.5 | 3.54× faster |
| Arguments: index range | 8 × 3, float64 | 2,390.0 | 675.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,800.0 | 3.56× faster |
| integer add | 1,024 elements, int64 | 1,057.1 | 296.9 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,049.5 | 294.7 | 3.56× faster |
| operator.floordiv | 1,024 elements | 7,885.5 | 2,214.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,900.0 | 3,900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| fliplr | 1,024 elements | 427.5 | 119.5 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,656.0 | 9,115.9 | 3.58× faster |
| Array method: sum | 1,024 elements | 959.1 | 267.7 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| diag | 32 elements | 1,721.5 | 480.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| random.rand | 3 elements | 668.0 | 185.0 | 3.61× faster |
| vstack | 1,024 elements | 3,380.0 | 935.5 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,057.8 | 292.5 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,500.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,020.2 | 280.7 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,200.0 | 3,900.0 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,059.9 | 291.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| linspace: dtype=bool | 512 samples | 8,180.0 | 2,245.0 | 3.64× faster |
| ptp | 1,024 elements | 2,985.0 | 817.5 | 3.65× faster |
| 2D vector negation | pre-existing rows | 439.7 | 120.2 | 3.66× faster |
| moveaxis | 1 × 3 | 2,419.0 | 661.0 | 3.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 750.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.0 | 102.5 | 3.67× faster |
| moveaxis | 16 × 64 | 2,537.0 | 691.0 | 3.67× faster |
| divmod | 3 elements | 1,152.8 | 313.2 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,030.6 | 279.8 | 3.68× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,500.0 | 4,200.0 | 3.69× faster |
| vstack | 3 elements | 2,478.5 | 671.0 | 3.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| diff | 3 elements | 2,139.0 | 578.0 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 8,750.0 | 2,360.0 | 3.71× faster |
| 3D vector negation | pre-existing rows | 440.9 | 118.9 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,022.1 | 274.6 | 3.72× faster |
| cumsum | 1,024 elements | 4,380.5 | 1,176.5 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 32,976.0 | 8,849.6 | 3.73× faster |
| linspace: retstep=True | 512 samples | 6,600.0 | 1,770.0 | 3.73× faster |
| trace | 32 × 32 | 1,270.0 | 340.5 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,018.0 | 272.8 | 3.73× faster |
| fliplr | 3 elements | 443.5 | 118.5 | 3.74× faster |
| ix  | 1,024 elements | 2,216.1 | 591.2 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,105.0 | 560.0 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,800.0 | 4,200.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,040.2 | 276.5 | 3.76× faster |
| Arguments: searchsorted right | 8 elements | 1,130.0 | 300.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,350.0 | 3.78× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 330.0 | 3.79× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,066.3 | 281.3 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| eye | 2 × 2 | 1,420.0 | 373.5 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,575.0 | 940.0 | 3.80× faster |
| amin | 1,024 elements | 1,605.2 | 421.9 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 465.0 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,074.3 | 282.2 | 3.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 210.0 | 3.81× faster |
| intp | scalar 3 | 328.0 | 86.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,060.4 | 277.8 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,073.6 | 280.1 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,300.0 | 600.0 | 3.83× faster |
| int64 | scalar 3 | 328.0 | 85.5 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,850.0 | 3.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 700.0 | 3.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 1,600.0 | 3.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,575.0 | 930.0 | 3.84× faster |
| flatnonzero | 3 elements | 1,161.0 | 302.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Array method: any | 3 elements | 1,491.0 | 386.5 | 3.86× faster |
| int64 | scalar 1,024 | 328.5 | 85.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| allclose | 1,024 elements | 22,193.0 | 5,737.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,200.0 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,650.0 | 1,200.0 | 3.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,280.0 | 330.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,865.0 | 480.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,450.0 | 3,200.0 | 3.89× faster |
| clip | 1,024 elements | 2,793.3 | 717.8 | 3.89× faster |
| ix  | 3 elements | 2,216.8 | 569.3 | 3.89× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| intp | scalar 1,024 | 333.0 | 85.5 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,081.4 | 277.4 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| Array protocol: iter | 3 int64 elements | 614.5 | 157.2 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 1,700.0 | 3.91× faster |
| linspace: endpoint=False | 512 samples | 5,595.0 | 1,430.0 | 3.91× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,535.0 | 1,925.0 | 3.91× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 4,200.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 778.0 | 197.4 | 3.94× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,230.0 | 815.0 | 3.96× faster |
| distance | 1,024 elements | 2,949.6 | 743.7 | 3.97× faster |
| isneginf | 1,024 elements | 2,822.0 | 709.5 | 3.98× faster |
| array equiv | 1,024 elements | 3,066.5 | 770.5 | 3.98× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 5,100.0 | 3.98× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 5,200.0 | 3.98× faster |
| positive | 1,024 elements | 855.6 | 214.6 | 3.99× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,915.0 | 730.0 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| arange | 1,024 elements | 830.3 | 207.4 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,570.0 | 1,140.0 | 4.01× faster |
| amax | 1,024 elements | 1,645.8 | 410.4 | 4.01× faster |
| determinant | 32 × 32 | 11,144.5 | 2,776.2 | 4.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,170.0 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,980.0 | 1,730.0 | 4.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,140.0 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 779.7 | 192.8 | 4.04× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,700.0 | 420.0 | 4.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 5,200.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,800.0 | 2,900.0 | 4.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,955.0 | 725.0 | 4.08× faster |
| unique: return index | 512 elements | 17,185.0 | 4,215.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 820.3 | 200.9 | 4.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 893.2 | 218.6 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,200.0 | 4.09× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,685.0 | 900.0 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,100.0 | 4.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,750.0 | 3,600.0 | 4.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,100.0 | 4.10× faster |
| 2D vector addition | existing row, tuple as left operand | 778.8 | 189.3 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,100.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,250.0 | 5,400.0 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 330.0 | 4.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,900.0 | 4,100.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,150.0 | 6,100.0 | 4.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,485.0 | 3,270.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| stack | 1,024 elements | 3,319.4 | 804.4 | 4.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,550.0 | 4,000.0 | 4.14× faster |
| array equal | 1,024 elements | 2,730.0 | 659.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,500.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 779.9 | 187.8 | 4.15× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,330.0 | 320.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| ravel multi index | 3 elements | 1,098.0 | 263.5 | 4.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,200.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 2,850.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 819.2 | 195.9 | 4.18× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,380.0 | 330.0 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 824.2 | 196.9 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 560.0 | 4.20× faster |
| integer operator.add | 1,024 elements, int64 | 1,224.6 | 291.6 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 792.5 | 188.5 | 4.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| broadcast arrays | 3 elements | 1,469.5 | 349.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| take | 3 elements | 1,124.0 | 266.5 | 4.22× faster |
| linalg.det | 32 × 32 | 10,703.0 | 2,537.6 | 4.22× faster |
| trace | 1 × 3 | 1,281.0 | 303.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 1,500.0 | 4.23× faster |
| identity | 2 × 2 | 1,749.0 | 412.5 | 4.24× faster |
| identity | 32 × 32 | 2,265.0 | 533.5 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 824.2 | 194.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| interp.unordered | 3 elements | 999.5 | 235.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,150.0 | 4.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 789.1 | 184.8 | 4.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,035.0 | 1,880.0 | 4.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,900.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 817.8 | 190.7 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,600.0 | 2,700.0 | 4.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,200.0 | 3,300.0 | 4.30× faster |
| cross | 1,024 × 3 | 27,002.5 | 6,273.8 | 4.30× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,050.0 | 2,100.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 825.2 | 191.3 | 4.31× faster |
| rollaxis | 1 × 3 | 818.0 | 189.0 | 4.33× faster |
| rollaxis | 16 × 64 | 801.0 | 185.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| integer positive | 1,024 elements, int64 | 870.8 | 200.4 | 4.35× faster |
| broadcast arrays | 1,024 elements | 1,470.5 | 338.0 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 834.6 | 191.3 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 788.0 | 180.5 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,900.0 | 4.37× faster |
| diff | 1,024 elements | 3,088.0 | 707.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,000.0 | 3,200.0 | 4.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 1,800.0 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 830.8 | 188.9 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,135.0 | 1,620.0 | 4.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,850.0 | 420.0 | 4.40× faster |
| rad2deg | 1,024 elements | 2,050.8 | 465.1 | 4.41× faster |
| prod | 1,024 elements | 2,554.0 | 579.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,560.0 | 2,160.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| searchsorted | 1,024 elements | 15,371.0 | 3,459.5 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 818.2 | 184.1 | 4.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,490.0 | 560.0 | 4.45× faster |
| degrees | 1,024 elements | 2,053.9 | 461.4 | 4.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| around | 1,024 elements | 1,732.0 | 387.0 | 4.48× faster |
| all | 1,024 elements | 3,223.9 | 719.0 | 4.48× faster |
| expand dims | 1,024 elements | 1,531.5 | 340.5 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,000.0 | 3,100.0 | 4.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 2,700.0 | 4.52× faster |
| isposinf | 1,024 elements | 3,433.0 | 758.0 | 4.53× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,180.0 | 480.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 550.0 | 4.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,600.0 | 2,550.0 | 4.55× faster |
| interp | 3 elements | 1,044.5 | 229.0 | 4.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,700.0 | 3,000.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,000.0 | 3,500.0 | 4.57× faster |
| Output reuse: var | 512 × 3, float64 | 28,830.0 | 6,300.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,755.0 | 1,690.0 | 4.59× faster |
| expand dims | 3 elements | 1,534.5 | 333.5 | 4.60× faster |
| Output reuse: stack | 8 × 3, float64 | 2,945.0 | 640.0 | 4.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,950.0 | 2,160.0 | 4.61× faster |
| Output reuse: std | 512 × 3, float64 | 29,850.0 | 6,470.0 | 4.61× faster |
| integer true divide | 3 elements, int64 | 958.7 | 207.1 | 4.63× faster |
| integer divide | 3 elements, int64 | 958.9 | 207.1 | 4.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 410.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,560.0 | 335.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,100.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,700.0 | 2,500.0 | 4.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,815.0 | 600.0 | 4.69× faster |
| full | 3 elements | 917.5 | 195.5 | 4.69× faster |
| vecdot | 3 elements | 873.0 | 186.0 | 4.69× faster |
| full like | 3 elements | 1,202.5 | 256.0 | 4.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| outer | 1,024 elements | 16,537.0 | 3,511.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,100.0 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| where | 3 elements | 924.4 | 193.6 | 4.77× faster |
| meshgrid | two 32-element vectors | 14,333.0 | 2,995.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,165.0 | 450.0 | 4.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 670.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,015.0 | 6,200.0 | 4.84× faster |
| matmul | 3 elements | 931.0 | 191.3 | 4.87× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,790.0 | 6,320.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| Arguments: std correction | 512 × 3, float64 | 30,050.0 | 6,135.0 | 4.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,700.0 | 3,000.0 | 4.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,060.0 | 420.0 | 4.90× faster |
| integer operator.positive | 1,024 elements, int64 | 968.5 | 197.1 | 4.91× faster |
| flatnonzero | 1,024 elements | 5,035.0 | 1,023.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,500.0 | 710.0 | 4.93× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,270.0 | 6,130.0 | 4.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 850.0 | 4.94× faster |
| broadcast shapes | 3 elements | 1,381.5 | 279.0 | 4.95× faster |
| nonzero | 1,024 elements | 4,676.5 | 942.5 | 4.96× faster |
| Arguments: var correction | 512 × 3, float64 | 29,725.0 | 5,990.0 | 4.96× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,990.0 | 2,210.0 | 4.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,870.0 | 5,990.0 | 4.99× faster |
| broadcast shapes | 1,024 elements | 1,395.0 | 279.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,100.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| round | 1,024 elements | 1,687.1 | 336.8 | 5.01× faster |
| right shift | 1,024 elements | 1,945.9 | 386.3 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,300.0 | 4,400.0 | 5.07× faster |
| stack | 3 elements | 2,561.9 | 505.2 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,450.0 | 4,400.0 | 5.10× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 525.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| full like | 1,024 elements | 1,539.5 | 300.5 | 5.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,200.0 | 1,600.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,410.0 | 660.0 | 5.17× faster |
| full | 1,024 elements | 1,225.0 | 237.0 | 5.17× faster |
| Output reuse: mean | 512 × 3, float64 | 10,700.0 | 2,070.0 | 5.17× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,575.0 | 1,850.0 | 5.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,400.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| fabs | 1,024 elements | 2,703.5 | 517.5 | 5.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,450.0 | 660.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| hypot | 1,024 elements | 5,338.9 | 1,008.5 | 5.29× faster |
| broadcast to | 3 elements | 2,503.0 | 472.5 | 5.30× faster |
| Array protocol: repr | 1,024 int64 elements | 33,445.5 | 6,313.5 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,550.0 | 1,800.0 | 5.31× faster |
| broadcast to | 1,024 elements | 2,501.0 | 470.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,200.0 | 1,900.0 | 5.37× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,485.0 | 4,000.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,050.0 | 3,900.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,052.9 | 194.5 | 5.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,750.0 | 1,800.0 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,525.0 | 650.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,000.0 | 5.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 1,800.0 | 5.44× faster |
| searchsorted | 3 elements | 1,190.0 | 218.5 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,000.0 | 5.45× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 200.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 3,900.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 3,900.0 | 5.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 790.0 | 5.47× faster |
| Array method: mean | 1,024 elements | 3,074.5 | 561.0 | 5.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,670.0 | 485.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 3,900.0 | 5.51× faster |
| repeat | 3 elements | 1,120.5 | 203.0 | 5.52× faster |
| Arguments: take clip | 512 × 3, float64 | 6,420.0 | 1,160.0 | 5.53× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,700.0 | 5.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| integer operator.matmul | 3 elements, int64 | 932.2 | 165.6 | 5.63× faster |
| 2D vector cross product | pre-existing rows | 483.7 | 85.9 | 5.63× faster |
| hstack | 1,024 elements | 2,518.3 | 446.3 | 5.64× faster |
| argsort | 3 elements, non-monotonic | 1,261.5 | 223.5 | 5.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 790.0 | 5.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 2,800.0 | 5.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,350.0 | 2,700.0 | 5.69× faster |
| argmin | 3 elements | 1,088.0 | 191.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| argmax | 3 elements | 1,066.5 | 187.0 | 5.70× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,585.0 | 2,205.0 | 5.71× faster |
| interp | 1,024 elements | 7,981.0 | 1,393.0 | 5.73× faster |
| Array method: sum | 3 elements | 638.3 | 111.3 | 5.73× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,550.0 | 1,140.0 | 5.75× faster |
| random.randint | 1,024 elements | 12,155.0 | 2,115.0 | 5.75× faster |
| array split | 3 elements | 6,474.0 | 1,122.0 | 5.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,380.0 | 3,180.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,960.0 | 510.0 | 5.80× faster |
| operator.right shift | 1,024 elements | 2,092.2 | 360.2 | 5.81× faster |
| split | 1,024 elements | 7,931.0 | 1,363.5 | 5.82× faster |
| sum | 1,024 elements | 1,767.3 | 301.8 | 5.86× faster |
| left shift | 1,024 elements | 1,632.8 | 278.8 | 5.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 740.0 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| repeat | 1,024 elements | 6,933.5 | 1,172.5 | 5.91× faster |
| Output reuse: prod | 512 × 3, float64 | 6,565.0 | 1,110.0 | 5.91× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 2,800.0 | 5.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 2,700.0 | 5.98× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,280.0 | 1,215.0 | 5.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| array split | 1,024 elements | 7,232.0 | 1,204.0 | 6.01× faster |
| Arguments: unique equal nan | 512 elements | 14,765.0 | 2,455.0 | 6.01× faster |
| array | 1,024 elements | 36,830.5 | 6,059.9 | 6.08× faster |
| split | 3 elements | 7,162.0 | 1,178.0 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| around | 3 elements | 1,209.0 | 198.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,600.0 | 6.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,700.0 | 6.15× faster |
| meshgrid | two 3-element vectors | 12,559.0 | 2,042.0 | 6.15× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 250.0 | 6.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,450.0 | 720.0 | 6.18× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,923.5 | 4,186.0 | 6.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,290.0 | 11,980.0 | 6.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,207.0 | 3,414.0 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,570.0 | 1,200.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| Output reuse: stack | 512 × 3, float64 | 8,955.0 | 1,410.0 | 6.35× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 400.0 | 6.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,850.0 | 2,800.0 | 6.38× faster |
| ravel multi index | 1,024 elements | 6,308.5 | 985.0 | 6.40× faster |
| zeros like: dtype=float | 512 elements | 1,410.0 | 220.0 | 6.41× faster |
| radians | 1,024 elements | 2,067.0 | 322.3 | 6.41× faster |
| zeros like: dtype=int | 8 elements | 1,285.0 | 200.0 | 6.42× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,505.0 | 11,590.0 | 6.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,860.0 | 10,385.0 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,500.0 | 6.47× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,430.0 | 2,995.0 | 6.49× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,805.0 | 3,050.0 | 6.49× faster |
| operator.left shift | 1,024 elements | 1,665.8 | 256.3 | 6.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,190.0 | 490.0 | 6.51× faster |
| Array method: all | 3 elements | 1,317.4 | 202.3 | 6.51× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,800.0 | 6.54× faster |
| Output reuse: amin | 8 × 3, float64 | 2,265.0 | 345.0 | 6.57× faster |
| Output reuse: amax | 8 × 3, float64 | 2,235.0 | 340.0 | 6.57× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,200.0 | 1,700.0 | 6.59× faster |
| deg2rad | 1,024 elements | 2,051.5 | 310.7 | 6.60× faster |
| argwhere | 1,024 elements | 7,621.6 | 1,138.8 | 6.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,100.0 | 6.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,880.0 | 1,020.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,750.0 | 6.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,645.0 | 980.0 | 6.78× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,195.0 | 470.0 | 6.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,615.0 | 10,235.0 | 6.80× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,130.0 | 900.0 | 6.81× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,675.0 | 980.0 | 6.81× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,100.0 | 2,800.0 | 6.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,600.0 | 6.85× faster |
| operator.matmul | 3 elements | 967.0 | 141.0 | 6.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,610.0 | 3,420.0 | 6.90× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,465.0 | 500.0 | 6.93× faster |
| ones | 1,024 elements | 1,283.2 | 183.4 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,590.0 | 370.0 | 7.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,370.0 | 910.0 | 7.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,850.0 | 690.0 | 7.03× faster |
| Array method: mean | 3 elements | 2,587.5 | 367.0 | 7.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,600.0 | 7.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,550.0 | 2,900.0 | 7.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,700.0 | 3,600.0 | 7.14× faster |
| std | 1,024 elements | 12,723.0 | 1,782.0 | 7.14× faster |
| Array method: any | 1,024 elements | 2,773.0 | 385.0 | 7.20× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,005.0 | 4,850.0 | 7.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: unique options | 512 elements | 34,780.0 | 4,740.0 | 7.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,560.0 | 890.0 | 7.37× faster |
| cos | 1,024 elements | 4,301.3 | 580.9 | 7.40× faster |
| zeros like | 1,024 elements | 1,351.2 | 182.3 | 7.41× faster |
| nansum | 1,024 elements, finite/NaN | 10,340.5 | 1,391.5 | 7.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,995.0 | 670.0 | 7.46× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,000.0 | 535.0 | 7.48× faster |
| sin | 1,024 elements | 4,275.0 | 568.1 | 7.53× faster |
| prod | 3 elements | 1,427.0 | 189.5 | 7.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 350.0 | 7.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,150.0 | 3,300.0 | 7.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,580.0 | 860.0 | 7.65× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 260.0 | 7.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| Output reuse: sum | 8 × 3, float64 | 2,070.0 | 270.0 | 7.67× faster |
| ones like | 3 elements | 1,433.5 | 186.5 | 7.69× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,315.0 | 430.0 | 7.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 3,200.0 | 7.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| round | 3 elements | 1,147.9 | 146.8 | 7.82× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 230.0 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,300.0 | 7.85× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 316,115.0 | 40,135.0 | 7.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,360.0 | 425.0 | 7.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,700.0 | 3,500.0 | 7.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,220.0 | 280.0 | 7.93× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,285.0 | 7,090.0 | 7.94× faster |
| ones | 3 elements | 974.9 | 122.6 | 7.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,370.0 | 920.0 | 8.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,925.0 | 6,980.0 | 8.01× faster |
| inner | 3 elements | 1,033.5 | 128.5 | 8.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 420.0 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,850.0 | 600.0 | 8.08× faster |
| cumsum | 3 elements | 1,614.0 | 199.0 | 8.11× faster |
| ones like | 1,024 elements | 1,899.5 | 234.0 | 8.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 260.0 | 8.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,095.0 | 610.0 | 8.35× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,960.0 | 590.0 | 8.41× faster |
| isneginf | 3 elements | 1,573.5 | 187.0 | 8.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,095.0 | 7,360.0 | 8.44× faster |
| indices | 2 × 2 | 2,977.0 | 352.5 | 8.45× faster |
| Arguments: interp period | 8 elements | 11,580.0 | 1,370.0 | 8.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,235.0 | 6,990.0 | 8.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 220.0 | 8.50× faster |
| mean | 1,024 elements | 3,418.5 | 400.0 | 8.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,600.0 | 6,970.0 | 8.55× faster |
| clip | 3 elements | 2,134.7 | 249.4 | 8.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,550.0 | 645.0 | 8.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,450.0 | 400.0 | 8.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,930.0 | 6,945.0 | 8.63× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,205.0 | 6,910.0 | 8.71× faster |
| zeros like | 3 elements | 1,081.6 | 123.8 | 8.74× faster |
| outer | 3 elements | 2,355.0 | 268.5 | 8.77× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,760.0 | 200.0 | 8.80× faster |
| Output reuse: all | 8 × 3, float64 | 2,230.0 | 250.0 | 8.92× faster |
| unique: return index | 8 elements | 5,725.0 | 640.0 | 8.95× faster |
| hstack | 3 elements | 1,772.4 | 197.2 | 8.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 500.0 | 9.00× faster |
| any | 3 elements | 2,207.5 | 244.5 | 9.03× faster |
| random.uniform | 3 elements | 2,090.5 | 231.5 | 9.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,240.0 | 580.0 | 9.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 160.0 | 9.06× faster |
| amax | 3 elements | 1,334.5 | 146.9 | 9.08× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| diagflat | 32 elements | 5,013.5 | 550.5 | 9.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 450.0 | 9.11× faster |
| linspace | 1,024 elements | 6,867.4 | 753.1 | 9.12× faster |
| interp.periodic | 3 elements | 11,377.5 | 1,245.0 | 9.14× faster |
| 3D vector dot product | pre-existing rows | 768.1 | 84.0 | 9.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,295.0 | 6,590.0 | 9.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| ptp | 3 elements | 2,419.0 | 263.5 | 9.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,705.0 | 620.0 | 9.20× faster |
| dot | 3 elements | 773.9 | 84.1 | 9.20× faster |
| 2D vector dot product | pre-existing rows | 768.5 | 83.5 | 9.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,600.0 | 9.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,760.0 | 190.0 | 9.26× faster |
| Output reuse: any | 8 × 3, float64 | 2,270.0 | 245.0 | 9.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| amin | 3 elements | 1,368.6 | 146.3 | 9.35× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,970.0 | 210.0 | 9.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,500.0 | 9.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 500.0 | 9.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: all | 512 × 3, float64 | 9,505.0 | 960.0 | 9.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| sum | 3 elements | 1,375.2 | 136.9 | 10.05× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,735.0 | 470.0 | 10.07× faster |
| cumprod | 3 elements | 1,432.8 | 141.9 | 10.10× faster |
| tile | 1,024 elements | 3,635.0 | 357.5 | 10.17× faster |
| diagflat | 3 elements | 4,432.5 | 434.0 | 10.21× faster |
| linspace: dtype=int64 | 8 samples | 6,870.0 | 670.0 | 10.25× faster |
| tan | 1,024 elements | 6,306.9 | 612.1 | 10.30× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,500.0 | 10.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,505.0 | 2,075.0 | 10.36× faster |
| Output reuse: take | 512 × 3, float64 | 6,340.0 | 610.0 | 10.39× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,835.0 | 560.0 | 10.42× faster |
| unique: axis=0, return counts | 512 × 2 | 230,465.0 | 22,010.0 | 10.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,600.0 | 10.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,220.0 | 210.0 | 10.57× faster |
| isposinf | 3 elements | 2,017.0 | 190.5 | 10.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,600.0 | 10.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,045.0 | 1,950.0 | 10.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,600.0 | 10.88× faster |
| arccos | 1,024 elements | 6,702.6 | 614.1 | 10.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,375.0 | 1,950.0 | 10.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,600.0 | 1,600.0 | 11.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,820.0 | 165.0 | 11.03× faster |
| linspace: dtype=float64 | 8 samples | 6,080.0 | 550.0 | 11.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,330.0 | 210.0 | 11.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,950.0 | 2,500.0 | 11.18× faster |
| unique: axis=0, return index | 512 × 2 | 246,105.0 | 21,905.0 | 11.24× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,870.0 | 610.0 | 11.26× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,920.0 | 520.0 | 11.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 4,700.0 | 11.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,080.0 | 22,870.0 | 11.77× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,800.0 | 4,700.0 | 11.87× faster |
| 3D vector squared length | pre-existing rows | 851.6 | 71.5 | 11.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,455.0 | 290.0 | 11.91× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,680.0 | 390.0 | 12.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,480.0 | 290.0 | 12.00× faster |
| 2D vector squared length | pre-existing rows | 843.1 | 70.1 | 12.03× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,600.0 | 380.0 | 12.11× faster |
| squared length | 3 elements | 862.0 | 71.0 | 12.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,705.0 | 1,520.0 | 12.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| mean | 3 elements | 2,832.5 | 225.5 | 12.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 1,000.0 | 12.60× faster |
| nansum | 3 elements, finite/NaN | 4,522.0 | 357.5 | 12.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| linspace: dtype=bool | 8 samples | 6,790.0 | 530.0 | 12.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,400.0 | 1,200.0 | 12.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,695.0 | 210.0 | 12.83× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 1,800.0 | 12.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| linspace: retstep=True | 8 samples | 5,490.0 | 410.0 | 13.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,400.0 | 1,150.0 | 13.39× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,530.0 | 560.0 | 13.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| unravel index | 1,024 elements | 15,373.0 | 1,135.0 | 13.54× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,450.0 | 1,200.0 | 13.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| linspace: endpoint=False | 8 samples | 5,100.0 | 370.0 | 13.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 30,750.0 | 2,200.0 | 13.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| all | 3 elements | 2,118.5 | 148.4 | 14.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 900.0 | 14.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,750.0 | 260.0 | 14.42× faster |
| random.seed | seed value | 1,400.5 | 96.5 | 14.51× faster |
| tile | 3 elements | 2,933.0 | 201.5 | 14.56× faster |
| any | 1,024 elements | 3,558.5 | 244.0 | 14.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,765.0 | 4,080.0 | 14.65× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,975.0 | 4,000.0 | 14.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,750.0 | 1,100.0 | 15.23× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,910.0 | 3,980.0 | 15.30× faster |
| 3D vector distance | pre-existing rows | 2,205.8 | 141.6 | 15.58× faster |
| linalg.norm | 3 elements | 1,475.8 | 93.7 | 15.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,215.0 | 3,820.0 | 15.76× faster |
| distance | 3 elements | 2,203.6 | 139.5 | 15.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,020.0 | 190.0 | 15.89× faster |
| determinant | 3 × 3 | 2,891.7 | 181.7 | 15.91× faster |
| 2D vector distance | pre-existing rows | 2,203.9 | 137.6 | 16.02× faster |
| 3D vector length (norm) | pre-existing rows | 1,503.0 | 92.2 | 16.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 800.0 | 16.38× faster |
| squared distance | 3 elements | 1,480.8 | 90.3 | 16.40× faster |
| linalg.det | 3 × 3 | 2,902.9 | 176.8 | 16.42× faster |
| 2D vector length (norm) | pre-existing rows | 1,507.5 | 91.0 | 16.57× faster |
| random.randint | 3 elements | 4,968.0 | 298.5 | 16.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,050.0 | 900.0 | 16.72× faster |
| 3D vector squared distance | pre-existing rows | 1,489.6 | 88.8 | 16.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,240.0 | 1,020.0 | 16.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| argwhere | 3 elements | 2,626.3 | 153.3 | 17.13× faster |
| 2D vector squared distance | pre-existing rows | 1,482.6 | 86.3 | 17.18× faster |
| Output reuse: mean | 8 × 3, float64 | 4,710.0 | 270.0 | 17.44× faster |
| unique | 1,024 elements | 13,572.0 | 777.7 | 17.45× faster |
| nanmax | 3 elements, finite/NaN | 2,934.5 | 167.0 | 17.57× faster |
| roll | 1,024 elements | 9,438.0 | 536.5 | 17.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 700.0 | 18.14× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,825.0 | 210.0 | 18.21× faster |
| Output reuse: var | 8 × 3, float64 | 11,260.0 | 615.0 | 18.31× faster |
| Output reuse: any | 512 × 3, float64 | 9,170.0 | 500.0 | 18.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,900.0 | 700.0 | 18.43× faster |
| roll | 3 elements | 8,330.0 | 447.5 | 18.61× faster |
| Output reuse: std | 8 × 3, float64 | 11,785.0 | 620.0 | 19.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| normalize | 3 elements | 2,504.5 | 127.9 | 19.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 700.0 | 20.14× faster |
| nanmin | 3 elements, finite/NaN | 3,122.0 | 154.5 | 20.21× faster |
| unique: return counts | 8 elements | 10,710.0 | 530.0 | 20.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,150.0 | 700.0 | 20.21× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,430.0 | 3,630.0 | 20.23× faster |
| 2D vector normalization | pre-existing rows | 2,603.0 | 126.7 | 20.54× faster |
| 3D vector normalization | pre-existing rows | 2,604.9 | 126.3 | 20.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,590.0 | 220.0 | 20.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,145.0 | 2,780.0 | 20.92× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,870.0 | 2,590.0 | 21.57× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,950.0 | 600.0 | 21.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,990.0 | 275.0 | 21.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,180.0 | 920.0 | 21.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| linspace | 3 elements | 5,547.1 | 249.0 | 22.28× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,355.0 | 2,480.0 | 22.32× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,400.0 | 600.0 | 22.33× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,685.0 | 3,620.0 | 22.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,565.0 | 510.0 | 22.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,890.0 | 3,315.0 | 22.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,500.0 | 500.0 | 23.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,800.0 | 600.0 | 23.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,900.0 | 600.0 | 23.17× faster |
| Arguments: unique equal nan | 8 elements | 10,775.0 | 460.0 | 23.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,980.0 | 2,490.0 | 23.69× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,125.0 | 3,465.0 | 23.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,600.0 | 600.0 | 24.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,165.0 | 495.0 | 24.58× faster |
| Arguments: var correction | 8 × 3, float64 | 11,365.0 | 460.0 | 24.71× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,000.0 | 600.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,813.4 | 70.5 | 25.72× faster |
| Arguments: unique options | 8 elements | 19,855.0 | 770.0 | 25.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,385.0 | 440.0 | 25.88× faster |
| Arguments: std correction | 8 × 3, float64 | 11,910.0 | 440.0 | 27.07× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,965.0 | 440.0 | 27.19× faster |
| unique | 3 elements | 7,400.0 | 261.3 | 28.32× faster |
| std | 3 elements | 10,703.0 | 301.5 | 35.50× faster |
| isclose | 3 elements | 15,710.5 | 418.5 | 37.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,115.0 | 1,000.0 | 45.11× faster |
| unique: axis=0, return index | 8 × 2 | 35,640.0 | 650.0 | 54.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,320.0 | 940.0 | 56.72× faster |
| unique: axis=0, return counts | 8 × 2 | 42,055.0 | 680.0 | 61.85× faster |
| allclose | 3 elements | 17,325.5 | 266.5 | 65.01× faster |
| cross | 3 elements | 17,724.0 | 139.1 | 127.42× faster |
| 3D vector cross product | pre-existing rows | 18,364.0 | 139.8 | 131.36× faster |
| Array protocol: repr | 3 int64 elements | 22,522.0 | 104.7 | 215.11× faster |
| coplanar | 4 points | 24,040.0 | 68.0 | 353.53× faster |
| coplanar | 1,024 points | 1,656,754.0 | 2,108.0 | 785.94× faster |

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
