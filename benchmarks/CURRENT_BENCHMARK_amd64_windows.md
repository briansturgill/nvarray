# nvarray full benchmark (amd64, windows)

**2026-12-16 02:25 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **5.17× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.0 | 84.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.5 | 84.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 84.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.2 | 54.4 | 1.00× slower |
| Array method: tobytes | 3 elements | 92.2 | 91.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.9 | 53.4 | 1.01× faster |
| asarray | 3 elements | 84.5 | 82.5 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,060.0 | 19,320.0 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,090.0 | 25,990.0 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,270.0 | 7,890.0 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,000.0 | 13,330.0 | 1.05× faster |
| arcsin | 1,024 elements | 6,867.5 | 6,527.5 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 253.4 | 235.6 | 1.08× faster |
| log2 | 1,024 elements | 9,170.5 | 8,509.5 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,500.0 | 11,550.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,850.0 | 25,700.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,740.0 | 8,985.0 | 1.08× faster |
| Array method: tolist | 3 elements | 128.7 | 118.6 | 1.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,630.0 | 9,780.0 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,284.5 | 5,685.0 | 1.11× faster |
| sinh | 1,024 elements | 8,732.0 | 7,897.5 | 1.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,510.0 | 8,565.0 | 1.11× faster |
| log1p | 1,024 elements | 7,848.5 | 7,049.5 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,023.5 | 81,655.5 | 1.11× faster |
| arcsinh | 1,024 elements | 18,937.0 | 16,860.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,981.0 | 68,867.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 16,693.0 | 14,673.0 | 1.14× faster |
| log | 1,024 elements | 5,734.0 | 5,037.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,265.0 | 7,260.0 | 1.14× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,480.0 | 8,310.0 | 1.14× faster |
| log10 | 1,024 elements | 6,103.5 | 5,341.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 338.1 | 295.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,622.8 | 2,288.2 | 1.15× faster |
| floor divide | 1,024 elements | 14,318.0 | 12,479.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: log | 512 × 3, float64 | 8,550.0 | 7,360.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| sin out | 512 elements | 3,010.0 | 2,580.0 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,710.0 | 5,750.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,364.5 | 60,229.0 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,600.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,635.0 | 3,870.0 | 1.20× faster |
| exp | 1,024 elements | 5,750.5 | 4,797.5 | 1.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,500.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 209.0 | 174.0 | 1.20× faster |
| multiply | 3 elements | 409.2 | 339.2 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| divide | 1,024 elements | 958.3 | 779.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 680.0 | 1.24× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,298.0 | 46,334.5 | 1.24× faster |
| vecdot | 1,024 elements | 922.0 | 744.5 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| Array method: transpose | 3 elements | 250.5 | 200.5 | 1.25× faster |
| arctan | 1,024 elements | 6,149.0 | 4,917.5 | 1.25× faster |
| Output reuse: exp | 512 × 3, float64 | 9,165.0 | 7,260.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 256.5 | 203.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,630.0 | 1,290.0 | 1.26× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 530.0 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| copysign | 1,024 elements | 2,857.0 | 2,222.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,480.0 | 10,480.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,100.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,400.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,950.0 | 10,760.0 | 1.30× faster |
| logical and | 1,024 elements | 1,595.4 | 1,230.2 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 7,400.0 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 4,980.0 | 3,800.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| invert | 1,024 elements | 1,022.4 | 775.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 166.5 | 125.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 7,600.0 | 1.33× faster |
| bitwise invert | 1,024 elements | 1,037.3 | 779.7 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| bitwise not | 1,024 elements | 1,043.4 | 780.2 | 1.34× faster |
| fmax | 1,024 elements | 877.0 | 653.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,800.0 | 1.34× faster |
| fmin.different | 1,024 elements | 844.0 | 628.5 | 1.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,390.0 | 3,260.0 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| integer floor divide | 1,024 elements, int64 | 8,083.2 | 5,982.0 | 1.35× faster |
| ceil | 1,024 elements | 700.7 | 516.6 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,400.0 | 6,900.0 | 1.36× faster |
| sign | 1,024 elements | 1,570.7 | 1,151.9 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,300.0 | 1.36× faster |
| fmin | 1,024 elements | 885.5 | 648.0 | 1.37× faster |
| operator.floordiv | 1,024 elements | 7,920.9 | 5,791.9 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 640.0 | 1.38× faster |
| maximum | 1,024 elements | 798.4 | 573.5 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,200.0 | 1.40× faster |
| floor | 1,024 elements | 726.8 | 517.1 | 1.41× faster |
| integer operator.invert | 1,024 elements, int64 | 1,078.5 | 766.4 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| minimum | 1,024 elements | 802.7 | 570.3 | 1.41× faster |
| rint | 1,024 elements | 776.0 | 550.5 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,900.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,760.0 | 4,770.0 | 1.42× faster |
| Output reuse: round | 512 × 3, float64 | 1,630.0 | 1,150.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 2,500.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 3,800.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 4,500.0 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| float64 | scalar 1,024 | 132.5 | 93.0 | 1.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 1,230.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,650.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,600.0 | 1.43× faster |
| float64 | scalar 3 | 132.0 | 92.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,200.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 212.9 | 147.8 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,450.0 | 1,700.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,450.0 | 1,700.0 | 1.44× faster |
| true divide | 1,024 elements | 979.0 | 678.4 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,370.0 | 4,405.0 | 1.45× faster |
| logical not | 1,024 elements | 1,167.6 | 805.8 | 1.45× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,300.0 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 410.0 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 1,000.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 6,700.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| pow | 3 elements | 460.4 | 309.7 | 1.49× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,666.3 | 2,464.4 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| integer minimum | 1,024 elements, int64 | 816.1 | 543.5 | 1.50× faster |
| iterable | 3 elements | 133.0 | 88.5 | 1.50× faster |
| power | 3 elements | 460.6 | 306.3 | 1.50× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 800.0 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 390.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,700.0 | 1.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,490.0 | 18,070.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,700.0 | 1.52× faster |
| fromiter | 1,024 elements | 17,952.0 | 11,762.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,975.0 | 1,940.0 | 1.53× faster |
| iterable | 1,024 elements | 135.0 | 88.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 4,300.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 2,800.0 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,050.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| add | 3 elements | 424.2 | 275.1 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,505.0 | 4,210.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 840.0 | 1.55× faster |
| sqrt | 1,024 elements | 1,172.6 | 756.2 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,300.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,050.0 | 2,600.0 | 1.56× faster |
| subtract | 3 elements | 405.6 | 260.3 | 1.56× faster |
| around.decimals | 1,024 elements | 4,172.5 | 2,675.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: fromiter count | 512 Python integers | 9,200.0 | 5,855.0 | 1.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,045.0 | 18,960.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,400.0 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 3,300.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,000.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| trunc | 1,024 elements | 797.5 | 496.0 | 1.61× faster |
| Array method: reshape | 3 elements | 213.2 | 132.5 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 3,200.0 | 1.61× faster |
| sqrt out | 512 elements | 805.0 | 500.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,600.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Array method: prod | 1,024 elements | 1,848.5 | 1,143.0 | 1.62× faster |
| atleast 1d | 3 elements | 280.0 | 173.0 | 1.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,930.0 | 2,425.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 147.8 | 91.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,560.0 | 960.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 280.5 | 172.5 | 1.63× faster |
| mod | 3 elements | 443.1 | 271.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Array method: ravel | 3 elements | 148.0 | 90.4 | 1.64× faster |
| integer maximum | 1,024 elements, int64 | 858.3 | 523.6 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 269.0 | 164.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 930.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| frombuffer.writable | 3 elements | 268.5 | 162.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,450.0 | 13,500.0 | 1.66× faster |
| round.decimals | 1,024 elements | 4,185.5 | 2,514.5 | 1.66× faster |
| arange | 1,024 elements | 793.5 | 476.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| remainder | 3 elements | 448.7 | 268.6 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 760.0 | 1.67× faster |
| logical xor | 1,024 elements | 2,052.4 | 1,227.6 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,400.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,720.0 | 1,020.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,600.0 | 1.69× faster |
| sinh | 3 elements | 443.0 | 262.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,215.9 | 2,488.3 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,580.0 | 930.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| nvarray | 3 elements | 192.8 | 113.3 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 13,500.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,050.0 | 1.71× faster |
| flip | 3 elements | 510.0 | 298.5 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 3,000.0 | 1,755.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 5,900.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| trunc | 3 elements | 413.5 | 240.5 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 2,700.0 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| empty | 3 elements | 179.9 | 104.2 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 13,600.0 | 1.73× faster |
| 3D vector addition | pre-existing rows | 456.2 | 263.2 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,750.0 | 13,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| negative | 1,024 elements | 677.3 | 386.5 | 1.75× faster |
| logical or | 1,024 elements | 1,506.9 | 859.4 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,760.0 | 1,560.0 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D vector addition | pre-existing rows | 457.5 | 258.3 | 1.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 470.9 | 265.7 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| true divide | 3 elements | 397.6 | 223.9 | 1.78× faster |
| bitwise or | 1,024 elements | 1,220.3 | 686.5 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,200.0 | 13,050.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 450.0 | 1.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 2,500.0 | 1.78× faster |
| frombuffer | 1,024 elements | 289.5 | 162.5 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,145.0 | 15,225.0 | 1.78× faster |
| var | 1,024 elements | 11,642.5 | 6,529.0 | 1.78× faster |
| divide | 3 elements | 413.7 | 231.9 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,175.0 | 7,380.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 420.0 | 1.79× faster |
| where(condition): 1d | 8 elements | 840.0 | 470.0 | 1.79× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,460.0 | 15,315.0 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 468.4 | 261.1 | 1.79× faster |
| flip | 1,024 elements | 511.0 | 284.5 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,250.0 | 1.80× faster |
| 2D vector subtraction | pre-existing rows | 465.5 | 258.4 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 471.5 | 261.6 | 1.80× faster |
| zeros | 3 elements | 192.0 | 106.5 | 1.80× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,790.0 | 990.0 | 1.81× faster |
| copysign | 3 elements | 453.0 | 250.5 | 1.81× faster |
| diagonal | 32 × 32 | 735.5 | 406.0 | 1.81× faster |
| floor divide | 3 elements | 442.8 | 244.2 | 1.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,085.0 | 15,460.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.0 | 13,100.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 3,100.0 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 1,130.0 | 620.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| frombuffer | 3 elements | 291.5 | 159.5 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,050.0 | 3,300.0 | 1.83× faster |
| fmin | 3 elements | 466.5 | 254.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,675.2 | 1,453.8 | 1.84× faster |
| fmax | 3 elements | 469.5 | 254.5 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| fabs | 3 elements | 410.0 | 222.0 | 1.85× faster |
| abs | 1,024 elements | 735.3 | 398.1 | 1.85× faster |
| ndim | 3 elements | 204.5 | 110.5 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,689.4 | 1,450.1 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,560.0 | 1,380.0 | 1.86× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,765.0 | 950.0 | 1.86× faster |
| zeros | 1,024 elements | 322.0 | 173.3 | 1.86× faster |
| squeeze | 1 × 3 | 382.0 | 205.5 | 1.86× faster |
| absolute | 1,024 elements | 731.0 | 392.7 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| integer abs | 1,024 elements, int64 | 1,047.3 | 557.4 | 1.88× faster |
| size | 1,024 elements | 245.5 | 130.5 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,300.0 | 4,400.0 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,150.0 | 2,200.0 | 1.89× faster |
| size | 3 elements | 245.5 | 130.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,500.0 | 4,500.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 1,040.0 | 550.0 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 275.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,409.6 | 3,917.6 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,586.9 | 838.4 | 1.89× faster |
| interp.periodic | 1,024 elements | 51,480.5 | 27,181.5 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| equal | 1,024 elements | 673.3 | 354.5 | 1.90× faster |
| fmin.different | 3 elements | 436.0 | 229.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,300.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| empty like | 3 elements | 296.5 | 155.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 11,800.0 | 1.92× faster |
| isscalar | 1,024 elements | 645.5 | 337.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,030.0 | 1,580.0 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,130.7 | 589.6 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,450.0 | 1.92× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 650.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,600.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,788.8 | 1,970.1 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,642.4 | 1,373.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,400.0 | 5,400.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 550.0 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,229.0 | 637.4 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,950.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| Array method: min | 1,024 elements | 907.5 | 468.9 | 1.94× faster |
| integer absolute | 1,024 elements, int64 | 1,080.8 | 558.2 | 1.94× faster |
| isnan | 1,024 elements | 889.5 | 459.0 | 1.94× faster |
| greater | 1,024 elements | 676.8 | 348.7 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,750.0 | 12,200.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,800.0 | 11,700.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,950.0 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,760.0 | 7,060.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 420.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,450.0 | 12,000.0 | 1.95× faster |
| Arguments: take clip | 8 × 3, float64 | 1,280.0 | 655.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| square | 3 elements | 420.5 | 215.0 | 1.96× faster |
| diagonal | 1 × 3 | 732.5 | 374.5 | 1.96× faster |
| empty | 1,024 elements | 225.4 | 115.2 | 1.96× faster |
| isscalar | 3 elements | 643.5 | 328.5 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,550.0 | 11,000.0 | 1.96× faster |
| concatenate | 3 elements | 726.0 | 370.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,300.0 | 1.96× faster |
| var | 3 elements | 9,828.0 | 4,998.5 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| arcsinh | 3 elements | 451.5 | 229.5 | 1.97× faster |
| unique | 1,024 elements | 13,959.0 | 7,073.8 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 410.0 | 1.98× faster |
| bitwise and | 1,024 elements | 1,133.8 | 572.5 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,500.0 | 10,850.0 | 1.98× faster |
| greater equal | 1,024 elements | 699.0 | 351.7 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.0 | 10,100.0 | 1.99× faster |
| integer mod | 1,024 elements, int64 | 8,090.3 | 4,063.8 | 1.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 410.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| bitwise xor | 1,024 elements | 1,095.3 | 546.8 | 2.00× faster |
| mod | 1,024 elements | 14,325.0 | 7,146.6 | 2.00× faster |
| add | 1,024 elements | 789.7 | 393.4 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,800.0 | 11,800.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.0 | 11,550.0 | 2.02× faster |
| less | 1,024 elements | 708.4 | 351.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 10,400.0 | 2.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 28,855.0 | 14,270.0 | 2.02× faster |
| Array method: max | 1,024 elements | 906.3 | 448.0 | 2.02× faster |
| remainder | 1,024 elements | 14,250.0 | 7,041.7 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 1,800.0 | 2.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,808.9 | 3,848.1 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,069.6 | 3,974.8 | 2.03× faster |
| nvarray | 1,024 elements | 336.9 | 165.9 | 2.03× faster |
| fromiter | 3 elements | 703.5 | 345.5 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 250.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.0 | 11,300.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| power | 1,024 elements | 16,808.5 | 8,188.7 | 2.05× faster |
| arcsin | 3 elements | 428.5 | 208.5 | 2.06× faster |
| subtract | 1,024 elements | 767.1 | 372.8 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 3,400.0 | 2.06× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,425.0 | 14,760.0 | 2.06× faster |
| normalize | 1,024 elements | 3,369.6 | 1,634.4 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 475.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,050.0 | 3,900.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,390.0 | 670.0 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,790.0 | 2,790.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,720.0 | 11,420.0 | 2.08× faster |
| log2 | 3 elements | 436.5 | 210.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,950.0 | 1,900.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,540.0 | 1,220.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| expm1 | 3 elements | 427.5 | 204.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| rint | 3 elements | 405.5 | 193.5 | 2.10× faster |
| pow | 1,024 elements | 17,149.0 | 8,181.3 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,100.0 | 2.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,300.0 | 620.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| less equal | 1,024 elements | 731.7 | 348.4 | 2.10× faster |
| log1p | 3 elements | 413.0 | 196.5 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 1,143.9 | 543.9 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,250.0 | 11,050.0 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,440.0 | 2,580.0 | 2.11× faster |
| logical xor | 3 elements | 408.6 | 193.6 | 2.11× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| integer add | 3 elements, int64 | 416.7 | 196.7 | 2.12× faster |
| arctan2 | 1,024 elements | 13,620.0 | 6,423.2 | 2.12× faster |
| arctan | 3 elements | 407.5 | 192.0 | 2.12× faster |
| not equal | 1,024 elements | 693.7 | 326.8 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 440.1 | 207.0 | 2.13× faster |
| Array method: copy | 3 elements | 271.3 | 127.3 | 2.13× faster |
| multiply | 1,024 elements | 845.3 | 396.5 | 2.13× faster |
| Array method: flatten | 3 elements | 270.7 | 126.9 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| isfinite | 1,024 elements | 957.5 | 448.5 | 2.13× faster |
| rad2deg | 3 elements | 382.5 | 179.1 | 2.14× faster |
| degrees | 3 elements | 375.5 | 175.7 | 2.14× faster |
| array | 3 elements | 407.3 | 190.5 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,850.0 | 1,800.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 441.1 | 206.2 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| exp | 3 elements | 432.5 | 201.5 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| logical or | 3 elements | 415.5 | 193.1 | 2.15× faster |
| argmax | 1,024 elements | 1,290.0 | 599.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,600.0 | 9,100.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| log | 3 elements | 429.0 | 199.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 420.8 | 194.7 | 2.16× faster |
| prod | 1,024 elements | 2,399.0 | 1,108.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 3,600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 3,200.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,950.0 | 3,200.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 422.6 | 194.3 | 2.17× faster |
| radians | 3 elements | 389.4 | 178.8 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,500.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,300.0 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,080.0 | 495.0 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 6,361.4 | 2,913.4 | 2.18× faster |
| log10 | 3 elements | 432.0 | 197.5 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,600.0 | 2.19× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,560.0 | 710.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| integer power | 3 elements, int64 | 422.4 | 191.4 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| atleast 2d | 3 elements | 564.0 | 255.5 | 2.21× faster |
| deg2rad | 3 elements | 376.4 | 170.3 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,950.0 | 9,000.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| 3D vector component-wise division | pre-existing rows | 456.2 | 205.6 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,650.0 | 2.23× faster |
| signbit | 3 elements | 401.0 | 180.0 | 2.23× faster |
| arctan2 | 3 elements | 469.8 | 210.5 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 569.5 | 255.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,550.0 | 2.24× faster |
| matmul | 1,024 elements | 1,043.4 | 466.7 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 8,850.0 | 2.24× faster |
| cumprod | 1,024 elements | 4,946.8 | 2,207.1 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,900.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,100.0 | 490.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,950.0 | 12,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 8,900.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 3,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,600.0 | 2.25× faster |
| square | 1,024 elements | 791.0 | 351.5 | 2.25× faster |
| signbit | 1,024 elements | 950.5 | 421.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,100.0 | 12,000.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,400.0 | 2.26× faster |
| empty like | 1,024 elements | 340.5 | 150.5 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,290.0 | 570.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less | 1,024 elements, int64 | 804.9 | 354.6 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 803.8 | 353.9 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,950.0 | 3,500.0 | 2.27× faster |
| operator.xor | 1,024 elements | 1,187.7 | 522.8 | 2.27× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| ceil | 3 elements | 363.4 | 159.8 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 3,100.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,550.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,450.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| integer remainder | 3 elements, int64 | 441.0 | 193.0 | 2.28× faster |
| isinf | 3 elements | 412.5 | 180.5 | 2.29× faster |
| integer pow | 3 elements, int64 | 422.6 | 184.8 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,300.0 | 11,500.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 811.9 | 354.0 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 817.3 | 355.7 | 2.30× faster |
| isfinite | 3 elements | 432.5 | 188.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 440.2 | 191.3 | 2.30× faster |
| in-place mod | 1,024 elements | 9,100.0 | 3,950.0 | 2.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,460.0 | 2,370.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,600.0 | 4,600.0 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 455.8 | 197.6 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,450.0 | 11,900.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,150.0 | 4,400.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 650.0 | 2.31× faster |
| isnan | 3 elements | 383.5 | 166.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 11,900.0 | 2.31× faster |
| copy | 1,024 elements | 872.5 | 377.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| left shift | 3 elements | 414.3 | 179.1 | 2.31× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,690.0 | 730.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 8,500.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,200.0 | 4,400.0 | 2.32× faster |
| Array method: astype | 1,024 elements | 1,017.1 | 438.7 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,350.0 | 4,450.0 | 2.33× faster |
| dot | 1,024 elements | 837.9 | 360.1 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 3,360.0 | 1,440.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| integer pow | 1,024 elements, int64 | 2,170.0 | 928.8 | 2.34× faster |
| right shift | 3 elements | 415.4 | 177.4 | 2.34× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,570.0 | 670.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,100.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| Output reuse: add | 512 × 3, float64 | 1,150.0 | 490.0 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,186.1 | 930.9 | 2.35× faster |
| Output reuse: greater | 512 × 3, float64 | 1,010.0 | 430.0 | 2.35× faster |
| integer less | 3 elements, int64 | 427.9 | 182.1 | 2.35× faster |
| sqrt out | 8 elements | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,450.0 | 2.36× faster |
| integer not equal | 3 elements, int64 | 424.7 | 180.3 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,150.0 | 11,100.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 11,100.0 | 2.37× faster |
| integer greater | 3 elements, int64 | 427.5 | 180.4 | 2.37× faster |
| bitwise and | 3 elements | 428.5 | 180.8 | 2.37× faster |
| round.decimals | 3 elements | 2,874.0 | 1,212.5 | 2.37× faster |
| bitwise xor | 3 elements | 424.5 | 178.9 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 684.1 | 287.8 | 2.38× faster |
| Output reuse: equal | 512 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| transpose | 1 × 3 | 411.5 | 172.5 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer equal | 3 elements, int64 | 426.6 | 178.4 | 2.39× faster |
| floor | 3 elements | 391.1 | 163.5 | 2.39× faster |
| around.decimals | 3 elements | 2,498.5 | 1,044.0 | 2.39× faster |
| logical and | 3 elements | 436.1 | 182.1 | 2.39× faster |
| not equal | 3 elements | 443.4 | 185.1 | 2.40× faster |
| integer less equal | 3 elements, int64 | 429.0 | 179.0 | 2.40× faster |
| Array method: astype | 3 elements | 358.7 | 149.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,000.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 250.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,715.0 | 710.0 | 2.42× faster |
| bitwise or | 3 elements | 447.4 | 185.2 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,100.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,224.6 | 918.8 | 2.42× faster |
| hypot | 3 elements | 418.5 | 172.7 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 432.2 | 178.1 | 2.43× faster |
| equal | 3 elements | 417.2 | 171.8 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,267.7 | 519.5 | 2.44× faster |
| copy | 3 elements | 510.5 | 209.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 450.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| maximum | 3 elements | 422.2 | 172.6 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,100.0 | 2,900.0 | 2.45× faster |
| column stack | 1,024 elements | 3,397.5 | 1,387.5 | 2.45× faster |
| concatenate | 1,024 elements | 1,360.5 | 554.5 | 2.45× faster |
| minimum | 3 elements | 425.5 | 173.0 | 2.46× faster |
| less | 3 elements | 421.4 | 171.1 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,586.3 | 642.6 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer divmod | 3 elements, int64 | 1,081.3 | 437.6 | 2.47× faster |
| bincount | 3 elements | 521.5 | 211.0 | 2.47× faster |
| greater equal | 3 elements | 421.6 | 170.5 | 2.47× faster |
| greater | 3 elements | 422.5 | 170.5 | 2.48× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| integer equal | 1,024 elements, int64 | 751.8 | 301.7 | 2.49× faster |
| operator.matmul | 1,024 elements | 1,050.0 | 420.5 | 2.50× faster |
| integer not equal | 1,024 elements, int64 | 790.6 | 316.4 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| less equal | 3 elements | 425.5 | 170.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,900.0 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,350.0 | 2.52× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 270.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,800.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,850.0 | 2,300.0 | 2.54× faster |
| squeeze | 1 × 16 × 64 | 390.0 | 152.5 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,000.0 | 4,300.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,840.0 | 1,500.0 | 2.56× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| operator.divmod | 3 elements | 1,151.6 | 447.6 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,350.0 | 7,500.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 460.7 | 177.6 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.less | 1,024 elements, int64 | 842.2 | 323.8 | 2.60× faster |
| arccos | 3 elements | 405.8 | 156.0 | 2.60× faster |
| operator.floordiv | 3 elements | 479.2 | 184.2 | 2.60× faster |
| Output reuse: less | 512 × 3, float64 | 1,015.0 | 390.0 | 2.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 869.7 | 333.4 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 432.0 | 165.5 | 2.61× faster |
| nonzero | 3 elements | 587.5 | 225.0 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 475.5 | 181.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| tan | 3 elements | 398.6 | 151.5 | 2.63× faster |
| integer operator.negative | 1,024 elements, int64 | 725.0 | 275.3 | 2.63× faster |
| sin | 3 elements | 388.3 | 147.4 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| nanmin | 1,024 elements, finite/NaN | 3,270.0 | 1,233.5 | 2.65× faster |
| shape | 1,024 elements | 228.0 | 86.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| Arguments: tobytes order | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| integer operator.subtract | 3 elements, int64 | 472.4 | 177.8 | 2.66× faster |
| Array method: flatten | 1,024 elements | 511.4 | 192.3 | 2.66× faster |
| nanmax | 1,024 elements, finite/NaN | 3,392.0 | 1,274.5 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,700.0 | 7,400.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,350.0 | 5,000.0 | 2.67× faster |
| shape | 3 elements | 228.5 | 85.5 | 2.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 875.6 | 327.4 | 2.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 585.0 | 2.68× faster |
| result type | 3 elements | 216.9 | 80.8 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| result type | 1,024 elements | 216.9 | 80.7 | 2.69× faster |
| inner | 1,024 elements | 1,126.0 | 418.5 | 2.69× faster |
| arange | 3 elements | 462.4 | 171.8 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| logical not | 3 elements | 383.5 | 142.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,550.0 | 10,200.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.0 | 9,800.0 | 2.70× faster |
| integer operator.greater | 1,024 elements, int64 | 874.0 | 323.1 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 6,800.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| cos | 3 elements | 382.5 | 141.1 | 2.71× faster |
| bitwise not | 3 elements | 395.4 | 145.7 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,700.0 | 10,200.0 | 2.72× faster |
| Array method: copy | 1,024 elements | 514.9 | 189.6 | 2.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 625.0 | 230.0 | 2.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| count nonzero | 3 elements | 311.5 | 114.5 | 2.72× faster |
| integer negative | 3 elements, int64 | 396.4 | 145.6 | 2.72× faster |
| invert | 3 elements | 387.7 | 142.2 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,850.0 | 10,200.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| sign | 3 elements | 402.1 | 146.3 | 2.75× faster |
| operator.left shift | 3 elements | 467.4 | 170.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 389.7 | 141.7 | 2.75× faster |
| operator.right shift | 3 elements | 464.6 | 168.8 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 462.7 | 167.7 | 2.76× faster |
| bitwise invert | 3 elements | 402.0 | 145.6 | 2.76× faster |
| squared length | 1,024 elements | 982.1 | 355.6 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,200.0 | 10,200.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| interp.unordered | 1,024 elements | 40,586.0 | 14,675.5 | 2.77× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,630.0 | 950.0 | 2.77× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 440.0 | 2.77× faster |
| unravel index | 3 elements | 900.5 | 324.5 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 9,600.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 21,675.0 | 7,785.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,650.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,900.0 | 9,600.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,850.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| operator.xor | 3 elements | 468.3 | 166.2 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,100.0 | 9,600.0 | 2.82× faster |
| integer absolute | 3 elements, int64 | 390.4 | 138.1 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,950.0 | 6,700.0 | 2.83× faster |
| isinf | 1,024 elements | 989.5 | 349.5 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| reshape | 1,024 elements | 721.5 | 254.5 | 2.83× faster |
| integer maximum | 3 elements, int64 | 440.1 | 155.1 | 2.84× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,419.6 | 500.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 489.5 | 171.6 | 2.85× faster |
| integer abs | 3 elements, int64 | 394.1 | 138.1 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| ndim | 1,024 elements | 318.0 | 111.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 470.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer minimum | 3 elements, int64 | 434.6 | 151.1 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 471.7 | 163.3 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 390.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.power | 3 elements, int64 | 469.7 | 161.5 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| integer operator.equal | 3 elements, int64 | 456.8 | 156.8 | 2.91× faster |
| integer operator.less equal | 3 elements, int64 | 458.7 | 157.3 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 380.0 | 2.92× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,825.0 | 1,650.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| integer operator.not equal | 1,024 elements, int64 | 821.0 | 278.4 | 2.95× faster |
| random.rand | 1,024 elements | 7,223.5 | 2,448.0 | 2.95× faster |
| integer operator.less | 3 elements, int64 | 454.2 | 153.8 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 392.9 | 132.8 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 458.6 | 155.0 | 2.96× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,550.0 | 860.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,750.0 | 2.97× faster |
| integer operator.not equal | 3 elements, int64 | 457.1 | 153.7 | 2.97× faster |
| absolute | 3 elements | 402.8 | 135.4 | 2.97× faster |
| abs | 3 elements | 402.2 | 134.9 | 2.98× faster |
| 2D vector absolute value | pre-existing rows | 396.7 | 132.4 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 3,900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,950.0 | 650.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| sqrt | 3 elements | 386.6 | 128.6 | 3.01× faster |
| transpose | 16 × 64 | 469.0 | 156.0 | 3.01× faster |
| negative | 3 elements | 395.0 | 131.3 | 3.01× faster |
| squared distance | 1,024 elements | 2,095.7 | 696.5 | 3.01× faster |
| around | 1,024 elements | 1,714.0 | 567.5 | 3.02× faster |
| integer subtract | 1,024 elements, int64 | 1,159.2 | 382.7 | 3.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 330.0 | 3.03× faster |
| integer operator.equal | 1,024 elements, int64 | 838.4 | 276.2 | 3.04× faster |
| positive | 3 elements | 385.9 | 126.8 | 3.04× faster |
| where | 1,024 elements | 2,271.4 | 744.4 | 3.05× faster |
| where(condition): 2d | 512 × 2 | 9,540.0 | 3,125.0 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 411.1 | 134.4 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 3D vector unary plus | pre-existing rows | 412.2 | 134.7 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| argmin | 1,024 elements | 1,317.5 | 430.0 | 3.06× faster |
| integer add | 1,024 elements, int64 | 1,169.2 | 381.2 | 3.07× faster |
| take | 1,024 elements | 4,538.0 | 1,473.5 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,515.0 | 490.0 | 3.09× faster |
| reshape | 3 elements | 739.5 | 238.5 | 3.10× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,995.0 | 2,250.0 | 3.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| array equal | 3 elements | 1,495.0 | 478.5 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,900.0 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 420.8 | 134.0 | 3.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,400.0 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| round | 1,024 elements | 1,610.7 | 510.3 | 3.16× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,100.0 | 5,100.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: index range | 512 × 3, float64 | 29,610.0 | 9,365.0 | 3.16× faster |
| integer operator.greater equal | 3 elements, int64 | 457.9 | 144.7 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| integer operator.negative | 3 elements, int64 | 426.5 | 134.6 | 3.17× faster |
| operator.divmod | 1,024 elements | 9,144.3 | 2,883.5 | 3.17× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,500.0 | 5,200.0 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 4,000.0 | 3.17× faster |
| integer operator.positive | 3 elements, int64 | 426.0 | 133.9 | 3.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,090.0 | 970.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,350.0 | 4,500.0 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,490.0 | 780.0 | 3.19× faster |
| bool | scalar 1,024 | 281.0 | 88.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 4,100.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 965.0 | 302.0 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 735.0 | 230.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| integer divmod | 1,024 elements, int64 | 9,089.8 | 2,840.4 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,875.0 | 3,080.0 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,215.0 | 1,000.0 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,715.0 | 1,150.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,460.0 | 4,760.0 | 3.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,890.0 | 1,505.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 4,000.0 | 3.25× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,700.0 | 3.26× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,530.0 | 470.0 | 3.26× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 350.0 | 3.26× faster |
| indices | 32 × 32 | 4,264.5 | 1,308.5 | 3.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,225.7 | 375.8 | 3.26× faster |
| Array method: prod | 3 elements | 723.5 | 221.5 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 6,995.0 | 2,140.0 | 3.27× faster |
| array equiv | 3 elements | 1,916.0 | 585.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,400.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,400.0 | 4,700.0 | 3.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,800.0 | 3.28× faster |
| bool | scalar 3 | 282.5 | 86.0 | 3.28× faster |
| integer operator.add | 1,024 elements, int64 | 1,195.9 | 363.9 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,350.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 2,210.0 | 670.0 | 3.30× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,250.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| frombuffer.offset | 3 elements | 601.0 | 181.0 | 3.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,690.0 | 1,110.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,850.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 604.0 | 180.5 | 3.35× faster |
| Output reuse: amax | 512 × 3, float64 | 22,630.0 | 6,760.0 | 3.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 215.0 | 3.35× faster |
| array equiv | 1,024 elements | 2,593.0 | 773.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| column stack | 3 elements | 2,143.0 | 634.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 440.0 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,100.0 | 620.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,020.0 | 300.0 | 3.40× faster |
| bincount | 1,024 elements | 1,679.5 | 493.5 | 3.40× faster |
| integer operator.absolute | 3 elements, int64 | 426.6 | 125.2 | 3.41× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 205.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| isclose | 1,024 elements | 19,906.0 | 5,788.0 | 3.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,550.0 | 740.0 | 3.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,500.0 | 435.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,442.0 | 707.5 | 3.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,075.0 | 890.0 | 3.46× faster |
| unique: return counts | 512 elements | 14,900.0 | 4,310.0 | 3.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,010.0 | 2,025.0 | 3.46× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 205.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 4,300.0 | 3.47× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,525.0 | 440.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,700.0 | 3.47× faster |
| count nonzero | 1,024 elements | 1,050.5 | 302.5 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,420.0 | 695.0 | 3.48× faster |
| Array method: all | 1,024 elements | 2,480.7 | 712.3 | 3.48× faster |
| 3D vector negation | pre-existing rows | 428.3 | 122.6 | 3.49× faster |
| Array method: min | 3 elements | 674.0 | 192.6 | 3.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,389.5 | 2,681.5 | 3.50× faster |
| moveaxis | 16 × 64 | 2,534.5 | 722.5 | 3.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 4,100.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,050.0 | 3,700.0 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 984.9 | 278.3 | 3.54× faster |
| array equal | 1,024 elements | 2,224.5 | 628.0 | 3.54× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 994.1 | 278.6 | 3.57× faster |
| Array method: max | 3 elements | 693.1 | 194.1 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: index range | 8 × 3, float64 | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: greater | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| divmod | 1,024 elements | 14,557.0 | 4,073.4 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 991.2 | 276.7 | 3.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,255.0 | 350.0 | 3.59× faster |
| eye | 32 × 32 | 1,593.0 | 444.0 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,025.0 | 285.5 | 3.59× faster |
| 2D vector addition | indexed row, tuple as left operand | 974.8 | 271.4 | 3.59× faster |
| random.rand | 3 elements | 668.5 | 186.0 | 3.59× faster |
| fliplr | 3 elements | 449.5 | 125.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| diff | 3 elements | 2,178.5 | 605.0 | 3.60× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 377.0 | 104.5 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 8,860.0 | 2,455.0 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,027.1 | 283.9 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,850.0 | 4,100.0 | 3.62× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,450.0 | 3,710.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 993.6 | 274.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 4,100.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 999.1 | 274.2 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,850.0 | 3,800.0 | 3.64× faster |
| Output reuse: sum | 512 × 3, float64 | 7,400.0 | 2,030.0 | 3.65× faster |
| linspace: dtype=bool | 512 samples | 8,315.0 | 2,280.0 | 3.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| linspace: retstep=True | 512 samples | 6,620.0 | 1,810.0 | 3.66× faster |
| isneginf | 1,024 elements | 2,614.0 | 714.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,250.0 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,029.9 | 281.3 | 3.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.0 | 620.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,550.0 | 3.66× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| diag | 32 elements | 1,733.0 | 471.5 | 3.68× faster |
| 2D vector negation | pre-existing rows | 428.1 | 116.4 | 3.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,250.0 | 3.68× faster |
| vstack | 3 elements | 2,391.5 | 649.5 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,465.0 | 940.0 | 3.69× faster |
| divmod | 3 elements | 1,178.2 | 319.6 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 969.1 | 262.7 | 3.69× faster |
| intp | scalar 3 | 326.5 | 88.5 | 3.69× faster |
| Array method: sum | 1,024 elements | 954.1 | 258.5 | 3.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,880.0 | 780.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,800.0 | 3.71× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,543.0 | 9,038.8 | 3.71× faster |
| diag | 3 elements | 1,303.0 | 351.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,500.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,880.0 | 505.0 | 3.72× faster |
| ptp | 1,024 elements | 2,876.5 | 772.5 | 3.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,575.0 | 960.0 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,042.7 | 279.0 | 3.74× faster |
| flatnonzero | 3 elements | 1,129.5 | 302.0 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,500.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,032.4 | 275.3 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 210.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,023.2 | 271.9 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,700.0 | 3.78× faster |
| fliplr | 1,024 elements | 446.5 | 118.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| trace | 32 × 32 | 1,217.0 | 321.0 | 3.79× faster |
| Array protocol: iter | 1,024 int64 elements | 32,920.0 | 8,679.3 | 3.79× faster |
| intp | scalar 1,024 | 330.0 | 87.0 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 993.5 | 261.5 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| vstack | 1,024 elements | 3,339.5 | 873.0 | 3.83× faster |
| unique: return index | 512 elements | 16,565.0 | 4,325.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| allclose | 1,024 elements | 22,199.0 | 5,759.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,750.0 | 3,300.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,031.9 | 267.0 | 3.86× faster |
| int64 | scalar 3 | 331.0 | 85.5 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,400.0 | 3,700.0 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,850.0 | 3,300.0 | 3.89× faster |
| cumsum | 1,024 elements | 4,172.5 | 1,071.0 | 3.90× faster |
| eye | 2 × 2 | 1,298.5 | 333.0 | 3.90× faster |
| int64 | scalar 1,024 | 332.0 | 85.0 | 3.91× faster |
| Array method: any | 3 elements | 1,410.5 | 360.5 | 3.91× faster |
| positive | 1,024 elements | 809.4 | 206.3 | 3.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,042.0 | 264.7 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 700.0 | 3.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,575.0 | 1,160.0 | 3.94× faster |
| amin | 1,024 elements | 1,572.2 | 397.6 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 614.1 | 155.2 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 762.1 | 192.3 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 793.8 | 200.0 | 3.97× faster |
| linspace: endpoint=False | 512 samples | 5,720.0 | 1,440.0 | 3.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,350.0 | 3,100.0 | 3.98× faster |
| clip | 1,024 elements | 2,819.5 | 706.2 | 3.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 450.0 | 4.00× faster |
| Arguments: take clip | 512 × 3, float64 | 6,295.0 | 1,570.0 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 760.9 | 189.0 | 4.03× faster |
| 2D vector addition | existing row, tuple as right operand | 773.0 | 191.5 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 763.3 | 188.7 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 793.3 | 195.7 | 4.05× faster |
| 2D vector addition | existing row, tuple as left operand | 759.9 | 187.4 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| distance | 1,024 elements | 2,899.9 | 714.1 | 4.06× faster |
| Output reuse: amin | 512 × 3, float64 | 27,095.0 | 6,670.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,830.0 | 450.0 | 4.07× faster |
| rad2deg | 1,024 elements | 2,038.5 | 501.0 | 4.07× faster |
| identity | 2 × 2 | 1,497.0 | 367.0 | 4.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,040.0 | 745.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,700.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 759.9 | 186.1 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 792.6 | 194.0 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 330.0 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 869.6 | 211.9 | 4.10× faster |
| amax | 1,024 elements | 1,580.0 | 385.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 3,700.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 765.2 | 185.3 | 4.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 570.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.0 | 3,700.0 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 830.0 | 200.0 | 4.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 330.0 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 320.0 | 4.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 6,200.0 | 4.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,150.0 | 1,700.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,050.0 | 1,200.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,150.0 | 3,600.0 | 4.21× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 5,700.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 759.5 | 180.3 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 1,180.0 | 280.0 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,805.0 | 1,140.0 | 4.21× faster |
| 3D vector addition | existing row, tuple as left operand | 795.6 | 188.0 | 4.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,500.0 | 1,060.0 | 4.25× faster |
| stack | 1,024 elements | 3,432.3 | 808.3 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 790.2 | 185.3 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 803.7 | 188.4 | 4.27× faster |
| ix  | 1,024 elements | 2,134.5 | 500.0 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 5,300.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,820.0 | 890.0 | 4.29× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,460.0 | 340.0 | 4.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 5,900.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| cross | 1,024 × 3 | 26,135.0 | 6,065.1 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| take | 3 elements | 1,067.5 | 247.5 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 816.7 | 189.3 | 4.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,150.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 792.1 | 182.8 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| identity | 32 × 32 | 2,098.0 | 482.5 | 4.35× faster |
| broadcast arrays | 3 elements | 1,500.0 | 344.5 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 350.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 650.0 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,250.0 | 5,300.0 | 4.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,550.0 | 1,490.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| broadcast arrays | 1,024 elements | 1,486.5 | 337.0 | 4.41× faster |
| ix  | 3 elements | 2,150.0 | 487.2 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| ravel multi index | 3 elements | 1,155.5 | 260.5 | 4.44× faster |
| Array protocol: contains | 1,024 int64 elements | 2,438.4 | 549.3 | 4.44× faster |
| rollaxis | 16 × 64 | 799.5 | 180.0 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,665.0 | 1,050.0 | 4.44× faster |
| diff | 1,024 elements | 3,047.5 | 685.5 | 4.45× faster |
| integer true divide | 3 elements, int64 | 975.7 | 219.1 | 4.45× faster |
| integer positive | 1,024 elements, int64 | 929.3 | 208.3 | 4.46× faster |
| expand dims | 1,024 elements | 1,514.0 | 338.0 | 4.48× faster |
| rollaxis | 1 × 3 | 808.5 | 180.0 | 4.49× faster |
| degrees | 1,024 elements | 2,003.6 | 445.3 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,050.0 | 2,900.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 2,900.0 | 4.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,520.0 | 1,660.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| expand dims | 3 elements | 1,516.0 | 334.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,045.0 | 1,770.0 | 4.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 415.0 | 4.55× faster |
| integer divide | 3 elements, int64 | 1,000.5 | 219.6 | 4.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 620.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 2,100.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| searchsorted | 1,024 elements | 15,768.5 | 3,440.5 | 4.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,930.0 | 420.0 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,750.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| meshgrid | two 32-element vectors | 13,953.0 | 3,015.5 | 4.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,850.0 | 4,500.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,700.0 | 4.64× faster |
| trace | 1 × 3 | 1,341.0 | 289.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,230.0 | 480.0 | 4.65× faster |
| full like | 3 elements | 1,055.5 | 226.5 | 4.66× faster |
| full | 3 elements | 797.5 | 171.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| linalg.det | 32 × 32 | 11,735.0 | 2,513.5 | 4.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,600.0 | 4.67× faster |
| outer | 1,024 elements | 17,029.5 | 3,639.5 | 4.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 470.0 | 4.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,540.0 | 540.0 | 4.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,400.0 | 4.70× faster |
| left shift | 1,024 elements | 1,551.1 | 329.1 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| determinant | 32 × 32 | 11,107.0 | 2,348.9 | 4.73× faster |
| Output reuse: stack | 8 × 3, float64 | 3,035.0 | 640.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,290.0 | 690.0 | 4.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,400.0 | 4.80× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,400.0 | 4.80× faster |
| broadcast to | 1,024 elements | 2,414.0 | 501.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: std | 512 × 3, float64 | 29,425.0 | 6,070.0 | 4.85× faster |
| broadcast to | 3 elements | 2,437.0 | 502.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| all | 1,024 elements | 3,298.1 | 679.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| isposinf | 1,024 elements | 3,199.5 | 657.0 | 4.87× faster |
| vecdot | 3 elements | 845.0 | 173.5 | 4.87× faster |
| right shift | 1,024 elements | 1,871.2 | 383.8 | 4.88× faster |
| flatnonzero | 1,024 elements | 5,105.5 | 1,040.5 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,300.0 | 4.91× faster |
| integer operator.positive | 1,024 elements, int64 | 993.1 | 201.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,410.0 | 690.0 | 4.94× faster |
| stack | 3 elements | 2,558.1 | 516.7 | 4.95× faster |
| nonzero | 1,024 elements | 4,676.0 | 944.0 | 4.95× faster |
| interp.unordered | 3 elements | 1,028.0 | 207.5 | 4.95× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,960.0 | 2,210.0 | 4.96× faster |
| broadcast shapes | 1,024 elements | 1,394.5 | 280.0 | 4.98× faster |
| full like | 1,024 elements | 1,388.5 | 278.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 4,200.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,705.0 | 1,940.0 | 5.00× faster |
| matmul | 3 elements | 920.3 | 183.4 | 5.02× faster |
| where | 3 elements | 959.8 | 191.2 | 5.02× faster |
| broadcast shapes | 3 elements | 1,401.5 | 278.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,050.0 | 1,400.0 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,150.0 | 4,200.0 | 5.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,580.0 | 710.0 | 5.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,100.0 | 2,200.0 | 5.05× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,565.0 | 1,890.0 | 5.06× faster |
| Output reuse: var | 512 × 3, float64 | 28,905.0 | 5,710.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,250.0 | 640.0 | 5.08× faster |
| full | 1,024 elements | 1,078.0 | 212.0 | 5.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,900.0 | 4,700.0 | 5.09× faster |
| interp | 3 elements | 1,089.0 | 214.0 | 5.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,300.0 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,200.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,150.0 | 1,400.0 | 5.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.0 | 2,800.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,200.0 | 5.12× faster |
| argmax | 3 elements | 1,031.0 | 201.0 | 5.13× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,865.0 | 1,530.0 | 5.14× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,950.0 | 2,900.0 | 5.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,245.0 | 5,865.0 | 5.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,300.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,750.0 | 1,500.0 | 5.17× faster |
| Output reuse: mean | 512 × 3, float64 | 10,785.0 | 2,085.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,380.0 | 650.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,290.0 | 5,630.0 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 29,020.0 | 5,575.0 | 5.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,210.0 | 1,960.0 | 5.21× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,140.0 | 410.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,200.0 | 5.24× faster |
| integer operator.true divide | 3 elements, int64 | 986.8 | 188.0 | 5.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,415.0 | 5,780.0 | 5.26× faster |
| operator.right shift | 1,024 elements | 1,981.2 | 375.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Array protocol: repr | 1,024 int64 elements | 33,117.0 | 6,263.9 | 5.29× faster |
| operator.left shift | 1,024 elements | 1,676.7 | 316.7 | 5.29× faster |
| Arguments: std correction | 512 × 3, float64 | 29,915.0 | 5,635.0 | 5.31× faster |
| Output reuse: radians | 512 × 3, float64 | 2,710.0 | 510.0 | 5.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,305.0 | 810.0 | 5.31× faster |
| repeat | 1,024 elements | 6,963.0 | 1,310.0 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,120.0 | 210.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| hstack | 1,024 elements | 2,363.9 | 439.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: stack | 512 × 3, float64 | 7,860.0 | 1,450.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| fabs | 1,024 elements | 2,564.5 | 470.0 | 5.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,530.0 | 830.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| hypot | 1,024 elements | 5,196.2 | 949.9 | 5.47× faster |
| argmin | 3 elements | 1,051.0 | 192.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 927.2 | 169.3 | 5.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,510.0 | 640.0 | 5.48× faster |
| argsort | 3 elements, non-monotonic | 1,213.5 | 221.0 | 5.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 780.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,700.0 | 5.52× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 3,700.0 | 5.54× faster |
| searchsorted | 3 elements | 1,139.5 | 205.5 | 5.55× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,715.0 | 5,345.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,925.0 | 3,910.0 | 5.61× faster |
| Arguments: unique equal nan | 512 elements | 14,705.0 | 2,620.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,990.0 | 530.0 | 5.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,715.0 | 480.0 | 5.66× faster |
| 2D vector cross product | pre-existing rows | 464.7 | 81.9 | 5.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 2,800.0 | 5.68× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| repeat | 3 elements | 1,137.5 | 199.5 | 5.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,700.0 | 5.70× faster |
| Array method: mean | 1,024 elements | 2,871.5 | 502.5 | 5.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 2,800.0 | 5.77× faster |
| random.randint | 1,024 elements | 12,467.5 | 2,150.5 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| interp | 1,024 elements | 8,003.0 | 1,373.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,850.0 | 1,000.0 | 5.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,115.0 | 3,260.0 | 5.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 260.0 | 5.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| std | 1,024 elements | 12,543.5 | 2,106.5 | 5.95× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,785.0 | 12,320.0 | 5.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,670.0 | 1,110.0 | 6.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,213.0 | 4,173.0 | 6.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,530.0 | 1,080.0 | 6.05× faster |
| sum | 1,024 elements | 1,745.2 | 288.4 | 6.05× faster |
| array split | 1,024 elements | 7,289.0 | 1,202.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,700.0 | 6.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,650.0 | 3,050.0 | 6.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 730.0 | 6.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| split | 3 elements | 7,015.5 | 1,136.0 | 6.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,755.0 | 12,085.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 1,193.5 | 192.5 | 6.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,069.5 | 3,390.0 | 6.22× faster |
| ravel multi index | 1,024 elements | 6,253.0 | 1,006.0 | 6.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,615.0 | 1,215.0 | 6.27× faster |
| Array method: sum | 3 elements | 662.3 | 105.6 | 6.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,150.0 | 10,545.0 | 6.27× faster |
| Output reuse: prod | 512 × 3, float64 | 6,610.0 | 1,050.0 | 6.30× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 18,300.0 | 2,900.0 | 6.31× faster |
| array | 1,024 elements | 36,745.5 | 5,809.5 | 6.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 2,700.0 | 6.33× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 3,300.0 | 6.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,800.0 | 6.36× faster |
| split | 1,024 elements | 8,114.0 | 1,268.0 | 6.40× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| meshgrid | two 3-element vectors | 12,655.5 | 1,975.5 | 6.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,855.0 | 1,070.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 2,250.0 | 350.0 | 6.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,280.0 | 3,770.0 | 6.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 3,000.0 | 6.47× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 3,200.0 | 6.47× faster |
| Output reuse: amin | 8 × 3, float64 | 2,265.0 | 350.0 | 6.47× faster |
| zeros like: dtype=bool | 512 elements | 3,310.0 | 510.0 | 6.49× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,190.0 | 10,505.0 | 6.49× faster |
| Array method: all | 3 elements | 1,344.6 | 206.9 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 3,200.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,375.0 | 2,970.0 | 6.52× faster |
| array split | 3 elements | 6,396.5 | 980.0 | 6.53× faster |
| deg2rad | 1,024 elements | 1,986.8 | 303.8 | 6.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,540.0 | 980.0 | 6.67× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 2,500.0 | 6.68× faster |
| radians | 1,024 elements | 2,122.6 | 316.9 | 6.70× faster |
| zeros like: dtype=float | 8 elements | 1,290.0 | 190.0 | 6.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,290.0 | 480.0 | 6.85× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 210.0 | 6.86× faster |
| zeros like: dtype=int | 512 elements | 1,445.0 | 210.0 | 6.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,250.0 | 2,500.0 | 6.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,295.0 | 470.0 | 7.01× faster |
| operator.matmul | 3 elements | 977.5 | 139.0 | 7.03× faster |
| Array method: mean | 3 elements | 2,424.5 | 344.0 | 7.05× faster |
| ones | 1,024 elements | 1,304.2 | 183.1 | 7.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,800.0 | 3,900.0 | 7.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 490.0 | 7.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,940.0 | 550.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| argwhere | 1,024 elements | 7,386.7 | 1,028.2 | 7.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,665.0 | 370.0 | 7.20× faster |
| nansum | 1,024 elements, finite/NaN | 10,023.0 | 1,387.5 | 7.22× faster |
| prod | 3 elements | 1,322.5 | 183.0 | 7.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,085.0 | 700.0 | 7.26× faster |
| Array method: any | 1,024 elements | 2,630.0 | 361.5 | 7.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,570.0 | 4,710.0 | 7.34× faster |
| Arguments: unique options | 512 elements | 34,915.0 | 4,755.0 | 7.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 321,595.0 | 43,105.0 | 7.46× faster |
| sin | 1,024 elements | 4,279.0 | 571.1 | 7.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,180.0 | 690.0 | 7.51× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,310.0 | 840.0 | 7.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,100.0 | 3,200.0 | 7.53× faster |
| cos | 1,024 elements | 4,153.2 | 545.5 | 7.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,430.0 | 840.0 | 7.65× faster |
| round | 3 elements | 1,103.3 | 143.7 | 7.68× faster |
| Output reuse: sum | 8 × 3, float64 | 2,150.0 | 280.0 | 7.68× faster |
| inner | 3 elements | 1,019.5 | 132.5 | 7.69× faster |
| ones like | 1,024 elements | 1,607.0 | 208.5 | 7.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,382.7 | 177.3 | 7.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,500.0 | 3,900.0 | 7.82× faster |
| ones like | 3 elements | 1,288.5 | 164.5 | 7.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 3,150.0 | 7.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 240.0 | 7.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,560.0 | 450.0 | 7.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 250.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,200.0 | 8.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,065.0 | 630.0 | 8.04× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,385.0 | 420.0 | 8.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,740.0 | 960.0 | 8.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,400.0 | 420.0 | 8.10× faster |
| cumsum | 3 elements | 1,487.0 | 183.5 | 8.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,790.0 | 220.0 | 8.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,465.0 | 180.0 | 8.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 600.0 | 8.17× faster |
| isneginf | 3 elements | 1,392.5 | 170.5 | 8.17× faster |
| ones | 3 elements | 980.6 | 119.3 | 8.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,200.0 | 8.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,050.0 | 610.0 | 8.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,140.0 | 620.0 | 8.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,240.0 | 270.0 | 8.30× faster |
| Arguments: interp period | 8 elements | 11,580.0 | 1,370.0 | 8.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,200.0 | 260.0 | 8.46× faster |
| mean | 1,024 elements | 3,095.0 | 365.5 | 8.47× faster |
| Output reuse: all | 8 × 3, float64 | 2,220.0 | 260.0 | 8.54× faster |
| unique: return index | 8 elements | 5,840.0 | 680.0 | 8.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,700.0 | 8.65× faster |
| interp.periodic | 3 elements | 11,420.0 | 1,315.0 | 8.68× faster |
| indices | 2 × 2 | 2,958.5 | 338.0 | 8.75× faster |
| random.uniform | 3 elements | 2,103.5 | 239.5 | 8.78× faster |
| zeros like | 3 elements | 1,078.3 | 122.3 | 8.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| clip | 3 elements | 2,060.0 | 232.1 | 8.88× faster |
| hstack | 3 elements | 1,692.3 | 189.4 | 8.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 190.0 | 9.00× faster |
| 3D vector dot product | pre-existing rows | 748.7 | 82.5 | 9.08× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,830.0 | 200.0 | 9.15× faster |
| outer | 3 elements | 2,316.0 | 251.5 | 9.21× faster |
| 2D vector dot product | pre-existing rows | 746.1 | 81.0 | 9.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,620.0 | 610.0 | 9.21× faster |
| linspace | 1,024 elements | 6,534.6 | 704.5 | 9.28× faster |
| Output reuse: take | 8 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| any | 3 elements | 2,052.5 | 221.0 | 9.29× faster |
| ptp | 3 elements | 2,249.0 | 240.5 | 9.35× faster |
| dot | 3 elements | 749.5 | 79.8 | 9.39× faster |
| diagflat | 32 elements | 5,105.5 | 538.5 | 9.48× faster |
| Output reuse: any | 8 × 3, float64 | 2,300.0 | 240.0 | 9.58× faster |
| amax | 3 elements | 1,292.5 | 134.0 | 9.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,295.0 | 133.6 | 9.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,550.0 | 1,500.0 | 9.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,750.0 | 580.0 | 9.91× faster |
| tile | 1,024 elements | 3,633.5 | 365.5 | 9.94× faster |
| Output reuse: take | 512 × 3, float64 | 6,270.0 | 630.0 | 9.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| linspace: dtype=int64 | 8 samples | 7,250.0 | 720.0 | 10.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| cumprod | 3 elements | 1,464.1 | 141.4 | 10.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,710.0 | 640.0 | 10.48× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,875.0 | 560.0 | 10.49× faster |
| tan | 1,024 elements | 6,332.7 | 603.5 | 10.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,065.0 | 480.0 | 10.55× faster |
| sum | 3 elements | 1,387.9 | 131.1 | 10.59× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,130.0 | 5,290.0 | 10.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,000.0 | 2,070.0 | 10.63× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,995.0 | 560.0 | 10.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,115.0 | 1,970.0 | 10.72× faster |
| diagflat | 3 elements | 4,586.5 | 426.5 | 10.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,250.0 | 5,230.0 | 10.76× faster |
| arccos | 1,024 elements | 6,672.4 | 619.0 | 10.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 5,000.0 | 10.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,410.0 | 1,970.0 | 10.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,600.0 | 10.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 190.0 | 10.89× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,290.0 | 210.0 | 10.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,635.0 | 5,370.0 | 11.11× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 4,900.0 | 11.14× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,765.0 | 5,530.0 | 11.17× faster |
| unravel index | 1,024 elements | 15,458.0 | 1,371.5 | 11.27× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,010.0 | 5,300.0 | 11.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,130.0 | 5,240.0 | 11.48× faster |
| isposinf | 3 elements | 1,997.5 | 174.0 | 11.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,850.0 | 2,500.0 | 11.54× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,770.0 | 5,155.0 | 11.59× faster |
| unique: axis=0, return counts | 512 × 2 | 234,595.0 | 20,100.0 | 11.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,400.0 | 2,600.0 | 11.69× faster |
| Output reuse: all | 512 × 3, float64 | 11,355.0 | 960.0 | 11.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,435.0 | 290.0 | 11.84× faster |
| linspace: dtype=float64 | 8 samples | 6,400.0 | 540.0 | 11.85× faster |
| 3D vector squared length | pre-existing rows | 821.5 | 69.1 | 11.89× faster |
| squared length | 3 elements | 835.3 | 69.6 | 12.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,515.0 | 290.0 | 12.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,610.0 | 380.0 | 12.13× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,375.0 | 360.0 | 12.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,955.0 | 4,930.0 | 12.16× faster |
| 2D vector squared length | pre-existing rows | 834.2 | 68.5 | 12.18× faster |
| linspace: dtype=bool | 8 samples | 6,870.0 | 560.0 | 12.27× faster |
| unique: axis=0, return index | 512 × 2 | 249,105.0 | 20,060.0 | 12.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,370.0 | 1,460.0 | 12.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,670.0 | 210.0 | 12.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,050.0 | 1,100.0 | 12.77× faster |
| mean | 3 elements | 2,672.5 | 208.0 | 12.85× faster |
| nansum | 3 elements, finite/NaN | 4,309.0 | 330.5 | 13.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 272,155.0 | 20,670.0 | 13.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,550.0 | 1,100.0 | 13.23× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,655.0 | 560.0 | 13.67× faster |
| linspace: endpoint=False | 8 samples | 5,340.0 | 390.0 | 13.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| linspace: retstep=True | 8 samples | 5,820.0 | 410.0 | 14.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 1,100.0 | 14.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,740.0 | 260.0 | 14.38× faster |
| random.seed | seed value | 1,425.0 | 98.5 | 14.47× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,565.0 | 4,115.0 | 14.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,000.0 | 14.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,650.0 | 4,080.0 | 14.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 32,300.0 | 2,180.0 | 14.82× faster |
| tile | 3 elements | 2,953.5 | 198.5 | 14.88× faster |
| all | 3 elements | 2,026.6 | 135.5 | 14.96× faster |
| 2D vector length (norm) | pre-existing rows | 1,443.4 | 94.2 | 15.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 1,000.0 | 15.40× faster |
| 3D vector length (norm) | pre-existing rows | 1,477.5 | 95.7 | 15.44× faster |
| 3D vector distance | pre-existing rows | 2,179.3 | 140.2 | 15.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,570.0 | 3,890.0 | 15.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,375.0 | 3,830.0 | 15.76× faster |
| 2D vector distance | pre-existing rows | 2,122.8 | 134.5 | 15.78× faster |
| any | 1,024 elements | 3,504.5 | 222.0 | 15.79× faster |
| distance | 3 elements | 2,155.3 | 134.1 | 16.07× faster |
| linalg.norm | 3 elements | 1,463.5 | 90.5 | 16.17× faster |
| squared distance | 3 elements | 1,450.8 | 88.7 | 16.36× faster |
| argwhere | 3 elements | 2,444.5 | 148.4 | 16.47× faster |
| determinant | 3 × 3 | 2,978.9 | 180.1 | 16.54× faster |
| 3D vector squared distance | pre-existing rows | 1,442.7 | 86.6 | 16.66× faster |
| random.randint | 3 elements | 4,983.5 | 292.5 | 17.04× faster |
| 2D vector squared distance | pre-existing rows | 1,443.7 | 84.1 | 17.17× faster |
| roll | 1,024 elements | 8,763.5 | 506.5 | 17.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| Output reuse: mean | 8 × 3, float64 | 4,780.0 | 270.0 | 17.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,250.0 | 800.0 | 17.81× faster |
| linalg.det | 3 × 3 | 3,263.0 | 181.3 | 18.00× faster |
| Output reuse: var | 8 × 3, float64 | 11,350.0 | 630.0 | 18.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,955.0 | 940.0 | 18.04× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,980.0 | 220.0 | 18.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,690.0 | 200.0 | 18.45× faster |
| Output reuse: any | 512 × 3, float64 | 10,645.0 | 570.0 | 18.68× faster |
| Output reuse: std | 8 × 3, float64 | 11,955.0 | 630.0 | 18.98× faster |
| roll | 3 elements | 7,779.5 | 408.5 | 19.04× faster |
| 3D vector normalization | pre-existing rows | 2,501.9 | 131.2 | 19.07× faster |
| nanmax | 3 elements, finite/NaN | 2,958.5 | 154.0 | 19.21× faster |
| 2D vector normalization | pre-existing rows | 2,536.3 | 129.1 | 19.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 750.0 | 19.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,660.0 | 2,850.0 | 19.88× faster |
| normalize | 3 elements | 2,434.7 | 122.3 | 19.91× faster |
| unique: return counts | 8 elements | 10,905.0 | 540.0 | 20.19× faster |
| nanmin | 3 elements, finite/NaN | 3,104.0 | 153.5 | 20.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,300.0 | 700.0 | 20.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 750.0 | 20.53× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,485.0 | 3,540.0 | 20.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,700.0 | 700.0 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 700.0 | 21.14× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,190.0 | 2,610.0 | 21.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,940.0 | 230.0 | 21.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| linspace | 3 elements | 5,168.4 | 240.1 | 21.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 700.0 | 21.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,660.0 | 2,540.0 | 21.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,965.0 | 270.0 | 22.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,125.0 | 900.0 | 22.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,495.0 | 3,620.0 | 22.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,950.0 | 700.0 | 22.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,070.0 | 3,290.0 | 22.82× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,100.0 | 700.0 | 23.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,455.0 | 3,470.0 | 23.76× faster |
| Arguments: unique options | 8 elements | 19,840.0 | 830.0 | 23.90× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,750.0 | 490.0 | 23.98× faster |
| Arguments: unique equal nan | 8 elements | 11,060.0 | 460.0 | 24.04× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,660.0 | 480.0 | 24.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,570.0 | 2,365.0 | 24.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 500.0 | 25.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,850.0 | 500.0 | 25.70× faster |
| Array protocol: contains | 3 int64 elements | 1,799.1 | 70.0 | 25.70× faster |
| Arguments: var correction | 8 × 3, float64 | 11,075.0 | 430.0 | 25.76× faster |
| Arguments: std correction | 8 × 3, float64 | 11,930.0 | 460.0 | 25.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,505.0 | 410.0 | 28.06× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,005.0 | 410.0 | 29.28× faster |
| unique | 3 elements | 7,900.0 | 259.3 | 30.47× faster |
| std | 3 elements | 10,454.5 | 324.0 | 32.27× faster |
| isclose | 3 elements | 15,478.5 | 445.5 | 34.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,175.0 | 960.0 | 47.06× faster |
| unique: axis=0, return index | 8 × 2 | 35,350.0 | 650.0 | 54.38× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,350.0 | 900.0 | 59.28× faster |
| unique: axis=0, return counts | 8 × 2 | 41,345.0 | 660.0 | 62.64× faster |
| allclose | 3 elements | 17,847.5 | 253.5 | 70.40× faster |
| cross | 3 elements | 16,818.0 | 132.7 | 126.74× faster |
| 3D vector cross product | pre-existing rows | 17,857.0 | 134.6 | 132.67× faster |
| Array protocol: repr | 3 int64 elements | 22,383.0 | 105.5 | 212.16× faster |
| coplanar | 4 points | 23,912.5 | 73.5 | 325.34× faster |
| coplanar | 1,024 points | 1,531,583.0 | 2,113.0 | 724.84× faster |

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
