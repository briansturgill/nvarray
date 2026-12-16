# nvarray full benchmark (amd64, windows)

**2026-12-16 03:10 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.30× faster** · Average nvarray vs NumPy: **5.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,350.0 | 10,980.0 | 1.06× slower |
| Array method: tolist **NumPy wins** | 3 elements | 132.8 | 139.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 95.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 96.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 94.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.9 | 53.1 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.3 | 53.1 | 1.00× faster |
| Array method: tobytes | 3 elements | 110.1 | 105.3 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,970.0 | 19,070.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 27,650.0 | 25,990.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,795.0 | 9,190.0 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 7,970.0 | 7,460.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 7,810.0 | 7,250.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,673.0 | 81,872.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,840.0 | 25,680.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,535.0 | 8,750.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,610.0 | 12,470.0 | 1.09× faster |
| exp | 1,024 elements | 5,140.0 | 4,704.0 | 1.09× faster |
| log1p | 1,024 elements | 7,478.0 | 6,823.5 | 1.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,785.0 | 11,540.0 | 1.11× faster |
| log2 | 1,024 elements | 8,716.5 | 7,850.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,572.0 | 5,915.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,480.0 | 8,530.0 | 1.11× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,790.0 | 7,870.0 | 1.12× faster |
| sinh | 1,024 elements | 8,412.0 | 7,515.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,342.5 | 67,998.5 | 1.12× faster |
| expm1 | 1,024 elements | 6,269.5 | 5,577.0 | 1.12× faster |
| log10 | 1,024 elements | 5,853.5 | 5,190.5 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,970.0 | 6,970.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 16,764.0 | 14,659.0 | 1.14× faster |
| arcsinh | 1,024 elements | 18,430.5 | 16,089.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 339.4 | 295.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,674.3 | 2,322.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tobytes | 1,024 elements | 263.7 | 228.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| log | 1,024 elements | 5,655.5 | 4,866.5 | 1.16× faster |
| Output reuse: tan | 512 × 3, float64 | 6,710.0 | 5,770.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,069.0 | 62,691.5 | 1.17× faster |
| sin out | 512 elements | 3,230.0 | 2,770.0 | 1.17× faster |
| floor divide | 1,024 elements | 14,906.5 | 12,767.5 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 207.0 | 174.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 210.5 | 173.0 | 1.22× faster |
| Output reuse: cos | 512 × 3, float64 | 4,605.0 | 3,780.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 249.0 | 202.0 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,109.5 | 46,865.5 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,175.0 | 11,410.0 | 1.24× faster |
| arctan | 1,024 elements | 5,797.0 | 4,661.0 | 1.24× faster |
| copysign | 1,024 elements | 2,740.0 | 2,201.0 | 1.24× faster |
| Array method: transpose | 3 elements | 246.0 | 196.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,450.0 | 11,410.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,305.0 | 1.27× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 520.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 7,600.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 7,600.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 3,900.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,395.0 | 2,617.4 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 650.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 166.5 | 125.5 | 1.33× faster |
| float64 | scalar 3 | 128.5 | 96.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,400.0 | 1.34× faster |
| vecdot | 1,024 elements | 972.5 | 724.0 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,345.0 | 1,740.0 | 1.35× faster |
| Array method: reshape | 3 elements | 209.2 | 154.7 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,900.0 | 1.36× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 600.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 835.0 | 610.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.0 | 7,200.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: sin | 512 × 3, float64 | 5,205.0 | 3,770.0 | 1.38× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,940.0 | 2,120.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,000.0 | 7,200.0 | 1.39× faster |
| fmin.different | 1,024 elements | 819.5 | 587.0 | 1.40× faster |
| maximum | 1,024 elements | 815.9 | 583.6 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,250.0 | 1,600.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,200.0 | 1.41× faster |
| minimum | 1,024 elements | 823.3 | 584.7 | 1.41× faster |
| logical not | 1,024 elements | 1,235.0 | 875.3 | 1.41× faster |
| true divide | 1,024 elements | 953.1 | 675.4 | 1.41× faster |
| fmin | 1,024 elements | 890.5 | 631.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,600.0 | 1.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,290.0 | 3,020.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,700.0 | 4,700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| fmax | 1,024 elements | 904.0 | 632.0 | 1.43× faster |
| float64 | scalar 1,024 | 129.0 | 90.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 590.0 | 1.44× faster |
| divide | 1,024 elements | 1,001.8 | 693.4 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,800.0 | 1.46× faster |
| diagonal | 32 × 32 | 698.0 | 476.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,600.0 | 1.47× faster |
| iterable | 3 elements | 124.5 | 84.5 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| iterable | 1,024 elements | 123.5 | 83.0 | 1.49× faster |
| power | 3 elements | 454.4 | 303.2 | 1.50× faster |
| pow | 3 elements | 455.9 | 304.2 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| isnan | 1,024 elements | 642.0 | 426.5 | 1.51× faster |
| Arguments: bincount weights | 512 elements | 1,220.0 | 810.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,550.0 | 1.53× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,175.0 | 18,380.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,600.0 | 1.54× faster |
| mod | 3 elements | 424.1 | 274.5 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,800.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 2,700.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,310.0 | 840.0 | 1.56× faster |
| add | 3 elements | 437.9 | 280.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,020.0 | 1,925.0 | 1.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,785.0 | 2,410.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| flip | 1,024 elements | 490.5 | 311.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| ceil | 1,024 elements | 758.8 | 480.7 | 1.58× faster |
| Array method: ravel | 1,024 elements | 145.0 | 91.8 | 1.58× faster |
| trunc | 3 elements | 421.0 | 266.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,600.0 | 1.58× faster |
| multiply | 3 elements | 398.7 | 251.6 | 1.58× faster |
| sqrt | 1,024 elements | 1,199.3 | 755.8 | 1.59× faster |
| atleast 1d | 1,024 elements | 300.5 | 189.0 | 1.59× faster |
| atleast 1d | 3 elements | 301.5 | 189.5 | 1.59× faster |
| subtract | 3 elements | 403.5 | 253.6 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 880.0 | 550.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Array method: ravel | 3 elements | 144.6 | 89.8 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 849.2 | 526.7 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,460.0 | 905.0 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,700.0 | 1.62× faster |
| integer true divide | 1,024 elements, int64 | 2,583.6 | 1,591.2 | 1.62× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| remainder | 3 elements | 440.7 | 269.6 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,700.0 | 1.65× faster |
| logical xor | 1,024 elements | 2,108.9 | 1,277.3 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 3,300.0 | 1.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,405.0 | 19,000.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,900.0 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,171.3 | 2,504.6 | 1.67× faster |
| arange | 1,024 elements | 835.7 | 498.4 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 805.0 | 480.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,560.0 | 930.0 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 1,010.0 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 255.0 | 151.5 | 1.68× faster |
| integer minimum | 1,024 elements, int64 | 805.4 | 476.1 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| floor | 1,024 elements | 757.1 | 445.4 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,350.0 | 13,600.0 | 1.72× faster |
| frombuffer.writable | 3 elements | 258.5 | 150.5 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,080.0 | 7,600.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| empty | 3 elements | 189.0 | 109.3 | 1.73× faster |
| sign | 1,024 elements | 1,581.5 | 912.8 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| signbit | 1,024 elements | 701.5 | 403.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 2,900.0 | 1.74× faster |
| bitwise or | 1,024 elements | 1,142.8 | 656.2 | 1.74× faster |
| round.decimals | 1,024 elements | 4,231.5 | 2,428.5 | 1.74× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,890.0 | 1,650.0 | 1.75× faster |
| isfinite | 1,024 elements | 715.5 | 408.5 | 1.75× faster |
| zeros | 3 elements | 184.1 | 105.1 | 1.75× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,635.0 | 3,780.0 | 1.76× faster |
| around.decimals | 1,024 elements | 4,258.0 | 2,423.5 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,620.0 | 920.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,800.0 | 13,500.0 | 1.76× faster |
| logical or | 1,024 elements | 1,551.1 | 879.2 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,168.5 | 661.8 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 1,115.0 | 630.0 | 1.77× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 815.0 | 460.0 | 1.77× faster |
| flip | 3 elements | 478.5 | 270.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,059.1 | 596.4 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,400.0 | 13,150.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 453.7 | 254.8 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,200.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,250.0 | 13,600.0 | 1.78× faster |
| zeros | 1,024 elements | 325.6 | 182.4 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,790.0 | 7,700.0 | 1.79× faster |
| add | 1,024 elements | 810.1 | 452.2 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| nvarray | 3 elements | 202.8 | 112.9 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,500.0 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,275.0 | 15,140.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,600.0 | 13,100.0 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,562.0 | 1,421.7 | 1.80× faster |
| frombuffer | 3 elements | 278.5 | 154.5 | 1.80× faster |
| frombuffer | 1,024 elements | 277.0 | 153.5 | 1.80× faster |
| greater | 1,024 elements | 712.1 | 394.4 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| squeeze | 1 × 3 | 357.5 | 197.5 | 1.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 700.0 | 1.81× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 970.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 390.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 570.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.0 | 4,600.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 2,600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| in-place mod | 1,024 elements | 8,600.0 | 4,700.0 | 1.83× faster |
| fabs | 3 elements | 395.0 | 215.5 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| negative | 1,024 elements | 728.2 | 397.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,400.0 | 13,300.0 | 1.83× faster |
| divide | 3 elements | 409.0 | 222.9 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,780.0 | 15,120.0 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,596.4 | 868.8 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,100.0 | 1.84× faster |
| true divide | 3 elements | 390.7 | 212.4 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,500.0 | 1.84× faster |
| floor divide | 3 elements | 462.1 | 251.1 | 1.84× faster |
| logical and | 1,024 elements | 1,549.3 | 841.6 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,400.0 | 8,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,300.0 | 4,500.0 | 1.84× faster |
| integer abs | 1,024 elements, int64 | 1,100.8 | 596.3 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,600.0 | 1.85× faster |
| greater equal | 1,024 elements | 724.7 | 392.5 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,050.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,200.0 | 1.86× faster |
| Array method: max | 1,024 elements | 845.8 | 453.7 | 1.86× faster |
| ndim | 1,024 elements | 199.5 | 107.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 456.9 | 244.9 | 1.87× faster |
| integer remainder | 1,024 elements, int64 | 7,793.3 | 4,175.9 | 1.87× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| integer mod | 1,024 elements, int64 | 7,748.8 | 4,151.1 | 1.87× faster |
| fmin | 3 elements | 457.5 | 244.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,650.0 | 15,295.0 | 1.87× faster |
| empty like | 3 elements | 333.5 | 178.0 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| copysign | 3 elements | 461.5 | 246.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,300.0 | 1.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,710.0 | 910.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 455.5 | 242.2 | 1.88× faster |
| fmax | 3 elements | 458.0 | 243.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,350.0 | 5,500.0 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,346.4 | 3,901.8 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 3,000.0 | 1.88× faster |
| size | 3 elements | 234.5 | 124.5 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 450.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 390.0 | 1.90× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 390.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,726.8 | 1,436.7 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| size | 1,024 elements | 237.0 | 124.5 | 1.90× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,164.6 | 4,288.1 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| ndim | 3 elements | 205.0 | 107.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,843.3 | 2,005.3 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,200.0 | 1.92× faster |
| var | 1,024 elements | 11,873.5 | 6,193.5 | 1.92× faster |
| absolute | 1,024 elements | 750.1 | 391.1 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 453.3 | 236.1 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 2,500.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 454.2 | 236.5 | 1.92× faster |
| abs | 1,024 elements | 744.4 | 387.4 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,600.0 | 1.92× faster |
| unique | 1,024 elements | 13,511.0 | 7,024.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 2,000.0 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,500.0 | 5,450.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.0 | 12,350.0 | 1.93× faster |
| square | 3 elements | 389.5 | 202.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 420.0 | 1.93× faster |
| equal | 1,024 elements | 706.7 | 366.3 | 1.93× faster |
| less | 1,024 elements | 709.9 | 367.5 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,098.9 | 1,085.2 | 1.93× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,130.8 | 584.3 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,650.0 | 5,500.0 | 1.94× faster |
| isscalar | 1,024 elements | 612.0 | 315.5 | 1.94× faster |
| Output reuse: round | 512 × 3, float64 | 1,630.0 | 840.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| diagonal | 1 × 3 | 705.0 | 362.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,475.0 | 1,270.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,000.0 | 10,750.0 | 1.95× faster |
| interp.periodic | 1,024 elements | 51,732.0 | 26,462.5 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,740.0 | 890.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,400.0 | 11,950.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,100.0 | 12,300.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 2,108.0 | 1,074.3 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,950.0 | 12,200.0 | 1.96× faster |
| rad2deg | 3 elements | 384.2 | 195.4 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,300.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,600.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 31,800.0 | 16,100.0 | 1.98× faster |
| subtract | 1,024 elements | 749.0 | 378.0 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 459.8 | 231.5 | 1.99× faster |
| empty | 1,024 elements | 239.5 | 120.4 | 1.99× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,320.0 | 14,725.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,400.0 | 11,750.0 | 1.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,570.0 | 2,795.0 | 1.99× faster |
| degrees | 3 elements | 391.4 | 196.2 | 1.99× faster |
| integer add | 3 elements, int64 | 404.3 | 202.6 | 2.00× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,555.0 | 11,795.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 950.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,045.0 | 1,520.0 | 2.00× faster |
| mod | 1,024 elements | 13,928.0 | 6,934.0 | 2.01× faster |
| bitwise and | 1,024 elements | 1,066.2 | 530.7 | 2.01× faster |
| isscalar | 3 elements | 630.0 | 313.0 | 2.01× faster |
| arcsinh | 3 elements | 451.0 | 224.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,350.0 | 10,600.0 | 2.01× faster |
| nvarray | 1,024 elements | 341.4 | 169.4 | 2.02× faster |
| arcsin | 3 elements | 400.5 | 198.5 | 2.02× faster |
| rint | 1,024 elements | 767.0 | 379.5 | 2.02× faster |
| rint | 3 elements | 404.5 | 200.0 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,720.0 | 850.0 | 2.02× faster |
| Array method: flatten | 3 elements | 272.6 | 134.6 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,700.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,600.0 | 2.03× faster |
| square | 1,024 elements | 726.0 | 358.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| remainder | 1,024 elements | 14,092.5 | 6,940.1 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,000.0 | 2.03× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 480.0 | 2.04× faster |
| sin out | 8 elements | 470.0 | 230.0 | 2.04× faster |
| radians | 3 elements | 385.9 | 188.8 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,750.0 | 3,300.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,700.0 | 10,600.0 | 2.05× faster |
| power | 1,024 elements | 16,749.5 | 8,171.9 | 2.05× faster |
| sinh | 3 elements | 432.5 | 211.0 | 2.05× faster |
| bitwise xor | 1,024 elements | 1,120.2 | 546.5 | 2.05× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Array method: copy | 3 elements | 270.9 | 132.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,500.0 | 11,400.0 | 2.06× faster |
| multiply | 1,024 elements | 757.0 | 367.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 1,084.5 | 525.7 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,850.0 | 2.07× faster |
| logical xor | 3 elements | 421.2 | 203.4 | 2.07× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| normalize | 1,024 elements | 3,489.8 | 1,679.4 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| not equal | 1,024 elements | 682.4 | 327.2 | 2.09× faster |
| pow | 1,024 elements | 16,713.0 | 8,010.2 | 2.09× faster |
| fmin.different | 3 elements | 424.0 | 203.0 | 2.09× faster |
| deg2rad | 3 elements | 396.5 | 189.4 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,700.0 | 11,300.0 | 2.10× faster |
| Array method: min | 1,024 elements | 930.6 | 443.7 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 2,325.4 | 1,105.8 | 2.10× faster |
| logical or | 3 elements | 423.5 | 201.2 | 2.10× faster |
| var | 3 elements | 10,206.0 | 4,848.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 380.0 | 2.11× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 460.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,350.0 | 640.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,867.0 | 6,560.6 | 2.11× faster |
| less equal | 1,024 elements | 712.0 | 336.8 | 2.11× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,148.2 | 542.3 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| log1p | 3 elements | 396.5 | 187.0 | 2.12× faster |
| expm1 | 3 elements | 409.5 | 193.0 | 2.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,175.0 | 15,145.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 436.7 | 205.3 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,750.0 | 2,700.0 | 2.13× faster |
| arctan | 3 elements | 391.0 | 183.5 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,900.0 | 9,300.0 | 2.14× faster |
| array | 3 elements | 406.0 | 189.6 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 447.9 | 208.8 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 406.4 | 189.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| fromiter | 3 elements | 697.0 | 323.0 | 2.16× faster |
| log2 | 3 elements | 417.0 | 193.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,800.0 | 8,700.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 406.1 | 187.8 | 2.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 430.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,095.0 | 505.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| log10 | 3 elements | 419.0 | 192.5 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,150.0 | 1,900.0 | 2.18× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,160.8 | 531.0 | 2.19× faster |
| arctan2 | 3 elements | 464.8 | 212.3 | 2.19× faster |
| signbit | 3 elements | 401.0 | 183.0 | 2.19× faster |
| log | 3 elements | 423.0 | 193.0 | 2.19× faster |
| exp | 3 elements | 423.5 | 193.0 | 2.19× faster |
| atleast 2d | 1,024 elements | 616.5 | 280.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 3,000.0 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,540.0 | 700.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,600.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| atleast 2d | 3 elements | 616.0 | 278.5 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 30,750.0 | 13,900.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 6,303.7 | 2,848.6 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| integer less | 1,024 elements, int64 | 767.4 | 343.9 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 1,500.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,500.0 | 4,700.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,520.0 | 680.0 | 2.24× faster |
| matmul | 1,024 elements | 1,098.7 | 490.3 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,300.0 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 965.0 | 430.0 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,305.0 | 2,360.0 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 841.9 | 374.2 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 3,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| nanmax | 1,024 elements, finite/NaN | 3,246.0 | 1,440.5 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,150.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 500.0 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 500.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,350.0 | 9,000.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,250.0 | 12,050.0 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 2,600.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,600.0 | 2.27× faster |
| cumprod | 1,024 elements | 4,944.5 | 2,177.3 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,450.0 | 4,600.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,950.0 | 12,300.0 | 2.27× faster |
| left shift | 3 elements | 419.5 | 184.3 | 2.28× faster |
| operator.xor | 1,024 elements | 1,184.4 | 520.3 | 2.28× faster |
| Array method: astype | 1,024 elements | 1,010.5 | 443.7 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| isinf | 1,024 elements | 708.0 | 310.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 8,500.0 | 2.28× faster |
| isfinite | 3 elements | 404.0 | 177.0 | 2.28× faster |
| right shift | 3 elements | 402.0 | 175.9 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,800.0 | 9,100.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 410.7 | 179.6 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,540.0 | 2,420.0 | 2.29× faster |
| integer power | 3 elements, int64 | 410.2 | 178.8 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 11,850.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 445.3 | 193.6 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 785.7 | 341.3 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 860.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 3,300.0 | 2.30× faster |
| nanmin | 1,024 elements, finite/NaN | 3,256.0 | 1,406.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 423.0 | 182.5 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 11,800.0 | 2.32× faster |
| argmax | 1,024 elements | 1,245.5 | 535.0 | 2.33× faster |
| dot | 1,024 elements | 881.3 | 378.3 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| integer remainder | 3 elements, int64 | 425.8 | 182.3 | 2.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,660.0 | 710.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 8,600.0 | 2.34× faster |
| isnan | 3 elements | 390.5 | 166.5 | 2.35× faster |
| bitwise xor | 3 elements | 414.6 | 176.7 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,150.0 | 2.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,740.0 | 740.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| integer greater | 3 elements, int64 | 435.1 | 184.9 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,100.0 | 11,500.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,600.0 | 11,700.0 | 2.36× faster |
| integer not equal | 3 elements, int64 | 408.6 | 173.1 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 443.6 | 187.5 | 2.37× faster |
| bitwise and | 3 elements | 423.7 | 179.0 | 2.37× faster |
| bitwise or | 3 elements | 417.5 | 176.3 | 2.37× faster |
| Output reuse: amax | 512 × 3, float64 | 16,145.0 | 6,810.0 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,200.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: amin | 512 × 3, float64 | 16,020.0 | 6,735.0 | 2.38× faster |
| hypot | 3 elements | 424.4 | 178.4 | 2.38× faster |
| integer less | 3 elements, int64 | 414.7 | 174.2 | 2.38× faster |
| isinf | 3 elements | 387.5 | 162.5 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,550.0 | 11,550.0 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 900.0 | 2.39× faster |
| ceil | 3 elements | 403.3 | 168.7 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,800.0 | 8,700.0 | 2.39× faster |
| minimum | 3 elements | 432.0 | 180.5 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,650.0 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 416.1 | 173.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,350.0 | 11,400.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 250.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| copy | 3 elements | 510.0 | 212.5 | 2.40× faster |
| less equal | 3 elements | 432.1 | 179.9 | 2.40× faster |
| floor | 3 elements | 402.1 | 167.4 | 2.40× faster |
| logical and | 3 elements | 425.7 | 176.9 | 2.41× faster |
| not equal | 3 elements | 419.0 | 174.1 | 2.41× faster |
| around.decimals | 3 elements | 2,691.0 | 1,117.5 | 2.41× faster |
| Array method: astype | 3 elements | 367.0 | 152.4 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,985.0 | 2,070.0 | 2.41× faster |
| bincount | 3 elements | 497.5 | 206.5 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| less | 3 elements | 433.3 | 178.8 | 2.42× faster |
| greater | 3 elements | 435.7 | 179.5 | 2.43× faster |
| greater equal | 3 elements | 440.6 | 181.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| maximum | 3 elements | 433.0 | 178.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,500.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,500.0 | 2.44× faster |
| integer equal | 1,024 elements, int64 | 712.3 | 291.8 | 2.44× faster |
| arccos | 3 elements | 404.5 | 165.7 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 900.0 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 710.0 | 290.0 | 2.45× faster |
| equal | 3 elements | 434.2 | 177.2 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,550.0 | 2.45× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| integer less equal | 3 elements, int64 | 424.5 | 172.2 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,480.0 | 600.0 | 2.47× faster |
| squeeze | 1 × 16 × 64 | 355.5 | 144.0 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 459.1 | 185.9 | 2.47× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| round.decimals | 3 elements | 2,764.5 | 1,118.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| column stack | 1,024 elements | 3,635.5 | 1,466.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 2,500.0 | 2.48× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,540.0 | 1,020.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 8,000.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 280.0 | 2.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 390.0 | 2.50× faster |
| integer greater | 1,024 elements, int64 | 837.4 | 333.8 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| concatenate | 1,024 elements | 1,316.0 | 520.5 | 2.53× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,047.9 | 413.6 | 2.53× faster |
| integer maximum | 3 elements, int64 | 423.7 | 167.0 | 2.54× faster |
| transpose | 1 × 3 | 375.5 | 148.0 | 2.54× faster |
| integer operator.less | 1,024 elements, int64 | 896.7 | 352.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,850.0 | 7,800.0 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: less | 512 × 3, float64 | 995.0 | 390.0 | 2.55× faster |
| operator.divmod | 3 elements | 1,128.2 | 441.5 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| concatenate | 3 elements | 768.0 | 300.5 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,350.0 | 10,700.0 | 2.56× faster |
| integer not equal | 1,024 elements, int64 | 760.1 | 297.3 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 6,530.0 | 2,550.0 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,050.0 | 800.0 | 2.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,050.0 | 800.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| reshape | 1,024 elements | 733.0 | 285.0 | 2.57× faster |
| Array method: copy | 1,024 elements | 516.7 | 200.8 | 2.57× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,650.0 | 11,100.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| integer equal | 3 elements, int64 | 418.0 | 161.8 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,750.0 | 11,100.0 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 466.2 | 179.6 | 2.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 889.1 | 342.3 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 53,900.0 | 20,750.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| Array method: flatten | 1,024 elements | 524.6 | 201.6 | 2.60× faster |
| operator.matmul | 1,024 elements | 1,008.5 | 387.5 | 2.60× faster |
| transpose | 16 × 64 | 371.5 | 142.5 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| tan | 3 elements | 399.6 | 153.0 | 2.61× faster |
| sin | 3 elements | 395.1 | 151.0 | 2.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 600.0 | 2.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,850.0 | 1,470.0 | 2.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 468.3 | 178.8 | 2.62× faster |
| integer operator.greater | 1,024 elements, int64 | 906.1 | 345.4 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| bitwise not | 3 elements | 389.9 | 148.5 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,750.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,700.0 | 2.63× faster |
| operator.floordiv | 3 elements | 478.4 | 181.9 | 2.63× faster |
| bitwise invert | 3 elements | 391.5 | 148.8 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| cos | 3 elements | 396.9 | 150.8 | 2.63× faster |
| count nonzero | 3 elements | 301.5 | 114.5 | 2.63× faster |
| arange | 3 elements | 478.6 | 181.6 | 2.64× faster |
| result type | 1,024 elements | 216.6 | 81.9 | 2.64× faster |
| integer positive | 3 elements, int64 | 389.6 | 147.3 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| nonzero | 3 elements | 560.0 | 211.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,750.0 | 2.66× faster |
| invert | 3 elements | 392.7 | 147.3 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place floor divide | 3 elements | 1,200.0 | 450.0 | 2.67× faster |
| shape | 3 elements | 228.0 | 85.5 | 2.67× faster |
| positive | 3 elements | 394.2 | 147.7 | 2.67× faster |
| result type | 3 elements | 218.6 | 81.8 | 2.67× faster |
| squared length | 1,024 elements | 973.3 | 364.2 | 2.67× faster |
| logical not | 3 elements | 399.4 | 149.4 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,900.0 | 4,450.0 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 2,500.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,100.0 | 10,100.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| shape | 1,024 elements | 228.5 | 85.0 | 2.69× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,230.0 | 1,570.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,800.0 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,850.0 | 1,800.0 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 464.0 | 171.5 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| integer negative | 3 elements, int64 | 394.6 | 145.6 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| unravel index | 3 elements | 832.0 | 305.5 | 2.72× faster |
| sign | 3 elements | 401.0 | 147.2 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 925.2 | 339.1 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.0 | 10,000.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,200.0 | 9,950.0 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 5,850.0 | 2.74× faster |
| operator.left shift | 3 elements | 456.8 | 166.9 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,700.0 | 2.74× faster |
| integer operator.negative | 1,024 elements, int64 | 754.4 | 274.5 | 2.75× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,600.0 | 6,400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 800.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 484.4 | 175.2 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| inner | 1,024 elements | 1,126.5 | 406.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,200.0 | 9,800.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 21,695.0 | 7,815.0 | 2.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,500.0 | 6,300.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,650.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,900.0 | 5,700.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| operator.right shift | 3 elements | 457.8 | 164.1 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,250.0 | 6,900.0 | 2.79× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 6,800.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| interp.unordered | 1,024 elements | 42,771.0 | 15,257.0 | 2.80× faster |
| reshape | 3 elements | 713.5 | 254.5 | 2.80× faster |
| bitwise not | 1,024 elements | 1,050.5 | 374.4 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: multiply | 8 × 3, float64 | 675.0 | 240.0 | 2.81× faster |
| integer operator.power | 3 elements, int64 | 476.6 | 169.1 | 2.82× faster |
| invert | 1,024 elements | 1,049.7 | 372.4 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| operator.xor | 3 elements | 455.7 | 160.9 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,550.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 471.2 | 165.9 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| integer minimum | 3 elements, int64 | 416.7 | 146.6 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,000.0 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,440.5 | 504.9 | 2.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,750.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 470.4 | 164.5 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 479.4 | 167.4 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 470.0 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 478.6 | 166.5 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Arguments: searchsorted right | 512 elements | 1,210.0 | 420.0 | 2.88× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 420.0 | 2.88× faster |
| integer abs | 3 elements, int64 | 399.7 | 138.7 | 2.88× faster |
| bitwise invert | 1,024 elements | 1,079.5 | 374.1 | 2.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,225.0 | 770.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,900.0 | 2.89× faster |
| where | 1,024 elements | 2,112.6 | 729.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,550.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,600.0 | 2.91× faster |
| empty like | 1,024 elements | 501.5 | 172.5 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer absolute | 3 elements, int64 | 404.5 | 138.8 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 397.0 | 135.8 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 876.5 | 299.6 | 2.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| integer operator.less equal | 3 elements, int64 | 489.0 | 166.6 | 2.94× faster |
| integer operator.greater equal | 3 elements, int64 | 477.6 | 162.7 | 2.94× faster |
| sqrt | 3 elements | 390.5 | 133.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 850.0 | 2.94× faster |
| integer operator.equal | 1,024 elements, int64 | 859.2 | 291.1 | 2.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,920.0 | 650.0 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 401.7 | 135.8 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 487.5 | 164.8 | 2.96× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 481.4 | 162.5 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,650.0 | 2.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,050.0 | 1,700.0 | 2.97× faster |
| absolute | 3 elements | 405.3 | 136.4 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,850.0 | 2.97× faster |
| abs | 3 elements | 403.0 | 135.5 | 2.97× faster |
| integer subtract | 1,024 elements, int64 | 1,117.6 | 374.6 | 2.98× faster |
| random.rand | 1,024 elements | 7,237.0 | 2,419.0 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 700.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,000.0 | 3.02× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 360.0 | 3.03× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,755.0 | 2,230.0 | 3.03× faster |
| Array protocol: contains | 1,024 int64 elements | 2,440.7 | 803.4 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 388.8 | 127.9 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| negative | 3 elements | 406.9 | 133.7 | 3.04× faster |
| Array method: prod | 3 elements | 690.0 | 226.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| integer operator.invert | 1,024 elements, int64 | 1,081.5 | 353.6 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 394.2 | 128.7 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 700.0 | 3.07× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 650.0 | 3.08× faster |
| Array method: all | 1,024 elements | 2,305.2 | 748.8 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,750.0 | 3.09× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,070.0 | 670.0 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 550.0 | 3.09× faster |
| trunc | 1,024 elements | 1,459.5 | 472.0 | 3.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,157.2 | 373.1 | 3.10× faster |
| Array method: prod | 1,024 elements | 1,804.0 | 581.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 943.5 | 302.5 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,250.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| squared distance | 1,024 elements | 2,190.8 | 698.8 | 3.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 700.0 | 3.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| argmin | 1,024 elements | 1,292.0 | 409.0 | 3.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,000.0 | 3.17× faster |
| indices | 32 × 32 | 4,082.5 | 1,285.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 424.2 | 133.5 | 3.18× faster |
| copy | 1,024 elements | 855.5 | 268.5 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,750.0 | 3.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| array equiv | 3 elements | 1,847.0 | 577.0 | 3.20× faster |
| Arguments: index range | 512 × 3, float64 | 30,060.0 | 9,370.0 | 3.21× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 470.0 | 3.21× faster |
| integer operator.invert | 3 elements, int64 | 419.5 | 130.5 | 3.21× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,015.0 | 3,110.0 | 3.22× faster |
| integer operator.negative | 3 elements, int64 | 425.2 | 131.7 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| eye | 32 × 32 | 1,643.0 | 507.5 | 3.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 960.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 928.0 | 286.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 800.0 | 3.25× faster |
| Arguments: fromiter count | 512 Python integers | 9,265.0 | 2,840.0 | 3.26× faster |
| bool | scalar 1,024 | 278.0 | 85.0 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.0 | 1,750.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| bool | scalar 3 | 278.5 | 84.5 | 3.30× faster |
| operator.divmod | 1,024 elements | 9,062.2 | 2,749.5 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,500.0 | 3.30× faster |
| integer divmod | 1,024 elements, int64 | 8,971.2 | 2,712.8 | 3.31× faster |
| frombuffer.offset | 3 elements | 584.5 | 176.5 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| take | 1,024 elements | 4,395.0 | 1,325.5 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,685.0 | 1,110.0 | 3.32× faster |
| array equal | 3 elements | 1,384.5 | 416.5 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 2,165.0 | 650.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| Array method: min | 3 elements | 687.7 | 206.1 | 3.34× faster |
| unique: return counts | 512 elements | 14,470.0 | 4,330.0 | 3.34× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,700.0 | 1,105.0 | 3.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,100.0 | 2,120.0 | 3.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,535.0 | 4,625.0 | 3.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.0 | 765.0 | 3.36× faster |
| linspace: dtype=float64 | 512 samples | 7,195.0 | 2,140.0 | 3.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,785.0 | 530.0 | 3.37× faster |
| vstack | 1,024 elements | 3,270.5 | 970.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| array equal | 1,024 elements | 2,074.5 | 614.0 | 3.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,100.0 | 2,100.0 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 360.0 | 3.39× faster |
| fromiter | 1,024 elements | 17,970.0 | 5,300.0 | 3.39× faster |
| integer operator.absolute | 3 elements, int64 | 422.7 | 124.4 | 3.40× faster |
| 3D vector negation | pre-existing rows | 410.7 | 120.8 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| bincount | 1,024 elements | 1,589.0 | 467.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| divmod | 1,024 elements | 14,525.5 | 4,261.1 | 3.41× faster |
| count nonzero | 1,024 elements | 1,015.0 | 297.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| frombuffer.offset | 1,024 elements | 576.5 | 167.5 | 3.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 440.0 | 3.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,460.0 | 710.0 | 3.46× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Array method: max | 3 elements | 687.8 | 197.5 | 3.48× faster |
| 2D vector negation | pre-existing rows | 402.9 | 115.5 | 3.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 22,000.0 | 6,300.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,575.0 | 450.0 | 3.50× faster |
| integer add | 1,024 elements, int64 | 1,051.8 | 299.7 | 3.51× faster |
| moveaxis | 16 × 64 | 2,380.0 | 678.0 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,370.0 | 675.0 | 3.51× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.5 | 103.5 | 3.51× faster |
| fliplr | 3 elements | 431.0 | 122.5 | 3.52× faster |
| Output reuse: sum | 512 × 3, float64 | 7,320.0 | 2,080.0 | 3.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,800.0 | 2,500.0 | 3.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 1,900.0 | 3.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 450.0 | 3.53× faster |
| divmod | 3 elements | 1,121.9 | 316.8 | 3.54× faster |
| linspace: dtype=bool | 512 samples | 8,110.0 | 2,290.0 | 3.54× faster |
| column stack | 3 elements | 2,306.5 | 651.0 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 955.6 | 269.6 | 3.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,530.0 | 430.0 | 3.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,085.0 | 1,985.0 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 968.2 | 271.1 | 3.57× faster |
| operator.floordiv | 1,024 elements | 7,916.1 | 2,215.3 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,800.0 | 3.58× faster |
| random.uniform | 1,024 elements | 9,357.5 | 2,606.0 | 3.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,535.0 | 705.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 975.5 | 271.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 959.6 | 266.3 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 951.5 | 263.8 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 995.3 | 275.7 | 3.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,619.0 | 9,305.4 | 3.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,110.0 | 860.0 | 3.62× faster |
| linspace: retstep=True | 512 samples | 6,500.0 | 1,790.0 | 3.63× faster |
| fliplr | 1,024 elements | 445.0 | 122.5 | 3.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 220.0 | 3.64× faster |
| random.rand | 3 elements | 684.0 | 188.0 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 994.7 | 273.0 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 8,785.0 | 2,410.0 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 958.0 | 262.2 | 3.65× faster |
| isclose | 1,024 elements | 19,817.0 | 5,423.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 980.9 | 268.2 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,800.0 | 490.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,700.0 | 3.68× faster |
| array equiv | 1,024 elements | 2,571.0 | 699.0 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,012.6 | 275.2 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,280.0 | 3.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,230.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,500.0 | 3.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,520.0 | 680.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 1,900.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,000.6 | 269.3 | 3.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,900.0 | 780.0 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,015.0 | 272.8 | 3.72× faster |
| ptp | 1,024 elements | 3,049.0 | 818.5 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.0 | 970.0 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,770.0 | 740.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,005.7 | 268.5 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| cumsum | 1,024 elements | 3,850.0 | 1,026.0 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 980.0 | 3.76× faster |
| diff | 3 elements | 2,230.5 | 593.5 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,750.0 | 3.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,935.0 | 780.0 | 3.76× faster |
| identity | 32 × 32 | 2,213.0 | 587.5 | 3.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,070.0 | 815.0 | 3.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,300.0 | 3.77× faster |
| vstack | 3 elements | 2,489.0 | 660.0 | 3.77× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 18,550.0 | 4,900.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| diag | 32 elements | 1,655.5 | 435.0 | 3.81× faster |
| Array protocol: iter | 1,024 int64 elements | 33,295.0 | 8,741.0 | 3.81× faster |
| ix  | 1,024 elements | 2,251.7 | 590.2 | 3.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 325.0 | 3.82× faster |
| diag | 3 elements | 1,282.0 | 335.5 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,009.9 | 264.1 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,000.0 | 3,900.0 | 3.85× faster |
| integer floor divide | 1,024 elements, int64 | 8,640.1 | 2,243.6 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| flatnonzero | 3 elements | 1,126.5 | 292.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 965.3 | 250.2 | 3.86× faster |
| Array method: any | 3 elements | 1,424.0 | 368.5 | 3.86× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,550.0 | 3,500.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| int64 | scalar 3 | 322.5 | 83.0 | 3.89× faster |
| ix  | 3 elements | 2,240.5 | 576.4 | 3.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,170.0 | 3.89× faster |
| trace | 32 × 32 | 1,229.0 | 316.0 | 3.89× faster |
| amin | 1,024 elements | 1,628.5 | 418.5 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 1,400.0 | 3.89× faster |
| eye | 2 × 2 | 1,426.0 | 366.0 | 3.90× faster |
| linspace: endpoint=False | 512 samples | 5,620.0 | 1,440.0 | 3.90× faster |
| intp | scalar 1,024 | 324.5 | 83.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 994.4 | 254.3 | 3.91× faster |
| unique: return index | 512 elements | 16,860.0 | 4,295.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,350.0 | 3,400.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,385.0 | 3,405.0 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 290.0 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 737.2 | 187.4 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 772.3 | 196.3 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| stack | 1,024 elements | 3,430.1 | 869.7 | 3.94× faster |
| int64 | scalar 1,024 | 326.0 | 82.5 | 3.95× faster |
| intp | scalar 3 | 328.0 | 83.0 | 3.95× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 315.0 | 3.97× faster |
| positive | 1,024 elements | 858.2 | 215.4 | 3.98× faster |
| Array protocol: iter | 3 int64 elements | 618.1 | 155.1 | 3.99× faster |
| moveaxis | 1 × 3 | 2,565.5 | 643.0 | 3.99× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 736.1 | 184.3 | 3.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,190.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,650.0 | 3,900.0 | 4.01× faster |
| amax | 1,024 elements | 1,665.6 | 413.5 | 4.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 1,750.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 742.1 | 184.2 | 4.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,110.0 | 1,020.0 | 4.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 5,200.0 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 875.5 | 216.6 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 741.0 | 182.8 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| integer operator.add | 1,024 elements, int64 | 1,222.8 | 300.2 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 767.9 | 188.3 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,050.0 | 5,400.0 | 4.08× faster |
| distance | 1,024 elements | 3,086.1 | 755.1 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,500.0 | 3,300.0 | 4.09× faster |
| allclose | 1,024 elements | 21,803.0 | 5,329.5 | 4.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 5,400.0 | 4.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 6,200.0 | 4.10× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 200.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,550.0 | 3,300.0 | 4.11× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 900.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 776.5 | 188.1 | 4.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,950.0 | 5,800.0 | 4.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 3,800.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,500.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 777.1 | 187.9 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 739.7 | 178.4 | 4.15× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,150.0 | 1,000.0 | 4.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 330.0 | 4.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 3,200.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 735.7 | 176.8 | 4.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 747.5 | 179.6 | 4.16× faster |
| ravel multi index | 3 elements | 1,078.5 | 259.0 | 4.16× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 5,100.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| clip | 1,024 elements | 2,916.4 | 699.5 | 4.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 400.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 5,100.0 | 4.18× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,640.0 | 630.0 | 4.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 195.0 | 4.21× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 5,200.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| cross | 1,024 × 3 | 27,194.0 | 6,443.0 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 5,400.0 | 4.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 3,500.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 777.1 | 183.6 | 4.23× faster |
| take | 3 elements | 1,062.5 | 251.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| rollaxis | 16 × 64 | 757.0 | 178.5 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,150.0 | 3,100.0 | 4.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,315.0 | 310.0 | 4.24× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,485.0 | 350.0 | 4.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,100.0 | 4.26× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,300.0 | 4.26× faster |
| identity | 2 × 2 | 1,715.5 | 402.5 | 4.26× faster |
| rollaxis | 1 × 3 | 778.0 | 182.5 | 4.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,500.0 | 3,400.0 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 776.3 | 181.9 | 4.27× faster |
| 2D vector addition | existing row, tuple as left operand | 759.4 | 177.2 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,600.0 | 3,400.0 | 4.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 2,300.0 | 4.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,380.0 | 320.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| integer positive | 1,024 elements, int64 | 932.5 | 215.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 777.8 | 179.3 | 4.34× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,870.0 | 430.0 | 4.35× faster |
| all | 1,024 elements | 3,043.5 | 699.5 | 4.35× faster |
| right shift | 1,024 elements | 1,829.4 | 419.9 | 4.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| trace | 1 × 3 | 1,242.5 | 285.0 | 4.36× faster |
| broadcast arrays | 1,024 elements | 1,391.5 | 319.0 | 4.36× faster |
| degrees | 1,024 elements | 2,097.2 | 479.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 650.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 793.8 | 180.9 | 4.39× faster |
| rad2deg | 1,024 elements | 2,102.6 | 478.4 | 4.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 1,500.0 | 4.40× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,345.0 | 1,660.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,150.0 | 3,400.0 | 4.46× faster |
| isneginf | 1,024 elements | 2,562.5 | 575.0 | 4.46× faster |
| expand dims | 1,024 elements | 1,493.0 | 335.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 650.0 | 4.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,950.0 | 4,000.0 | 4.49× faster |
| integer divide | 3 elements, int64 | 951.5 | 211.7 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: take clip | 512 × 3, float64 | 6,605.0 | 1,465.0 | 4.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,550.0 | 1,450.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,000.0 | 1,770.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| full like | 3 elements | 1,191.0 | 262.0 | 4.55× faster |
| diff | 1,024 elements | 3,076.5 | 676.5 | 4.55× faster |
| integer true divide | 3 elements, int64 | 956.8 | 210.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,515.0 | 550.0 | 4.57× faster |
| meshgrid | two 32-element vectors | 13,586.5 | 2,954.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| prod | 1,024 elements | 2,597.5 | 564.5 | 4.60× faster |
| broadcast arrays | 3 elements | 1,513.0 | 328.0 | 4.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 3,400.0 | 4.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 3,400.0 | 4.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 3,400.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,850.0 | 4,700.0 | 4.65× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,300.0 | 4.65× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,260.0 | 700.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 685.0 | 4.67× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 5,200.0 | 4.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 3,400.0 | 4.68× faster |
| Output reuse: stack | 8 × 3, float64 | 3,020.0 | 645.0 | 4.68× faster |
| full | 3 elements | 893.5 | 190.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,050.0 | 4,700.0 | 4.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,930.0 | 410.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 2,800.0 | 4.71× faster |
| expand dims | 3 elements | 1,486.0 | 315.0 | 4.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,220.0 | 470.0 | 4.72× faster |
| left shift | 1,024 elements | 1,598.4 | 337.9 | 4.73× faster |
| matmul | 3 elements | 927.0 | 195.9 | 4.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.0 | 2,800.0 | 4.73× faster |
| around | 1,024 elements | 1,693.5 | 357.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,815.0 | 2,050.0 | 4.79× faster |
| round | 1,024 elements | 1,635.2 | 341.0 | 4.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 460.0 | 4.80× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| where | 3 elements | 924.7 | 192.0 | 4.82× faster |
| outer | 1,024 elements | 16,266.0 | 3,369.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,550.0 | 320.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,790.0 | 2,220.0 | 4.86× faster |
| vecdot | 3 elements | 852.0 | 175.0 | 4.87× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,970.0 | 1,635.0 | 4.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| interp.unordered | 3 elements | 976.0 | 199.5 | 4.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,245.0 | 2,090.0 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| broadcast shapes | 3 elements | 1,317.0 | 267.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| determinant | 32 × 32 | 10,713.0 | 2,170.2 | 4.94× faster |
| interp | 3 elements | 1,016.0 | 205.0 | 4.96× faster |
| integer operator.positive | 1,024 elements, int64 | 975.6 | 196.8 | 4.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,450.0 | 1,300.0 | 4.96× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 540.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 1,400.0 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,400.0 | 4.96× faster |
| linalg.det | 32 × 32 | 10,793.0 | 2,171.2 | 4.97× faster |
| flatnonzero | 1,024 elements | 4,894.5 | 984.0 | 4.97× faster |
| operator.right shift | 1,024 elements | 2,075.7 | 415.9 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,550.0 | 5,100.0 | 5.01× faster |
| stack | 3 elements | 2,736.8 | 545.6 | 5.02× faster |
| nonzero | 1,024 elements | 4,563.5 | 909.5 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 4,500.0 | 5.04× faster |
| broadcast shapes | 1,024 elements | 1,417.0 | 280.0 | 5.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,075.0 | 410.0 | 5.06× faster |
| full like | 1,024 elements | 1,531.5 | 302.5 | 5.06× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,850.0 | 5,500.0 | 5.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 4,400.0 | 5.09× faster |
| full | 1,024 elements | 1,202.5 | 236.0 | 5.10× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,470.0 | 680.0 | 5.10× faster |
| searchsorted | 1,024 elements | 16,391.5 | 3,209.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,100.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 1,350.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,730.0 | 1,495.0 | 5.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 2,300.0 | 5.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,645.0 | 510.0 | 5.19× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 210.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,820.0 | 5,900.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| repeat | 3 elements | 1,080.5 | 206.5 | 5.23× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,100.0 | 2,500.0 | 5.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.0 | 660.0 | 5.24× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 400.0 | 5.25× faster |
| broadcast to | 3 elements | 2,364.5 | 449.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 1,300.0 | 5.27× faster |
| integer operator.true divide | 3 elements, int64 | 1,041.6 | 196.6 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Array protocol: repr | 1,024 int64 elements | 33,350.0 | 6,280.4 | 5.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,250.0 | 4,000.0 | 5.31× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,680.0 | 690.0 | 5.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,910.0 | 5,790.0 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,100.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,000.0 | 5.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,540.0 | 660.0 | 5.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,100.0 | 3,000.0 | 5.37× faster |
| Output reuse: std | 512 × 3, float64 | 30,115.0 | 5,605.0 | 5.37× faster |
| integer operator.matmul | 3 elements, int64 | 928.8 | 172.7 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 1,250.0 | 5.40× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| operator.left shift | 1,024 elements | 1,686.8 | 311.3 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 1,300.0 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 4,000.0 | 5.44× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,995.0 | 550.0 | 5.45× faster |
| Arguments: std correction | 512 × 3, float64 | 30,695.0 | 5,630.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| broadcast to | 1,024 elements | 2,504.0 | 458.0 | 5.47× faster |
| argmax | 3 elements | 993.5 | 181.0 | 5.49× faster |
| Array method: mean | 1,024 elements | 2,852.0 | 519.5 | 5.49× faster |
| Output reuse: mean | 512 × 3, float64 | 10,830.0 | 1,970.0 | 5.50× faster |
| hypot | 1,024 elements | 5,346.7 | 972.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 780.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,800.0 | 2,500.0 | 5.52× faster |
| Arguments: var correction | 512 × 3, float64 | 29,100.0 | 5,255.0 | 5.54× faster |
| argmin | 3 elements | 1,075.0 | 192.5 | 5.58× faster |
| hstack | 1,024 elements | 2,517.0 | 450.7 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 3,950.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,000.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.0 | 800.0 | 5.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,750.0 | 5,300.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| fabs | 1,024 elements | 2,487.5 | 438.0 | 5.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 2,900.0 | 5.69× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 2,800.0 | 5.71× faster |
| searchsorted | 3 elements | 1,104.0 | 193.0 | 5.72× faster |
| isposinf | 1,024 elements | 3,362.5 | 587.5 | 5.72× faster |
| Array method: sum | 3 elements | 664.8 | 116.0 | 5.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,700.0 | 5.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,250.0 | 740.0 | 5.74× faster |
| meshgrid | two 3-element vectors | 12,017.5 | 2,088.5 | 5.75× faster |
| Output reuse: var | 512 × 3, float64 | 29,035.0 | 5,045.0 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 2,900.0 | 5.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,565.0 | 2,180.0 | 5.76× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 210.0 | 5.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,755.0 | 5,110.0 | 5.82× faster |
| sum | 1,024 elements | 1,726.7 | 294.6 | 5.86× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,250.0 | 2,600.0 | 5.87× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,585.0 | 1,630.0 | 5.88× faster |
| Output reuse: prod | 512 × 3, float64 | 6,560.0 | 1,115.0 | 5.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D vector cross product | pre-existing rows | 458.3 | 77.4 | 5.92× faster |
| Arguments: unique equal nan | 512 elements | 14,525.0 | 2,450.0 | 5.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,650.0 | 3,650.0 | 5.93× faster |
| interp | 1,024 elements | 7,885.5 | 1,315.5 | 5.99× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,185.0 | 3,020.0 | 6.02× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,825.0 | 12,710.0 | 6.04× faster |
| random.randint | 1,024 elements | 12,846.5 | 2,123.0 | 6.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 900.0 | 6.06× faster |
| array | 1,024 elements | 36,872.0 | 6,084.1 | 6.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,107.5 | 4,137.5 | 6.07× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,580.0 | 260.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,445.0 | 12,240.0 | 6.08× faster |
| Output reuse: stack | 512 × 3, float64 | 7,850.0 | 1,290.0 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,750.0 | 1,600.0 | 6.09× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| argsort | 3 elements, non-monotonic | 1,224.0 | 200.5 | 6.10× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,760.0 | 1,270.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 735.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,800.0 | 1,600.0 | 6.13× faster |
| deg2rad | 1,024 elements | 2,088.4 | 338.7 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,617.0 | 3,340.5 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,600.0 | 6.19× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 210.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| radians | 1,024 elements | 2,061.4 | 331.1 | 6.23× faster |
| around | 3 elements | 1,135.5 | 181.5 | 6.26× faster |
| ravel multi index | 1,024 elements | 6,043.5 | 962.5 | 6.28× faster |
| array split | 1,024 elements | 7,007.5 | 1,116.0 | 6.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,960.0 | 3,780.0 | 6.34× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,240.0 | 510.0 | 6.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,700.0 | 3,100.0 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 1,600.0 | 6.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 3,000.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,680.0 | 10,860.0 | 6.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,280.0 | 510.0 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 2,220.0 | 345.0 | 6.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,600.0 | 6.44× faster |
| repeat | 1,024 elements | 6,873.0 | 1,067.5 | 6.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,550.0 | 550.0 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 2,270.0 | 350.0 | 6.49× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 225.0 | 6.49× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,080.0 | 1,090.0 | 6.50× faster |
| zeros like: dtype=int | 8 elements | 1,300.0 | 200.0 | 6.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,855.0 | 3,040.0 | 6.53× faster |
| Array method: all | 3 elements | 1,312.1 | 199.8 | 6.57× faster |
| split | 1,024 elements | 7,877.5 | 1,196.5 | 6.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,935.0 | 3,015.0 | 6.61× faster |
| split | 3 elements | 6,895.0 | 1,041.0 | 6.62× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,710.0 | 1,010.0 | 6.64× faster |
| zeros like: dtype=float | 512 elements | 1,495.0 | 225.0 | 6.64× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,000.0 | 3,000.0 | 6.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 900.0 | 6.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,000.0 | 900.0 | 6.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,000.0 | 6.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,100.0 | 6.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,170.0 | 9,635.0 | 6.76× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,300.0 | 3,000.0 | 6.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,570.0 | 970.0 | 6.77× faster |
| array split | 3 elements | 6,345.0 | 933.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 2,800.0 | 6.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,000.0 | 3,500.0 | 6.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,710.0 | 540.0 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,465.0 | 940.0 | 6.88× faster |
| argwhere | 1,024 elements | 7,687.9 | 1,111.0 | 6.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Array method: mean | 3 elements | 2,423.5 | 345.5 | 7.01× faster |
| ones | 1,024 elements | 1,299.7 | 184.4 | 7.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,750.0 | 2,800.0 | 7.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,630.0 | 370.0 | 7.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,020.0 | 700.0 | 7.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,840.0 | 4,850.0 | 7.18× faster |
| std | 1,024 elements | 12,454.0 | 1,728.0 | 7.21× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,250.0 | 450.0 | 7.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,010.0 | 690.0 | 7.26× faster |
| Arguments: unique options | 512 elements | 35,600.0 | 4,890.0 | 7.28× faster |
| Output reuse: sum | 8 × 3, float64 | 2,045.0 | 280.0 | 7.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,100.0 | 3,700.0 | 7.32× faster |
| Array method: any | 1,024 elements | 2,689.5 | 366.0 | 7.35× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,015.0 | 680.0 | 7.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,305.0 | 1,120.0 | 7.42× faster |
| sin | 1,024 elements | 4,319.2 | 582.4 | 7.42× faster |
| cos | 1,024 elements | 4,355.4 | 586.4 | 7.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,370.0 | 855.0 | 7.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,945.0 | 260.0 | 7.48× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,320.0 | 440.0 | 7.55× faster |
| ones like | 3 elements | 1,393.5 | 184.5 | 7.55× faster |
| zeros like | 1,024 elements | 1,379.2 | 182.4 | 7.56× faster |
| prod | 3 elements | 1,400.0 | 184.5 | 7.59× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,090.0 | 670.0 | 7.60× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,535.0 | 860.0 | 7.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 3,450.0 | 7.65× faster |
| round | 3 elements | 1,129.7 | 147.3 | 7.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,920.0 | 250.0 | 7.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 440.0 | 7.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,100.0 | 3,500.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,785.0 | 230.0 | 7.76× faster |
| Output reuse: prod | 8 × 3, float64 | 2,035.0 | 260.0 | 7.83× faster |
| nansum | 1,024 elements, finite/NaN | 10,422.5 | 1,323.0 | 7.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,970.0 | 630.0 | 7.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,800.0 | 3,250.0 | 7.94× faster |
| ones | 3 elements | 974.6 | 121.9 | 8.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,300.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 180.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,260.0 | 280.0 | 8.07× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 325,640.0 | 40,215.0 | 8.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| inner | 3 elements | 1,021.0 | 123.0 | 8.30× faster |
| ones like | 1,024 elements | 1,942.0 | 232.5 | 8.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,050.0 | 1,800.0 | 8.36× faster |
| isneginf | 3 elements | 1,398.0 | 166.5 | 8.40× faster |
| cumsum | 3 elements | 1,448.0 | 171.0 | 8.47× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,910.0 | 225.0 | 8.49× faster |
| zeros like | 3 elements | 1,065.2 | 124.7 | 8.54× faster |
| Arguments: interp period | 8 elements | 11,585.0 | 1,350.0 | 8.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,630.0 | 655.0 | 8.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,175.0 | 250.0 | 8.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| outer | 3 elements | 2,127.0 | 243.0 | 8.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 500.0 | 8.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| mean | 1,024 elements | 3,500.0 | 397.5 | 8.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,080.0 | 6,475.0 | 8.82× faster |
| hstack | 3 elements | 1,773.3 | 201.1 | 8.82× faster |
| Output reuse: any | 8 × 3, float64 | 2,210.0 | 250.0 | 8.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.0 | 190.0 | 8.84× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,395.0 | 6,450.0 | 8.90× faster |
| indices | 2 × 2 | 2,914.5 | 326.5 | 8.93× faster |
| Output reuse: all | 8 × 3, float64 | 2,235.0 | 250.0 | 8.94× faster |
| clip | 3 elements | 2,172.2 | 242.3 | 8.96× faster |
| any | 3 elements | 2,191.0 | 243.5 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| unique: return index | 8 elements | 5,940.0 | 660.0 | 9.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,060.0 | 665.0 | 9.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,740.0 | 190.0 | 9.16× faster |
| Output reuse: take | 8 × 3, float64 | 1,940.0 | 210.0 | 9.24× faster |
| linspace | 1,024 elements | 6,884.4 | 735.1 | 9.37× faster |
| dot | 3 elements | 767.6 | 81.3 | 9.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,110.0 | 6,345.0 | 9.47× faster |
| ptp | 3 elements | 2,481.5 | 261.5 | 9.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,700.0 | 600.0 | 9.50× faster |
| sum | 3 elements | 1,369.1 | 143.9 | 9.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,500.0 | 6,460.0 | 9.52× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,725.0 | 600.0 | 9.54× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,690.0 | 6,255.0 | 9.54× faster |
| amax | 3 elements | 1,326.6 | 138.6 | 9.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 500.0 | 9.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,400.0 | 1,600.0 | 9.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,850.0 | 500.0 | 9.70× faster |
| random.uniform | 3 elements | 2,244.0 | 231.0 | 9.71× faster |
| amin | 3 elements | 1,349.7 | 138.9 | 9.72× faster |
| 2D vector dot product | pre-existing rows | 732.3 | 75.2 | 9.74× faster |
| diagflat | 32 elements | 5,021.0 | 515.5 | 9.74× faster |
| 3D vector dot product | pre-existing rows | 738.2 | 75.6 | 9.76× faster |
| interp.periodic | 3 elements | 11,923.5 | 1,211.0 | 9.85× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,755.0 | 480.0 | 9.91× faster |
| operator.matmul | 3 elements | 1,294.5 | 130.5 | 9.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,300.0 | 6,070.0 | 9.93× faster |
| linspace: dtype=int64 | 8 samples | 7,165.0 | 720.0 | 9.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,980.0 | 6,010.0 | 9.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,820.0 | 180.0 | 10.11× faster |
| tile | 1,024 elements | 3,470.5 | 342.5 | 10.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 500.0 | 10.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,260.0 | 220.0 | 10.27× faster |
| unique: axis=0, return counts | 512 × 2 | 233,775.0 | 22,705.0 | 10.30× faster |
| tan | 1,024 elements | 6,431.2 | 620.7 | 10.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,065.0 | 680.0 | 10.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,095.0 | 2,030.0 | 10.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,795.0 | 5,750.0 | 10.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,230.0 | 2,030.0 | 10.46× faster |
| cumprod | 3 elements | 1,472.3 | 140.5 | 10.48× faster |
| diagflat | 3 elements | 4,436.0 | 422.0 | 10.51× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,210.0 | 210.0 | 10.52× faster |
| Output reuse: all | 512 × 3, float64 | 9,615.0 | 910.0 | 10.57× faster |
| arccos | 1,024 elements | 6,690.8 | 630.1 | 10.62× faster |
| Output reuse: take | 512 × 3, float64 | 6,180.0 | 580.0 | 10.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,450.0 | 2,090.0 | 10.74× faster |
| linspace: dtype=float64 | 8 samples | 6,290.0 | 580.0 | 10.84× faster |
| isposinf | 3 elements | 1,815.0 | 166.5 | 10.90× faster |
| unique: axis=0, return index | 512 × 2 | 248,315.0 | 22,710.0 | 10.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 500.0 | 11.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,300.0 | 5,000.0 | 11.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,600.0 | 2,400.0 | 11.08× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,700.0 | 2,200.0 | 11.23× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 268,835.0 | 23,705.0 | 11.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 59,400.0 | 5,100.0 | 11.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,560.0 | 390.0 | 11.69× faster |
| linspace: dtype=bool | 8 samples | 6,725.0 | 570.0 | 11.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,720.0 | 230.0 | 11.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,560.0 | 380.0 | 12.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,300.0 | 1,100.0 | 12.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,150.0 | 1,400.0 | 12.25× faster |
| 3D vector squared length | pre-existing rows | 805.2 | 65.3 | 12.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 300.0 | 12.33× faster |
| squared length | 3 elements | 856.0 | 68.7 | 12.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,490.0 | 280.0 | 12.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,100.0 | 12.55× faster |
| 2D vector squared length | pre-existing rows | 811.7 | 63.9 | 12.70× faster |
| mean | 3 elements | 2,889.0 | 227.0 | 12.73× faster |
| nansum | 3 elements, finite/NaN | 4,612.0 | 361.0 | 12.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,900.0 | 1,400.0 | 12.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,410.0 | 1,495.0 | 12.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,640.0 | 280.0 | 13.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 1,000.0 | 13.10× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,315.0 | 630.0 | 13.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,650.0 | 1,100.0 | 13.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,100.0 | 13.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,115.0 | 4,420.0 | 13.60× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,190.0 | 4,500.0 | 13.82× faster |
| linspace: endpoint=False | 8 samples | 5,130.0 | 370.0 | 13.86× faster |
| linspace: retstep=True | 8 samples | 5,765.0 | 415.0 | 13.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| unravel index | 1,024 elements | 14,968.5 | 1,076.0 | 13.91× faster |
| all | 3 elements | 1,950.2 | 137.5 | 14.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,510.0 | 4,245.0 | 14.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 1,100.0 | 14.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 1,100.0 | 14.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| any | 1,024 elements | 3,567.0 | 244.0 | 14.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,810.0 | 260.0 | 14.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,600.0 | 1,200.0 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,895.0 | 4,050.0 | 14.79× faster |
| random.seed | seed value | 1,470.0 | 98.0 | 15.00× faster |
| tile | 3 elements | 2,925.0 | 194.5 | 15.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,100.0 | 15.73× faster |
| distance | 3 elements | 2,223.6 | 139.5 | 15.94× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,190.0 | 200.0 | 15.95× faster |
| random.randint | 3 elements | 5,277.5 | 329.0 | 16.04× faster |
| 3D vector distance | pre-existing rows | 2,093.1 | 130.1 | 16.09× faster |
| 2D vector distance | pre-existing rows | 2,067.4 | 127.2 | 16.25× faster |
| 3D vector length (norm) | pre-existing rows | 1,412.2 | 85.8 | 16.46× faster |
| linalg.norm | 3 elements | 1,512.3 | 91.3 | 16.56× faster |
| determinant | 3 × 3 | 2,885.0 | 173.3 | 16.65× faster |
| 2D vector length (norm) | pre-existing rows | 1,406.4 | 84.4 | 16.66× faster |
| linalg.det | 3 × 3 | 2,898.3 | 173.6 | 16.70× faster |
| argwhere | 3 elements | 2,602.9 | 154.5 | 16.85× faster |
| roll | 1,024 elements | 8,548.5 | 504.5 | 16.94× faster |
| squared distance | 3 elements | 1,478.0 | 86.9 | 17.01× faster |
| 3D vector squared distance | pre-existing rows | 1,392.5 | 81.5 | 17.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,935.0 | 1,040.0 | 17.25× faster |
| 2D vector squared distance | pre-existing rows | 1,378.5 | 79.9 | 17.25× faster |
| Output reuse: mean | 8 × 3, float64 | 4,700.0 | 270.0 | 17.41× faster |
| Output reuse: any | 512 × 3, float64 | 8,895.0 | 500.0 | 17.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,250.0 | 800.0 | 17.81× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,820.0 | 210.0 | 18.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| nanmax | 3 elements, finite/NaN | 2,841.0 | 154.5 | 18.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,750.0 | 800.0 | 18.44× faster |
| Output reuse: std | 8 × 3, float64 | 11,880.0 | 640.0 | 18.56× faster |
| nanmin | 3 elements, finite/NaN | 2,914.0 | 155.0 | 18.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,405.0 | 3,780.0 | 18.89× faster |
| Output reuse: var | 8 × 3, float64 | 11,230.0 | 590.0 | 19.03× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 52,255.0 | 2,730.0 | 19.14× faster |
| normalize | 3 elements | 2,504.9 | 130.4 | 19.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 800.0 | 19.38× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,210.0 | 2,720.0 | 19.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,700.0 | 240.0 | 19.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 800.0 | 19.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,845.0 | 2,915.0 | 19.84× faster |
| 3D vector normalization | pre-existing rows | 2,405.3 | 120.2 | 20.01× faster |
| roll | 3 elements | 7,448.5 | 371.0 | 20.08× faster |
| 2D vector normalization | pre-existing rows | 2,414.6 | 118.1 | 20.45× faster |
| unique: return counts | 8 elements | 11,085.0 | 540.0 | 20.53× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,500.0 | 600.0 | 20.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,915.0 | 3,790.0 | 21.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,950.0 | 600.0 | 21.58× faster |
| linspace | 3 elements | 5,410.1 | 248.5 | 21.77× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,920.0 | 270.0 | 21.93× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,700.0 | 940.0 | 22.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 700.0 | 22.14× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,250.0 | 3,360.0 | 22.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,630.0 | 2,605.0 | 22.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,875.0 | 3,575.0 | 23.18× faster |
| Arguments: unique equal nan | 8 elements | 10,900.0 | 470.0 | 23.19× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,100.0 | 600.0 | 23.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 550.0 | 23.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,200.0 | 600.0 | 23.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,520.0 | 480.0 | 24.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,250.0 | 550.0 | 24.09× faster |
| Arguments: unique options | 8 elements | 20,165.0 | 830.0 | 24.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,550.0 | 500.0 | 25.10× faster |
| Array protocol: contains | 3 int64 elements | 1,822.8 | 71.2 | 25.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,050.0 | 470.0 | 25.64× faster |
| Arguments: var correction | 8 × 3, float64 | 11,290.0 | 430.0 | 26.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 500.0 | 26.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,510.0 | 420.0 | 27.40× faster |
| Arguments: std correction | 8 × 3, float64 | 11,870.0 | 430.0 | 27.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,940.0 | 420.0 | 28.43× faster |
| std | 3 elements | 10,256.5 | 282.0 | 36.37× faster |
| isclose | 3 elements | 15,178.0 | 409.5 | 37.06× faster |
| unique | 3 elements | 9,800.0 | 259.1 | 37.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,105.0 | 1,005.0 | 44.88× faster |
| unique: axis=0, return index | 8 × 2 | 35,850.0 | 690.0 | 51.96× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,570.0 | 950.0 | 56.39× faster |
| unique: axis=0, return counts | 8 × 2 | 43,175.0 | 690.0 | 62.57× faster |
| allclose | 3 elements | 17,296.5 | 261.5 | 66.14× faster |
| cross | 3 elements | 17,730.5 | 139.2 | 127.37× faster |
| 3D vector cross product | pre-existing rows | 17,466.5 | 129.6 | 134.77× faster |
| Array protocol: repr | 3 int64 elements | 24,026.0 | 104.8 | 229.26× faster |
| coplanar | 4 points | 24,260.0 | 72.5 | 334.62× faster |
| coplanar | 1,024 points | 1,685,707.5 | 2,206.5 | 763.97× faster |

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
