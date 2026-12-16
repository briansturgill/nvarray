# nvarray full benchmark (amd64, windows)

**2026-12-16 02:35 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.16× faster** · Average nvarray vs NumPy: **5.09× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 93.0 | 95.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 95.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 94.5 | 1.02× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 8,125.2 | 8,232.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 93.0 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 52.7 | 52.5 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 268.1 | 262.3 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 53.7 | 52.5 | 1.02× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 145.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 104.5 | 98.3 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| log10 | 1,024 elements | 6,003.5 | 5,471.0 | 1.10× faster |
| Array method: tolist | 3 elements | 139.4 | 126.2 | 1.10× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,500.0 | 7,690.0 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 28,120.0 | 25,395.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,783.5 | 6,122.0 | 1.11× faster |
| log2 | 1,024 elements | 9,316.0 | 8,399.0 | 1.11× faster |
| Output reuse: log | 512 × 3, float64 | 7,980.0 | 7,190.0 | 1.11× faster |
| log1p | 1,024 elements | 7,741.0 | 6,973.5 | 1.11× faster |
| expm1 | 1,024 elements | 6,470.5 | 5,823.5 | 1.11× faster |
| sinh | 1,024 elements | 8,830.0 | 7,917.0 | 1.12× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,780.0 | 11,390.0 | 1.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,750.0 | 8,680.0 | 1.12× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,840.0 | 18,500.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,459.0 | 15,488.5 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 6,675.0 | 5,915.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,490.0 | 8,380.0 | 1.13× faster |
| log | 1,024 elements | 5,765.5 | 5,086.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 348.8 | 306.6 | 1.14× faster |
| arcsinh | 1,024 elements | 19,139.0 | 16,802.5 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,530.0 | 24,865.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 95,315.0 | 82,809.5 | 1.15× faster |
| Output reuse: exp | 512 × 3, float64 | 8,010.0 | 6,940.0 | 1.15× faster |
| sin out | 512 elements | 3,220.0 | 2,780.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,575.0 | 58,210.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 212.5 | 183.0 | 1.16× faster |
| floor divide | 1,024 elements | 15,789.0 | 13,547.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,828.6 | 2,415.1 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,165.0 | 6,860.0 | 1.19× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,703.5 | 66,929.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,303.5 | 45,359.5 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 3,500.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 690.0 | 1.23× faster |
| Arguments: bincount weights | 512 elements | 1,160.0 | 940.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,800.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 3,800.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,100.0 | 4,900.0 | 1.24× faster |
| arctan | 1,024 elements | 6,134.5 | 4,924.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,780.0 | 11,830.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| logical and | 1,024 elements | 1,660.0 | 1,325.2 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,825.0 | 11,830.0 | 1.25× faster |
| Array method: transpose | 3 elements | 235.0 | 187.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 3,500.0 | 1.26× faster |
| exp | 1,024 elements | 6,297.0 | 5,001.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 7,500.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,900.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 520.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 237.0 | 183.5 | 1.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,450.0 | 1,120.0 | 1.29× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,120.0 | 9,340.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,460.0 | 1,120.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,500.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,670.0 | 1,270.0 | 1.31× faster |
| copysign | 1,024 elements | 2,706.0 | 2,045.5 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 7,400.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 164.5 | 124.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 4,700.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,800.0 | 1.34× faster |
| invert | 1,024 elements | 1,097.7 | 816.6 | 1.34× faster |
| bitwise invert | 1,024 elements | 1,099.6 | 816.7 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 3,200.0 | 1.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 950.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 3,200.0 | 1.38× faster |
| fmax | 1,024 elements | 943.0 | 684.0 | 1.38× faster |
| bitwise not | 1,024 elements | 1,126.2 | 816.4 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| fmin.different | 1,024 elements | 882.5 | 637.0 | 1.39× faster |
| maximum | 1,024 elements | 884.0 | 636.1 | 1.39× faster |
| minimum | 1,024 elements | 872.1 | 625.7 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 6,900.0 | 1.41× faster |
| fmin | 1,024 elements | 944.5 | 670.5 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,255.0 | 4,425.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 7,000.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,675.3 | 2,591.3 | 1.42× faster |
| integer operator.invert | 1,024 elements, int64 | 1,112.4 | 782.5 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| logical not | 1,024 elements | 1,257.1 | 878.8 | 1.43× faster |
| vecdot | 1,024 elements | 1,106.5 | 773.5 | 1.43× faster |
| subtract | 3 elements | 427.5 | 298.4 | 1.43× faster |
| Output reuse: sin | 512 × 3, float64 | 5,275.0 | 3,680.0 | 1.43× faster |
| float64 | scalar 1,024 | 132.0 | 92.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,200.0 | 5,000.0 | 1.44× faster |
| pow | 3 elements | 506.1 | 351.3 | 1.44× faster |
| float64 | scalar 3 | 130.5 | 90.5 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,630.0 | 1,130.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 6,500.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 855.0 | 590.0 | 1.45× faster |
| true divide | 1,024 elements | 1,057.5 | 728.4 | 1.45× faster |
| divide | 1,024 elements | 1,085.8 | 746.5 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,970.0 | 2,040.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,500.0 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,545.0 | 1,745.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,700.0 | 1.46× faster |
| isnan | 1,024 elements | 752.0 | 514.5 | 1.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,245.0 | 19,280.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 8,158.5 | 5,547.0 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 865.0 | 585.0 | 1.48× faster |
| power | 3 elements | 517.8 | 349.8 | 1.48× faster |
| trunc | 1,024 elements | 793.5 | 536.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,700.0 | 1.48× faster |
| iterable | 3 elements | 136.0 | 91.0 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,010.0 | 2,010.0 | 1.50× faster |
| multiply | 3 elements | 446.2 | 297.7 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,550.0 | 1,700.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: round | 512 × 3, float64 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,500.0 | 1.51× faster |
| add | 3 elements | 451.6 | 297.7 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,700.0 | 1.52× faster |
| Output reuse: expm1 | 512 × 3, float64 | 12,590.0 | 8,290.0 | 1.52× faster |
| iterable | 1,024 elements | 137.5 | 90.5 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,570.0 | 1,030.0 | 1.52× faster |
| Array method: reshape | 1,024 elements | 231.6 | 151.8 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,200.0 | 4,700.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,850.0 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 827.8 | 539.3 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,480.0 | 2,915.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| around.decimals | 1,024 elements | 3,952.5 | 2,558.0 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 2,900.0 | 1.55× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 740.0 | 1.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 19,030.0 | 12,220.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 385.0 | 1.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,655.0 | 1,700.0 | 1.56× faster |
| mod | 3 elements | 490.7 | 313.5 | 1.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,420.0 | 20,025.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 880.0 | 560.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| sqrt | 1,024 elements | 1,243.5 | 789.2 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 2,850.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,650.0 | 6,100.0 | 1.58× faster |
| remainder | 3 elements | 494.3 | 312.1 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 859.7 | 541.4 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,791.5 | 1,126.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 2,700.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Array method: reshape | 3 elements | 231.2 | 144.3 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 340.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| atleast 1d | 3 elements | 302.0 | 187.0 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,315.7 | 2,669.9 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 6,000.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 303.0 | 187.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,816.8 | 4,200.2 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 585.0 | 360.0 | 1.62× faster |
| round.decimals | 1,024 elements | 3,984.5 | 2,442.5 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 3,479.6 | 2,129.9 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 157.8 | 96.2 | 1.64× faster |
| arange | 1,024 elements | 819.3 | 498.6 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| isfinite | 1,024 elements | 780.0 | 472.5 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 3,500.0 | 1.66× faster |
| divide | 3 elements | 433.2 | 261.4 | 1.66× faster |
| floor | 1,024 elements | 770.2 | 464.0 | 1.66× faster |
| Array method: ravel | 3 elements | 154.9 | 93.2 | 1.66× faster |
| true divide | 3 elements | 421.1 | 253.0 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,400.0 | 840.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 240.5 | 144.0 | 1.67× faster |
| ceil | 1,024 elements | 778.1 | 464.9 | 1.67× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,865.0 | 1,110.0 | 1.68× faster |
| flip | 1,024 elements | 486.0 | 289.0 | 1.68× faster |
| flip | 3 elements | 487.0 | 289.0 | 1.69× faster |
| rint | 1,024 elements | 812.5 | 481.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: isnan | 512 × 3, float64 | 715.0 | 420.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 545.0 | 320.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,600.0 | 2,700.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 240.0 | 140.5 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 1,083.9 | 628.6 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 255.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| signbit | 1,024 elements | 759.0 | 439.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,086.4 | 628.1 | 1.73× faster |
| where(condition): 1d | 8 elements | 450.0 | 260.0 | 1.73× faster |
| logical xor | 1,024 elements | 2,226.8 | 1,282.6 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,300.0 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 473.5 | 272.2 | 1.74× faster |
| empty | 3 elements | 196.9 | 113.0 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 13,350.0 | 1.75× faster |
| zeros | 3 elements | 187.5 | 107.4 | 1.75× faster |
| sign | 1,024 elements | 1,644.6 | 941.4 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| bitwise or | 1,024 elements | 1,247.3 | 712.3 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 4,500.0 | 1.76× faster |
| linalg.norm | 1,024 elements | 1,560.8 | 887.7 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,550.0 | 14,500.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 3,400.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 3D vector addition | pre-existing rows | 476.7 | 269.2 | 1.77× faster |
| logical or | 1,024 elements | 1,656.1 | 935.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,450.0 | 5,900.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 485.3 | 273.8 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,800.0 | 14,550.0 | 1.77× faster |
| Output reuse: cos | 512 × 3, float64 | 6,420.0 | 3,620.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,500.0 | 3,650.0 | 1.78× faster |
| 2D vector addition | pre-existing rows | 475.3 | 266.5 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,050.0 | 11,800.0 | 1.78× faster |
| interp.periodic | 1,024 elements | 51,635.0 | 28,939.5 | 1.78× faster |
| unique | 1,024 elements | 13,667.0 | 7,654.1 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,175.0 | 16,330.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,770.0 | 990.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 12,800.0 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 478.9 | 267.5 | 1.79× faster |
| frombuffer | 3 elements | 249.0 | 138.5 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D vector subtraction | pre-existing rows | 483.7 | 268.7 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,495.0 | 1,385.0 | 1.80× faster |
| negative | 1,024 elements | 744.3 | 412.4 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,500.0 | 3,600.0 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,445.0 | 16,300.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,950.0 | 4,400.0 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 420.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| zeros | 1,024 elements | 325.6 | 179.8 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 3,200.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 13,000.0 | 1.82× faster |
| fabs | 3 elements | 429.5 | 236.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| trunc | 3 elements | 417.5 | 229.0 | 1.82× faster |
| copysign | 3 elements | 457.0 | 250.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,400.0 | 3,500.0 | 1.83× faster |
| in-place mod | 1,024 elements | 8,600.0 | 4,700.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,000.0 | 13,100.0 | 1.83× faster |
| remainder | 1,024 elements | 15,467.0 | 8,439.4 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: isfinite | 512 × 3, float64 | 735.0 | 400.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,100.0 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 560.0 | 1.84× faster |
| squeeze | 1 × 3 | 386.5 | 210.0 | 1.84× faster |
| fmax | 3 elements | 484.5 | 263.0 | 1.84× faster |
| in-place power | 1,024 elements | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 590.0 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 400.0 | 1.85× faster |
| array | 3 elements | 392.5 | 212.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,700.0 | 1.85× faster |
| var | 1,024 elements | 11,994.0 | 6,474.5 | 1.85× faster |
| ndim | 3 elements | 215.0 | 116.0 | 1.85× faster |
| integer mod | 1,024 elements, int64 | 8,497.9 | 4,582.3 | 1.85× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| ndim | 1,024 elements | 214.0 | 115.0 | 1.86× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 650.0 | 1.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,435.0 | 16,345.0 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 2,784.9 | 1,495.6 | 1.86× faster |
| nvarray | 3 elements | 213.4 | 114.6 | 1.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,195.0 | 640.0 | 1.87× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 465.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,300.0 | 3,900.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,690.0 | 7,310.0 | 1.87× faster |
| abs | 1,024 elements | 761.3 | 406.5 | 1.87× faster |
| integer remainder | 1,024 elements, int64 | 8,597.5 | 4,589.5 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,660.0 | 7,290.0 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 2,801.9 | 1,495.2 | 1.87× faster |
| absolute | 1,024 elements | 766.5 | 408.9 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| floor divide | 3 elements | 531.7 | 283.5 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,150.9 | 610.7 | 1.88× faster |
| fmin | 3 elements | 481.0 | 255.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| size | 1,024 elements | 255.0 | 135.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,250.0 | 5,400.0 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 760.0 | 400.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,208.1 | 1,160.8 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,298.7 | 681.6 | 1.91× faster |
| square | 3 elements | 434.0 | 227.5 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,400.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,025.0 | 15,165.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 10,500.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,900.0 | 3,600.0 | 1.92× faster |
| empty like | 3 elements | 336.0 | 174.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.0 | 5,400.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,200.0 | 2,700.0 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,550.0 | 3,400.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| not equal | 1,024 elements | 774.6 | 401.5 | 1.93× faster |
| size | 3 elements | 254.0 | 131.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,800.0 | 11,800.0 | 1.93× faster |
| less equal | 1,024 elements | 770.2 | 398.6 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,833.0 | 1,465.7 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| arcsin | 3 elements | 435.0 | 223.5 | 1.95× faster |
| isscalar | 3 elements | 658.5 | 338.0 | 1.95× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,520.0 | 2,320.0 | 1.95× faster |
| logical xor | 3 elements | 458.1 | 235.1 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| isscalar | 1,024 elements | 645.5 | 331.0 | 1.95× faster |
| mod | 1,024 elements | 15,405.5 | 7,891.9 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,850.0 | 11,700.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,450.0 | 12,000.0 | 1.95× faster |
| greater equal | 1,024 elements | 732.9 | 374.5 | 1.96× faster |
| sin out | 8 elements | 470.0 | 240.0 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 250.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 10,400.0 | 1.97× faster |
| integer power | 1,024 elements, int64 | 2,249.5 | 1,143.0 | 1.97× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,993.8 | 4,566.9 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,300.0 | 1.97× faster |
| normalize | 1,024 elements | 3,429.8 | 1,739.9 | 1.97× faster |
| Output reuse: divide | 512 × 3, float64 | 1,755.0 | 890.0 | 1.97× faster |
| integer add | 3 elements, int64 | 432.6 | 219.3 | 1.97× faster |
| greater | 1,024 elements | 738.3 | 374.0 | 1.97× faster |
| Array method: max | 1,024 elements | 1,002.2 | 507.4 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,100.0 | 4,100.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 410.0 | 1.98× faster |
| arcsinh | 3 elements | 458.5 | 231.0 | 1.98× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,065.0 | 2,540.0 | 1.99× faster |
| diagonal | 1 × 3 | 752.0 | 377.0 | 1.99× faster |
| concatenate | 3 elements | 791.5 | 396.5 | 2.00× faster |
| multiply | 1,024 elements | 859.3 | 430.3 | 2.00× faster |
| nvarray | 1,024 elements | 351.4 | 175.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,000.0 | 4,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 260.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| right shift | 3 elements | 397.0 | 198.2 | 2.00× faster |
| empty | 1,024 elements | 252.3 | 125.9 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,700.0 | 12,800.0 | 2.01× faster |
| atleast 2d | 1,024 elements | 561.0 | 278.5 | 2.01× faster |
| rint | 3 elements | 414.5 | 205.5 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,890.0 | 2,920.0 | 2.02× faster |
| atleast 2d | 3 elements | 561.0 | 278.0 | 2.02× faster |
| bitwise xor | 1,024 elements | 1,190.3 | 587.9 | 2.02× faster |
| integer power | 3 elements, int64 | 426.5 | 210.6 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 3,700.0 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 2,308.1 | 1,138.2 | 2.03× faster |
| fromiter | 3 elements | 634.5 | 312.0 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 455.0 | 223.5 | 2.04× faster |
| diagonal | 32 × 32 | 769.5 | 377.5 | 2.04× faster |
| subtract | 1,024 elements | 835.6 | 409.5 | 2.04× faster |
| integer multiply | 3 elements, int64 | 438.7 | 214.8 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.0 | 11,400.0 | 2.04× faster |
| add | 1,024 elements | 868.8 | 424.9 | 2.04× faster |
| bitwise and | 1,024 elements | 1,194.8 | 584.3 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,700.0 | 11,100.0 | 2.05× faster |
| equal | 1,024 elements | 765.9 | 374.2 | 2.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 3,200.0 | 2.05× faster |
| less | 1,024 elements | 771.2 | 376.5 | 2.05× faster |
| logical or | 3 elements | 476.9 | 232.6 | 2.05× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,800.0 | 11,600.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,600.0 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,070.0 | 2,465.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,400.0 | 680.0 | 2.06× faster |
| rad2deg | 3 elements | 412.1 | 200.1 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| radians | 3 elements | 399.2 | 193.5 | 2.06× faster |
| fmin.different | 3 elements | 441.0 | 213.5 | 2.07× faster |
| left shift | 3 elements | 437.4 | 211.7 | 2.07× faster |
| arctan2 | 3 elements | 483.0 | 233.7 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 476.3 | 229.7 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,700.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| log1p | 3 elements | 430.5 | 207.0 | 2.08× faster |
| sinh | 3 elements | 455.5 | 219.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 9,300.0 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,300.0 | 2.09× faster |
| frombuffer | 1,024 elements | 287.0 | 137.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| arctan | 3 elements | 414.0 | 198.0 | 2.09× faster |
| deg2rad | 3 elements | 403.4 | 192.8 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 453.5 | 216.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 395.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,600.0 | 11,700.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,900.0 | 3,750.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,450.0 | 11,600.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 3,700.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Array method: min | 1,024 elements | 1,027.4 | 486.6 | 2.11× faster |
| expm1 | 3 elements | 434.0 | 205.5 | 2.11× faster |
| arctan2 | 1,024 elements | 14,271.0 | 6,753.7 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,250.0 | 2.12× faster |
| bincount | 3 elements | 456.5 | 215.0 | 2.12× faster |
| integer multiply | 1,024 elements, int64 | 1,190.2 | 560.5 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,050.0 | 9,900.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 449.9 | 211.4 | 2.13× faster |
| bitwise xor | 3 elements | 438.7 | 206.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| degrees | 3 elements | 422.9 | 198.5 | 2.13× faster |
| exp | 3 elements | 446.5 | 209.5 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,900.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,900.0 | 9,800.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,700.0 | 9,700.0 | 2.13× faster |
| integer pow | 3 elements, int64 | 431.1 | 202.0 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 478.9 | 223.8 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| log2 | 3 elements | 455.5 | 212.5 | 2.14× faster |
| var | 3 elements | 10,580.0 | 4,925.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| log | 3 elements | 434.5 | 202.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 455.5 | 211.7 | 2.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 440.0 | 2.16× faster |
| hypot | 3 elements | 441.3 | 204.3 | 2.16× faster |
| log10 | 3 elements | 432.5 | 199.5 | 2.17× faster |
| bitwise and | 3 elements | 445.1 | 205.1 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,700.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,550.0 | 11,300.0 | 2.17× faster |
| power | 1,024 elements | 19,599.0 | 9,006.1 | 2.18× faster |
| integer remainder | 3 elements, int64 | 460.7 | 211.7 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,400.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,450.0 | 4,800.0 | 2.18× faster |
| integer less equal | 3 elements, int64 | 436.9 | 200.6 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,750.0 | 8,600.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,200.0 | 3,300.0 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 6,296.8 | 2,883.9 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,700.0 | 2.19× faster |
| bitwise or | 3 elements | 453.9 | 207.7 | 2.19× faster |
| around.decimals | 3 elements | 2,483.5 | 1,136.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,600.0 | 9,850.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,200.0 | 8,750.0 | 2.19× faster |
| pow | 1,024 elements | 19,557.0 | 8,908.9 | 2.20× faster |
| Array method: copy | 3 elements | 305.3 | 138.9 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| sqrt out | 8 elements | 440.0 | 200.0 | 2.20× faster |
| less equal | 3 elements | 453.7 | 206.2 | 2.20× faster |
| isinf | 1,024 elements | 781.5 | 353.5 | 2.21× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,435.0 | 14,670.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,850.0 | 3,550.0 | 2.21× faster |
| integer less | 1,024 elements, int64 | 842.9 | 381.0 | 2.21× faster |
| greater equal | 3 elements | 460.0 | 207.7 | 2.21× faster |
| integer greater | 1,024 elements, int64 | 835.3 | 377.0 | 2.22× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| square | 1,024 elements | 820.0 | 370.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,750.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 4,550.0 | 2.22× faster |
| prod | 1,024 elements | 2,617.0 | 1,178.5 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| integer not equal | 3 elements, int64 | 441.2 | 198.5 | 2.22× faster |
| integer greater equal | 1,024 elements, int64 | 846.1 | 379.7 | 2.23× faster |
| where(condition): 1d | 512 elements | 2,140.0 | 960.0 | 2.23× faster |
| argmax | 1,024 elements | 1,341.5 | 601.5 | 2.23× faster |
| integer less | 3 elements, int64 | 441.7 | 197.9 | 2.23× faster |
| integer greater | 3 elements, int64 | 440.4 | 197.3 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,000.0 | 2.23× faster |
| matmul | 1,024 elements | 1,137.8 | 509.1 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,250.0 | 1,900.0 | 2.24× faster |
| integer equal | 3 elements, int64 | 450.4 | 201.2 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,100.0 | 12,100.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,400.0 | 13,100.0 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.0 | 730.0 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 853.6 | 379.7 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Arguments: bincount weights | 8 elements | 630.0 | 280.0 | 2.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,760.0 | 780.0 | 2.26× faster |
| less | 3 elements | 463.3 | 205.3 | 2.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 3,100.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,000.0 | 3,100.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,600.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,250.0 | 11,600.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| not equal | 3 elements | 459.3 | 202.9 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,540.0 | 680.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 446.5 | 196.7 | 2.27× faster |
| equal | 3 elements | 467.0 | 205.7 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,300.0 | 12,900.0 | 2.27× faster |
| round.decimals | 3 elements | 2,444.0 | 1,076.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,600.0 | 11,700.0 | 2.27× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,050.0 | 900.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| concatenate | 1,024 elements | 1,385.0 | 608.0 | 2.28× faster |
| Array method: flatten | 3 elements | 305.3 | 134.0 | 2.28× faster |
| greater | 3 elements | 463.9 | 203.6 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,200.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,200.0 | 2.28× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,530.0 | 670.0 | 2.28× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| maximum | 3 elements | 459.3 | 200.7 | 2.29× faster |
| isnan | 3 elements | 453.5 | 198.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.divmod | 3 elements | 1,322.0 | 575.9 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| logical and | 3 elements | 458.2 | 199.0 | 2.30× faster |
| dot | 1,024 elements | 878.2 | 381.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 11,800.0 | 2.31× faster |
| Output reuse: abs | 512 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,800.0 | 12,900.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| minimum | 3 elements | 464.6 | 200.9 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 2,800.0 | 2.32× faster |
| cumprod | 1,024 elements | 5,053.5 | 2,170.5 | 2.33× faster |
| signbit | 3 elements | 451.0 | 193.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| isinf | 3 elements | 443.5 | 189.0 | 2.35× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,303.2 | 555.1 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| in-place bitwise xor | 1,024 elements | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,510.0 | 640.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,500.0 | 2.36× faster |
| Output reuse: add | 512 × 3, float64 | 1,180.0 | 500.0 | 2.36× faster |
| isfinite | 3 elements | 445.0 | 188.5 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,960.0 | 2,100.0 | 2.36× faster |
| operator.xor | 1,024 elements | 1,416.5 | 599.6 | 2.36× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: greater | 512 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,284.3 | 541.3 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| floor | 3 elements | 413.5 | 173.8 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 2,900.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,200.0 | 2,600.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 16,570.0 | 6,905.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| column stack | 1,024 elements | 3,514.0 | 1,463.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| integer equal | 1,024 elements, int64 | 788.9 | 325.6 | 2.42× faster |
| where(condition): 2d | 512 × 2 | 7,115.0 | 2,930.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,100.0 | 2.43× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 381.5 | 157.0 | 2.43× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,540.0 | 630.0 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 470.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,200.0 | 11,500.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 2,200.0 | 2.45× faster |
| integer not equal | 1,024 elements, int64 | 815.1 | 331.9 | 2.46× faster |
| Array method: astype | 1,024 elements | 1,219.9 | 496.1 | 2.46× faster |
| Output reuse: amin | 512 × 3, float64 | 16,165.0 | 6,570.0 | 2.46× faster |
| operator.floordiv | 3 elements | 492.3 | 200.0 | 2.46× faster |
| Output reuse: concatenate | 8 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,380.0 | 1,370.0 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 482.5 | 195.5 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 21,635.0 | 8,720.0 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 479.1 | 192.9 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,600.0 | 10,700.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 495.8 | 199.4 | 2.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| ceil | 3 elements | 436.6 | 174.4 | 2.50× faster |
| operator.left shift | 3 elements | 506.5 | 201.7 | 2.51× faster |
| arange | 3 elements | 473.5 | 188.5 | 2.51× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| integer operator.greater equal | 1,024 elements, int64 | 904.4 | 360.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,600.0 | 7,800.0 | 2.51× faster |
| Array method: astype | 3 elements | 428.2 | 170.4 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,650.0 | 7,400.0 | 2.52× faster |
| transpose | 16 × 64 | 426.5 | 169.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 464.3 | 182.3 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| integer operator.less | 1,024 elements, int64 | 912.0 | 356.4 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,180.0 | 1,630.0 | 2.56× faster |
| integer negative | 1,024 elements, int64 | 741.3 | 288.8 | 2.57× faster |
| transpose | 1 × 3 | 406.0 | 158.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 497.5 | 193.1 | 2.58× faster |
| interp.unordered | 1,024 elements | 38,036.5 | 14,761.5 | 2.58× faster |
| Output reuse: not equal | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| arccos | 3 elements | 419.5 | 162.6 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| inner | 1,024 elements | 1,096.5 | 423.0 | 2.59× faster |
| integer minimum | 3 elements, int64 | 436.5 | 168.2 | 2.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 922.5 | 355.3 | 2.60× faster |
| sin | 3 elements | 403.5 | 155.2 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| indices | 32 × 32 | 4,196.0 | 1,612.0 | 2.60× faster |
| squared length | 1,024 elements | 958.6 | 367.2 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,200.0 | 10,400.0 | 2.62× faster |
| integer operator.less equal | 3 elements, int64 | 482.5 | 184.4 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| tan | 3 elements | 418.8 | 159.8 | 2.62× faster |
| integer operator.greater | 1,024 elements, int64 | 928.6 | 354.1 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| operator.right shift | 3 elements | 485.1 | 184.7 | 2.63× faster |
| cos | 3 elements | 406.6 | 154.8 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,750.0 | 2.63× faster |
| integer add | 1,024 elements, int64 | 1,124.9 | 426.7 | 2.64× faster |
| integer maximum | 3 elements, int64 | 438.1 | 165.6 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| invert | 3 elements | 405.3 | 152.7 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 9,900.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 750.0 | 2.67× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 270.0 | 2.67× faster |
| integer operator.bitwise or | 3 elements, int64 | 493.7 | 185.1 | 2.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 485.1 | 181.7 | 2.67× faster |
| result type | 3 elements | 222.4 | 83.3 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,650.0 | 11,100.0 | 2.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,310.0 | 490.0 | 2.67× faster |
| logical not | 3 elements | 412.4 | 154.2 | 2.67× faster |
| nonzero | 3 elements | 590.0 | 220.5 | 2.68× faster |
| bitwise invert | 3 elements | 407.8 | 152.4 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,700.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 2,200.0 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 4,400.0 | 2.68× faster |
| integer operator.less | 3 elements, int64 | 487.0 | 181.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 402.2 | 149.8 | 2.68× faster |
| integer operator.greater | 3 elements, int64 | 485.0 | 180.6 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 5,100.0 | 2.69× faster |
| integer divmod | 3 elements, int64 | 1,207.0 | 449.3 | 2.69× faster |
| Output reuse: sign | 512 × 3, float64 | 1,560.0 | 580.0 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| integer positive | 3 elements, int64 | 395.7 | 146.3 | 2.70× faster |
| integer operator.not equal | 3 elements, int64 | 483.3 | 178.6 | 2.71× faster |
| integer operator.greater equal | 3 elements, int64 | 488.5 | 180.5 | 2.71× faster |
| operator.matmul | 1,024 elements | 1,143.5 | 422.0 | 2.71× faster |
| copy | 3 elements | 568.5 | 209.5 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| nanmax | 1,024 elements, finite/NaN | 3,412.0 | 1,256.5 | 2.72× faster |
| shape | 3 elements | 244.5 | 90.0 | 2.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| positive | 3 elements | 409.2 | 150.4 | 2.72× faster |
| shape | 1,024 elements | 245.5 | 90.0 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 489.6 | 179.0 | 2.74× faster |
| sign | 3 elements | 420.0 | 153.4 | 2.74× faster |
| bitwise not | 3 elements | 418.2 | 152.7 | 2.74× faster |
| integer absolute | 3 elements, int64 | 392.1 | 143.0 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,750.0 | 2.74× faster |
| nanmin | 1,024 elements, finite/NaN | 3,469.5 | 1,264.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.0 | 1,650.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,750.0 | 9,700.0 | 2.76× faster |
| result type | 1,024 elements | 227.3 | 82.4 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,100.0 | 10,500.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 2,200.0 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,410.0 | 1,590.0 | 2.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,650.0 | 4,200.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 440.5 | 158.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,700.0 | 2,050.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,950.0 | 700.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,400.0 | 860.0 | 2.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,215.0 | 5,445.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,750.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 14,000.0 | 5,000.0 | 2.80× faster |
| integer operator.negative | 1,024 elements, int64 | 766.0 | 273.5 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| squared distance | 1,024 elements | 2,025.5 | 719.5 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,050.0 | 10,300.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| count nonzero | 3 elements | 323.5 | 114.5 | 2.83× faster |
| integer abs | 3 elements, int64 | 403.6 | 142.8 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer subtract | 1,024 elements, int64 | 1,192.1 | 418.3 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,000.0 | 2,800.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 1,010.0 | 2.86× faster |
| operator.xor | 3 elements | 575.6 | 201.0 | 2.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,650.0 | 7,200.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Array method: flatten | 1,024 elements | 582.0 | 202.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| unravel index | 3 elements | 962.0 | 333.0 | 2.89× faster |
| argmin | 1,024 elements | 1,397.5 | 483.5 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 1,400.0 | 2.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,360.0 | 470.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| integer operator.equal | 1,024 elements, int64 | 890.1 | 305.5 | 2.91× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 894.9 | 306.4 | 2.92× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 380.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,350.0 | 9,700.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| reshape | 1,024 elements | 768.0 | 262.5 | 2.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,200.0 | 410.0 | 2.93× faster |
| Output reuse: divide | 8 × 3, float64 | 675.0 | 230.0 | 2.93× faster |
| absolute | 3 elements | 414.8 | 141.3 | 2.94× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,500.0 | 850.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| random.rand | 1,024 elements | 7,045.5 | 2,391.0 | 2.95× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,505.0 | 850.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,900.0 | 2,000.0 | 2.95× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| abs | 3 elements | 417.9 | 141.3 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 405.5 | 136.7 | 2.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 1,600.0 | 2.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,850.0 | 2.97× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,960.0 | 2,340.0 | 2.97× faster |
| empty like | 1,024 elements | 505.5 | 169.0 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,512.5 | 503.0 | 3.01× faster |
| negative | 3 elements | 426.0 | 141.4 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 6,600.0 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,200.0 | 2,700.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| sqrt | 3 elements | 414.3 | 135.9 | 3.05× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,930.0 | 960.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D vector absolute value | pre-existing rows | 418.3 | 136.1 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,000.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| reshape | 3 elements | 767.0 | 248.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: fromiter count | 512 Python integers | 9,275.0 | 2,970.0 | 3.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,735.0 | 1,195.0 | 3.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 470.0 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 419.8 | 134.2 | 3.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,500.0 | 3.13× faster |
| operator.divmod | 1,024 elements | 10,849.5 | 3,461.1 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,555.0 | 815.0 | 3.13× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,640.0 | 840.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| integer operator.add | 1,024 elements, int64 | 1,238.4 | 391.1 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Array method: copy | 1,024 elements | 680.8 | 214.8 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,050.0 | 330.0 | 3.18× faster |
| moveaxis | 16 × 64 | 2,399.0 | 753.5 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 2,100.0 | 3.19× faster |
| Array method: prod | 3 elements | 728.0 | 228.0 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 425.4 | 133.1 | 3.20× faster |
| array equiv | 3 elements | 1,838.5 | 575.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: index range | 512 × 3, float64 | 30,130.0 | 9,415.0 | 3.20× faster |
| where | 1,024 elements | 2,293.5 | 714.8 | 3.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| integer operator.positive | 3 elements, int64 | 428.6 | 132.9 | 3.22× faster |
| vstack | 1,024 elements | 3,132.5 | 970.0 | 3.23× faster |
| integer operator.negative | 3 elements, int64 | 440.0 | 136.2 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,070.0 | 330.0 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,120.0 | 3,120.0 | 3.24× faster |
| fliplr | 1,024 elements | 415.5 | 128.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,514.6 | 2,928.3 | 3.25× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,200.0 | 5,600.0 | 3.25× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 5,600.0 | 3.25× faster |
| bool | scalar 3 | 292.5 | 90.0 | 3.25× faster |
| moveaxis | 1 × 3 | 2,384.0 | 731.5 | 3.26× faster |
| linspace: retstep=True | 512 samples | 6,395.0 | 1,960.0 | 3.26× faster |
| diag | 3 elements | 1,173.0 | 359.5 | 3.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| bool | scalar 1,024 | 291.0 | 89.0 | 3.27× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,700.0 | 4,800.0 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 2,095.0 | 640.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| fliplr | 3 elements | 416.5 | 127.0 | 3.28× faster |
| Arguments: index range | 8 × 3, float64 | 2,460.0 | 750.0 | 3.28× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| take | 1,024 elements | 4,601.0 | 1,401.5 | 3.28× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,480.0 | 755.0 | 3.28× faster |
| linspace: dtype=bool | 512 samples | 8,085.0 | 2,460.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 525.0 | 159.5 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| frombuffer.offset | 1,024 elements | 529.5 | 160.5 | 3.30× faster |
| 2D vector unary plus | pre-existing rows | 432.9 | 131.2 | 3.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,620.0 | 490.0 | 3.31× faster |
| integer operator.absolute | 3 elements, int64 | 424.7 | 128.4 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,285.0 | 690.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,650.0 | 800.0 | 3.31× faster |
| diag | 32 elements | 1,579.0 | 475.0 | 3.32× faster |
| bincount | 1,024 elements | 1,594.5 | 479.5 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 921.8 | 276.9 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 600.0 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 600.0 | 3.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,300.0 | 390.0 | 3.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,309.9 | 391.7 | 3.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,050.0 | 4,500.0 | 3.34× faster |
| divmod | 1,024 elements | 15,188.0 | 4,535.8 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| diff | 3 elements | 2,040.0 | 608.0 | 3.36× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.0 | 300.0 | 3.37× faster |
| fromiter | 1,024 elements | 17,285.0 | 5,133.5 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| unique: return counts | 512 elements | 15,225.0 | 4,510.0 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| copy | 1,024 elements | 946.0 | 279.5 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 966.8 | 282.6 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,850.0 | 2,000.0 | 3.43× faster |
| sort | 3 elements, non-monotonic | 1,029.5 | 300.5 | 3.43× faster |
| Arguments: take clip | 512 × 3, float64 | 6,380.0 | 1,860.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 979.9 | 284.8 | 3.44× faster |
| Array method: min | 3 elements | 728.1 | 211.6 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,750.0 | 3,700.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 988.9 | 286.9 | 3.45× faster |
| Array method: sum | 1,024 elements | 982.4 | 284.5 | 3.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,100.0 | 3.45× faster |
| isclose | 1,024 elements | 20,088.0 | 5,806.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,500.0 | 3,900.0 | 3.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,500.0 | 1,300.0 | 3.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,545.0 | 1,890.0 | 3.46× faster |
| column stack | 3 elements | 2,258.0 | 652.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as left operand | 989.8 | 285.7 | 3.46× faster |
| rollaxis | 16 × 64 | 728.0 | 210.0 | 3.47× faster |
| eye | 32 × 32 | 1,657.5 | 478.0 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 986.4 | 284.1 | 3.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 1,900.0 | 3.47× faster |
| count nonzero | 1,024 elements | 1,056.0 | 304.0 | 3.47× faster |
| Array method: max | 3 elements | 755.9 | 217.5 | 3.48× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 210.0 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 990.9 | 284.9 | 3.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| linspace: dtype=int64 | 512 samples | 9,050.0 | 2,600.0 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 990.0 | 284.4 | 3.48× faster |
| array equal | 3 elements | 1,435.5 | 411.5 | 3.49× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,950.0 | 1,130.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 600.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 600.0 | 3.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,024.4 | 292.6 | 3.50× faster |
| linspace: endpoint=False | 512 samples | 5,690.0 | 1,620.0 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 965.5 | 274.0 | 3.52× faster |
| Output reuse: less | 8 × 3, float64 | 705.0 | 200.0 | 3.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,950.0 | 1,120.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,780.5 | 9,560.2 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,020.2 | 288.5 | 3.54× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,020.6 | 288.4 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,022.6 | 288.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 2,000.0 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,028.7 | 289.5 | 3.55× faster |
| random.uniform | 1,024 elements | 9,211.0 | 2,592.0 | 3.55× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| random.rand | 3 elements | 661.5 | 186.0 | 3.56× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,605.0 | 450.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,650.0 | 4,100.0 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,800.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,360.0 | 380.0 | 3.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 430.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 1,950.0 | 3.59× faster |
| vstack | 3 elements | 2,479.0 | 690.5 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,007.4 | 280.1 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,340.0 | 650.0 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,042.4 | 289.4 | 3.60× faster |
| flatnonzero | 3 elements | 1,111.5 | 308.0 | 3.61× faster |
| Array protocol: iter | 1,024 int64 elements | 33,694.0 | 9,333.8 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,280.0 | 630.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.0 | 102.0 | 3.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,760.0 | 760.0 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 550.0 | 3.64× faster |
| around | 1,024 elements | 1,523.0 | 418.0 | 3.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 600.0 | 3.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,100.0 | 4,100.0 | 3.68× faster |
| clip | 1,024 elements | 2,973.9 | 805.6 | 3.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| allclose | 1,024 elements | 22,586.5 | 6,096.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| ptp | 1,024 elements | 3,018.5 | 811.5 | 3.72× faster |
| Output reuse: sum | 512 × 3, float64 | 7,475.0 | 2,005.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 3,800.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,350.0 | 3,300.0 | 3.74× faster |
| 3D vector negation | pre-existing rows | 450.9 | 120.4 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 370.0 | 3.76× faster |
| 2D vector negation | pre-existing rows | 451.3 | 120.0 | 3.76× faster |
| broadcast arrays | 1,024 elements | 1,308.0 | 347.5 | 3.76× faster |
| distance | 1,024 elements | 2,954.9 | 782.8 | 3.77× faster |
| intp | scalar 1,024 | 336.0 | 89.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,030.0 | 1,330.0 | 3.78× faster |
| Output reuse: invert | 512 × 3, int64 | 1,630.0 | 430.0 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 290.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| int64 | scalar 3 | 322.5 | 85.0 | 3.79× faster |
| round | 1,024 elements | 1,679.4 | 442.5 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 200.0 | 3.80× faster |
| intp | scalar 3 | 332.5 | 87.5 | 3.80× faster |
| cumsum | 1,024 elements | 4,492.0 | 1,180.5 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,410.0 | 370.0 | 3.81× faster |
| isneginf | 1,024 elements | 2,853.5 | 747.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,400.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,790.0 | 730.0 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,900.0 | 1,020.0 | 3.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,905.0 | 1,020.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| stack | 1,024 elements | 3,306.6 | 859.6 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 2,000.0 | 3.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,425.0 | 370.0 | 3.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,500.0 | 6,100.0 | 3.85× faster |
| amin | 1,024 elements | 1,635.6 | 424.1 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,450.0 | 3.86× faster |
| int64 | scalar 1,024 | 332.5 | 86.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,200.0 | 3.88× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,900.0 | 490.0 | 3.88× faster |
| linspace: dtype=float64 | 512 samples | 9,015.0 | 2,320.0 | 3.89× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,480.0 | 890.0 | 3.91× faster |
| expand dims | 1,024 elements | 1,457.0 | 372.5 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,255.0 | 320.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,100.0 | 4,100.0 | 3.93× faster |
| amax | 1,024 elements | 1,633.0 | 415.7 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| cross | 1,024 × 3 | 27,804.0 | 7,066.4 | 3.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| divmod | 3 elements | 1,316.0 | 332.7 | 3.96× faster |
| broadcast arrays | 3 elements | 1,377.5 | 348.0 | 3.96× faster |
| searchsorted | 1,024 elements | 15,679.5 | 3,960.0 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 615.6 | 155.4 | 3.96× faster |
| rollaxis | 1 × 3 | 761.0 | 192.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,150.0 | 3.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,590.0 | 400.0 | 3.98× faster |
| eye | 2 × 2 | 1,457.0 | 366.5 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 772.5 | 194.3 | 3.98× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,550.0 | 3,400.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 450.0 | 4.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 340.0 | 4.00× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,800.0 | 450.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 771.0 | 192.2 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,850.0 | 3,700.0 | 4.01× faster |
| positive | 1,024 elements | 879.9 | 218.9 | 4.02× faster |
| unique: return index | 512 elements | 17,790.0 | 4,420.0 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,275.0 | 1,310.0 | 4.03× faster |
| 2D vector addition | existing row, tuple as right operand | 767.7 | 190.6 | 4.03× faster |
| Array method: any | 3 elements | 1,579.0 | 391.5 | 4.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,540.0 | 1,620.0 | 4.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,545.0 | 1,620.0 | 4.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 200.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,500.0 | 4.06× faster |
| Output reuse: stack | 8 × 3, float64 | 2,640.0 | 650.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,200.0 | 4.06× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 765.5 | 188.2 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 779.8 | 191.5 | 4.07× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,585.0 | 880.0 | 4.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,100.0 | 1,250.0 | 4.08× faster |
| array equiv | 1,024 elements | 2,970.5 | 727.5 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,600.0 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 775.5 | 189.9 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 3,100.0 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,905.0 | 465.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,750.0 | 3,600.0 | 4.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,050.0 | 500.0 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 814.4 | 198.4 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,750.0 | 1,400.0 | 4.11× faster |
| Output reuse: right shift | 512 × 3, int64 | 3,000.0 | 730.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as left operand | 775.9 | 188.8 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,750.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,265.0 | 2,735.0 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,300.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,800.0 | 3,585.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| determinant | 32 × 32 | 11,171.5 | 2,696.1 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,250.0 | 300.0 | 4.17× faster |
| identity | 2 × 2 | 1,679.5 | 403.0 | 4.17× faster |
| trace | 32 × 32 | 1,320.0 | 316.5 | 4.17× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,950.0 | 6,700.0 | 4.17× faster |
| array equal | 1,024 elements | 2,342.0 | 561.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 819.9 | 196.3 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 813.7 | 194.8 | 4.18× faster |
| 3D vector addition | existing row, tuple as right operand | 811.6 | 193.3 | 4.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| diff | 1,024 elements | 2,880.0 | 684.5 | 4.21× faster |
| broadcast to | 1,024 elements | 2,295.5 | 545.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 814.3 | 193.2 | 4.21× faster |
| ix  | 1,024 elements | 2,219.7 | 525.7 | 4.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,950.0 | 3,300.0 | 4.23× faster |
| linalg.det | 32 × 32 | 11,444.5 | 2,705.8 | 4.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 430.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 3,400.0 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.5 | 181.2 | 4.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,195.0 | 990.0 | 4.24× faster |
| broadcast to | 3 elements | 2,225.5 | 525.0 | 4.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,460.0 | 580.0 | 4.24× faster |
| Array protocol: contains | 1,024 int64 elements | 2,441.5 | 575.1 | 4.25× faster |
| full | 3 elements | 822.0 | 193.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| expand dims | 3 elements | 1,477.0 | 347.5 | 4.25× faster |
| take | 3 elements | 1,093.0 | 257.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as left operand | 814.9 | 191.3 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,050.0 | 2,800.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,200.0 | 4.32× faster |
| trace | 1 × 3 | 1,285.0 | 297.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 805.7 | 185.9 | 4.33× faster |
| stack | 3 elements | 2,389.3 | 550.5 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 828.2 | 190.6 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,335.0 | 1,220.0 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,150.0 | 5,750.0 | 4.37× faster |
| identity | 32 × 32 | 2,267.0 | 516.5 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 2,800.0 | 4.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,200.0 | 500.0 | 4.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| degrees | 1,024 elements | 2,156.2 | 488.6 | 4.41× faster |
| full like | 3 elements | 1,149.0 | 260.0 | 4.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,870.0 | 2,230.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,550.0 | 350.0 | 4.43× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,000.0 | 6,300.0 | 4.44× faster |
| ravel multi index | 3 elements | 1,218.5 | 273.5 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| ix  | 3 elements | 2,273.4 | 508.3 | 4.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,650.0 | 4.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 986.2 | 219.9 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,530.0 | 560.0 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 27,290.0 | 6,040.0 | 4.52× faster |
| rad2deg | 1,024 elements | 2,165.1 | 479.0 | 4.52× faster |
| integer true divide | 3 elements, int64 | 1,074.1 | 237.4 | 4.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 3,200.0 | 4.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,700.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,700.0 | 4.53× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 650.0 | 4.54× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,200.0 | 4.55× faster |
| meshgrid | two 32-element vectors | 13,651.0 | 3,003.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,450.0 | 4.55× faster |
| integer divide | 3 elements, int64 | 1,072.2 | 235.3 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| outer | 1,024 elements | 17,087.0 | 3,735.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,900.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,900.0 | 4.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,750.0 | 3,200.0 | 4.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 4,750.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Output reuse: fmin | 512 × 3, float64 | 2,040.0 | 440.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,975.0 | 640.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 5,700.0 | 4.67× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,200.0 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,550.0 | 4,600.0 | 4.68× faster |
| left shift | 1,024 elements | 1,748.2 | 372.6 | 4.69× faster |
| all | 1,024 elements | 3,391.7 | 721.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,075.0 | 440.0 | 4.72× faster |
| full | 1,024 elements | 1,184.0 | 251.0 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,700.0 | 4,600.0 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,750.0 | 4,600.0 | 4.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 650.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| broadcast shapes | 1,024 elements | 1,386.0 | 291.5 | 4.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,095.0 | 1,700.0 | 4.76× faster |
| broadcast shapes | 3 elements | 1,381.5 | 289.5 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 4,600.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| interp.unordered | 3 elements | 965.0 | 201.5 | 4.79× faster |
| Array method: all | 1,024 elements | 4,236.0 | 883.4 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| right shift | 1,024 elements | 2,022.0 | 419.1 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| operator.right shift | 1,024 elements | 1,985.0 | 407.2 | 4.87× faster |
| full like | 1,024 elements | 1,489.5 | 305.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,500.0 | 4.91× faster |
| interp | 3 elements | 1,049.0 | 213.5 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| Output reuse: radians | 512 × 3, float64 | 2,720.0 | 550.0 | 4.95× faster |
| vecdot | 3 elements | 900.0 | 181.5 | 4.96× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,100.0 | 4.96× faster |
| flatnonzero | 1,024 elements | 5,150.5 | 1,038.0 | 4.96× faster |
| nonzero | 1,024 elements | 4,747.0 | 956.0 | 4.97× faster |
| isposinf | 1,024 elements | 3,463.0 | 696.5 | 4.97× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,950.0 | 2,200.0 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 7,120.0 | 1,430.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,000.0 | 400.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,865.0 | 770.0 | 5.02× faster |
| integer positive | 1,024 elements, int64 | 1,073.7 | 213.0 | 5.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,250.0 | 4,400.0 | 5.06× faster |
| searchsorted | 3 elements | 1,052.0 | 207.5 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,950.0 | 5,895.0 | 5.08× faster |
| repeat | 3 elements | 1,024.0 | 201.5 | 5.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,240.0 | 440.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,350.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,400.0 | 5.11× faster |
| integer operator.true divide | 3 elements, int64 | 1,110.5 | 216.5 | 5.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,500.0 | 2,240.0 | 5.13× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,620.0 | 510.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,880.0 | 1,725.0 | 5.15× faster |
| Output reuse: mean | 512 × 3, float64 | 10,605.0 | 2,060.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,200.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,200.0 | 5.17× faster |
| hstack | 1,024 elements | 2,594.3 | 500.9 | 5.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,180.0 | 1,770.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: var | 512 × 3, float64 | 29,060.0 | 5,580.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,850.0 | 5,915.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,000.0 | 4,600.0 | 5.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,270.0 | 435.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: var correction | 512 × 3, float64 | 29,750.0 | 5,680.0 | 5.24× faster |
| where | 3 elements | 1,022.5 | 195.0 | 5.24× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,740.0 | 710.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 1,300.0 | 5.27× faster |
| operator.left shift | 1,024 elements | 1,921.3 | 361.3 | 5.32× faster |
| fabs | 1,024 elements | 2,704.5 | 508.0 | 5.32× faster |
| argmin | 3 elements | 1,102.5 | 207.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,845.0 | 720.0 | 5.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,155.0 | 1,150.0 | 5.35× faster |
| Arguments: std correction | 512 × 3, float64 | 30,995.0 | 5,785.0 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 34,681.0 | 6,463.8 | 5.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,860.0 | 5,565.0 | 5.37× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,010.0 | 5,770.0 | 5.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,300.0 | 800.0 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 800.0 | 5.38× faster |
| matmul | 3 elements | 1,040.2 | 193.3 | 5.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 650.0 | 5.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,300.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Array method: mean | 1,024 elements | 2,588.0 | 475.0 | 5.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,830.0 | 1,070.0 | 5.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,800.0 | 880.0 | 5.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,855.0 | 520.0 | 5.49× faster |
| Arguments: unique equal nan | 512 elements | 14,455.0 | 2,630.0 | 5.50× faster |
| hypot | 1,024 elements | 5,633.1 | 1,024.6 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.positive | 1,024 elements, int64 | 1,091.8 | 198.4 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,450.0 | 2,800.0 | 5.52× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,300.0 | 2,400.0 | 5.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,500.0 | 630.0 | 5.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 1,400.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,080.0 | 550.0 | 5.60× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,845.0 | 3,715.0 | 5.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,190.0 | 210.0 | 5.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,520.0 | 1,315.0 | 5.72× faster |
| 2D vector cross product | pre-existing rows | 487.0 | 84.8 | 5.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,800.0 | 5.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,950.0 | 860.0 | 5.76× faster |
| Array method: sum | 3 elements | 662.1 | 114.6 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 500.0 | 5.80× faster |
| array split | 1,024 elements | 6,872.0 | 1,183.5 | 5.81× faster |
| interp | 1,024 elements | 8,041.5 | 1,382.5 | 5.82× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,230.0 | 555.0 | 5.82× faster |
| zeros like: dtype=bool | 8 elements | 1,340.0 | 230.0 | 5.83× faster |
| array split | 3 elements | 5,959.0 | 1,022.5 | 5.83× faster |
| meshgrid | two 3-element vectors | 11,846.5 | 2,031.5 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| split | 3 elements | 6,566.0 | 1,119.5 | 5.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,295.0 | 560.0 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| argmax | 3 elements | 1,142.5 | 193.0 | 5.92× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 2,700.0 | 5.93× faster |
| split | 1,024 elements | 7,751.5 | 1,305.5 | 5.94× faster |
| integer operator.matmul | 3 elements, int64 | 1,011.7 | 170.2 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,780.0 | 2,150.0 | 5.94× faster |
| repeat | 1,024 elements | 7,151.0 | 1,203.0 | 5.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,785.0 | 800.0 | 5.98× faster |
| sum | 1,024 elements | 1,805.8 | 301.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,900.0 | 6.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,000.0 | 3,000.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,220.0 | 3,030.0 | 6.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,445.0 | 12,630.0 | 6.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,350.0 | 4,500.0 | 6.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,050.0 | 2,800.0 | 6.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,785.0 | 12,440.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| std | 1,024 elements | 12,817.0 | 2,090.0 | 6.13× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,486.0 | 3,494.5 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 1,355.0 | 220.0 | 6.16× faster |
| around | 3 elements | 1,035.0 | 168.0 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,610.0 | 1,220.0 | 6.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,130.0 | 980.0 | 6.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,919.0 | 4,131.5 | 6.27× faster |
| array | 1,024 elements | 37,453.0 | 5,955.1 | 6.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 10,700.0 | 1,700.0 | 6.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,020.0 | 795.0 | 6.31× faster |
| zeros like: dtype=int | 8 elements | 1,330.0 | 210.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,550.0 | 6.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,800.0 | 1,220.0 | 6.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| radians | 1,024 elements | 2,134.5 | 333.3 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 1,406.5 | 219.5 | 6.41× faster |
| random.randint | 1,024 elements | 12,895.0 | 2,005.5 | 6.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,280.0 | 10,755.0 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 2,900.0 | 6.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,105.0 | 10,865.0 | 6.45× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,065.0 | 935.0 | 6.49× faster |
| deg2rad | 1,024 elements | 2,147.5 | 330.8 | 6.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,800.0 | 6.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,770.0 | 1,040.0 | 6.51× faster |
| argwhere | 1,024 elements | 7,584.8 | 1,164.1 | 6.52× faster |
| Array method: mean | 3 elements | 2,189.0 | 335.0 | 6.53× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,245.0 | 5,470.0 | 6.63× faster |
| Output reuse: amax | 8 × 3, float64 | 2,400.0 | 360.0 | 6.67× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,700.0 | 6.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,300.0 | 4,500.0 | 6.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,610.0 | 535.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,620.0 | 240.0 | 6.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,600.0 | 2,900.0 | 6.76× faster |
| ones | 1,024 elements | 1,320.3 | 194.9 | 6.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,650.0 | 390.0 | 6.79× faster |
| zeros like: dtype=bool | 512 elements | 1,500.0 | 220.0 | 6.82× faster |
| zeros like: dtype=int | 512 elements | 1,640.0 | 240.0 | 6.83× faster |
| ravel multi index | 1,024 elements | 6,427.0 | 939.0 | 6.84× faster |
| Output reuse: amin | 8 × 3, float64 | 2,465.0 | 360.0 | 6.85× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,200.0 | 2,800.0 | 6.86× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,550.0 | 2,700.0 | 6.87× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,400.0 | 3,100.0 | 6.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,915.0 | 565.0 | 6.93× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,105.0 | 880.0 | 6.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,145.0 | 450.0 | 6.99× faster |
| Output reuse: prod | 512 × 3, float64 | 6,780.0 | 970.0 | 6.99× faster |
| nansum | 1,024 elements, finite/NaN | 10,216.0 | 1,461.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,150.0 | 730.0 | 7.05× faster |
| ones like | 3 elements | 1,338.5 | 188.0 | 7.12× faster |
| Arguments: unique options | 512 elements | 34,865.0 | 4,890.0 | 7.13× faster |
| operator.matmul | 3 elements | 1,016.5 | 142.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,315.0 | 740.0 | 7.18× faster |
| Array method: all | 3 elements | 1,568.4 | 217.7 | 7.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,740.0 | 3,140.0 | 7.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: interp period | 8 elements | 11,185.0 | 1,540.0 | 7.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 323,035.0 | 43,920.0 | 7.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,300.0 | 7.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,560.0 | 3,300.0 | 7.44× faster |
| ones | 3 elements | 940.2 | 126.2 | 7.45× faster |
| sin | 1,024 elements | 4,432.5 | 594.3 | 7.46× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,090.0 | 280.0 | 7.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,050.0 | 2,000.0 | 7.52× faster |
| inner | 3 elements | 979.0 | 129.5 | 7.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,890.0 | 250.0 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,990.0 | 660.0 | 7.56× faster |
| cos | 1,024 elements | 4,476.6 | 590.7 | 7.58× faster |
| Array method: any | 1,024 elements | 2,648.0 | 348.0 | 7.61× faster |
| round | 3 elements | 1,144.3 | 150.2 | 7.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: sum | 8 × 3, float64 | 2,150.0 | 280.0 | 7.68× faster |
| zeros like | 1,024 elements | 1,398.6 | 182.1 | 7.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,430.0 | 2,790.0 | 7.68× faster |
| indices | 2 × 2 | 2,685.0 | 349.0 | 7.69× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,935.0 | 1,030.0 | 7.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,100.0 | 7.74× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,485.0 | 450.0 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: prod | 8 × 3, float64 | 2,100.0 | 270.0 | 7.78× faster |
| prod | 3 elements | 1,430.0 | 183.5 | 7.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,300.0 | 3,500.0 | 7.80× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,195.0 | 280.0 | 7.84× faster |
| ones like | 1,024 elements | 1,841.5 | 234.0 | 7.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,890.0 | 240.0 | 7.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 26,000.0 | 3,300.0 | 7.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,000.0 | 1,900.0 | 7.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,555.0 | 830.0 | 7.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,300.0 | 670.0 | 7.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,895.0 | 610.0 | 8.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| cumsum | 3 elements | 1,587.5 | 196.5 | 8.08× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,030.0 | 250.0 | 8.12× faster |
| linspace: dtype=int64 | 8 samples | 7,070.0 | 870.0 | 8.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,510.0 | 430.0 | 8.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,950.0 | 3,300.0 | 8.17× faster |
| mean | 1,024 elements | 3,203.5 | 390.0 | 8.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| isneginf | 3 elements | 1,520.0 | 182.0 | 8.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 600.0 | 8.42× faster |
| clip | 3 elements | 2,177.0 | 255.5 | 8.52× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,050.0 | 240.0 | 8.54× faster |
| dot | 3 elements | 753.2 | 87.2 | 8.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,615.0 | 650.0 | 8.64× faster |
| hstack | 3 elements | 1,781.0 | 205.5 | 8.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,010.0 | 230.0 | 8.74× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,840.0 | 210.0 | 8.76× faster |
| unique: return index | 8 elements | 6,060.0 | 690.0 | 8.78× faster |
| linspace | 1,024 elements | 6,734.9 | 762.1 | 8.84× faster |
| zeros like | 3 elements | 1,104.0 | 124.5 | 8.87× faster |
| diagflat | 32 elements | 4,989.0 | 557.5 | 8.95× faster |
| random.uniform | 3 elements | 2,079.0 | 231.5 | 8.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,300.0 | 255.0 | 9.02× faster |
| 3D vector dot product | pre-existing rows | 747.5 | 82.8 | 9.03× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,630.0 | 620.0 | 9.08× faster |
| 2D vector dot product | pre-existing rows | 750.1 | 82.1 | 9.14× faster |
| tile | 1,024 elements | 3,342.0 | 361.5 | 9.24× faster |
| interp.periodic | 3 elements | 11,628.5 | 1,256.5 | 9.25× faster |
| Output reuse: any | 8 × 3, float64 | 2,320.0 | 250.0 | 9.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| linspace: dtype=float64 | 8 samples | 6,080.0 | 650.0 | 9.35× faster |
| ptp | 3 elements | 2,424.5 | 257.0 | 9.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,770.0 | 610.0 | 9.46× faster |
| any | 3 elements | 2,332.0 | 244.5 | 9.54× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 200.0 | 9.55× faster |
| amin | 3 elements | 1,348.8 | 140.1 | 9.63× faster |
| outer | 3 elements | 2,313.5 | 238.5 | 9.70× faster |
| amax | 3 elements | 1,372.2 | 141.4 | 9.70× faster |
| Output reuse: take | 512 × 3, float64 | 5,940.0 | 610.0 | 9.74× faster |
| diagflat | 3 elements | 4,279.5 | 438.0 | 9.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,220.0 | 220.0 | 10.09× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,755.0 | 570.0 | 10.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 300.0 | 10.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,200.0 | 2,260.0 | 10.27× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,955.0 | 480.0 | 10.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,860.0 | 180.0 | 10.33× faster |
| cumprod | 3 elements | 1,471.2 | 142.0 | 10.36× faster |
| sum | 3 elements | 1,401.2 | 134.8 | 10.39× faster |
| tan | 1,024 elements | 6,610.9 | 634.4 | 10.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,740.0 | 2,170.0 | 10.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,750.0 | 2,170.0 | 10.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,065.0 | 5,525.0 | 10.51× faster |
| linspace: dtype=bool | 8 samples | 6,680.0 | 625.0 | 10.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,505.0 | 420.0 | 10.73× faster |
| Output reuse: all | 512 × 3, float64 | 9,850.0 | 915.0 | 10.77× faster |
| arccos | 1,024 elements | 6,871.3 | 636.9 | 10.79× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,115.0 | 5,360.0 | 10.84× faster |
| isposinf | 3 elements | 2,001.5 | 184.0 | 10.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,810.0 | 5,575.0 | 10.91× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,480.0 | 410.0 | 10.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,095.0 | 5,570.0 | 10.97× faster |
| unique: axis=0, return counts | 512 × 2 | 232,065.0 | 21,050.0 | 11.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,100.0 | 2,700.0 | 11.15× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,950.0 | 2,500.0 | 11.18× faster |
| squared length | 3 elements | 835.5 | 74.6 | 11.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,100.0 | 5,170.0 | 11.24× faster |
| 3D vector squared length | pre-existing rows | 820.5 | 72.7 | 11.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,400.0 | 300.0 | 11.33× faster |
| linspace: retstep=True | 8 samples | 5,575.0 | 490.0 | 11.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,835.0 | 5,380.0 | 11.49× faster |
| linspace: endpoint=False | 8 samples | 4,840.0 | 420.0 | 11.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,000.0 | 1,300.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,000.0 | 1,300.0 | 11.54× faster |
| 2D vector squared length | pre-existing rows | 826.5 | 71.4 | 11.58× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,470.0 | 5,185.0 | 11.66× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 62,395.0 | 5,345.0 | 11.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 56,400.0 | 4,800.0 | 11.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,800.0 | 4,800.0 | 11.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,340.0 | 610.0 | 12.03× faster |
| nansum | 3 elements, finite/NaN | 4,318.5 | 358.0 | 12.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,900.0 | 240.0 | 12.08× faster |
| unique: axis=0, return index | 512 × 2 | 252,755.0 | 20,890.0 | 12.10× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,400.0 | 1,600.0 | 12.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,530.0 | 290.0 | 12.17× faster |
| mean | 3 elements | 2,654.0 | 217.5 | 12.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,495.0 | 200.0 | 12.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,770.0 | 300.0 | 12.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,100.0 | 1,200.0 | 12.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,400.0 | 12.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 276,320.0 | 21,725.0 | 12.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,900.0 | 1,400.0 | 12.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,200.0 | 1,250.0 | 12.96× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,785.0 | 290.0 | 13.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,010.0 | 610.0 | 13.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,900.0 | 1,200.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| unravel index | 1,024 elements | 15,466.0 | 1,165.0 | 13.28× faster |
| tile | 3 elements | 2,697.5 | 203.0 | 13.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,100.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,050.0 | 1,200.0 | 13.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D vector distance | pre-existing rows | 2,059.9 | 151.6 | 13.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 900.0 | 14.11× faster |
| 3D vector distance | pre-existing rows | 2,079.9 | 142.8 | 14.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,480.0 | 4,205.0 | 14.62× faster |
| squared distance | 3 elements | 1,374.4 | 92.2 | 14.91× faster |
| random.seed | seed value | 1,542.0 | 103.0 | 14.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,000.0 | 1,200.0 | 15.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,000.0 | 1,200.0 | 15.00× faster |
| 3D vector squared distance | pre-existing rows | 1,360.1 | 90.4 | 15.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,120.0 | 4,120.0 | 15.08× faster |
| all | 3 elements | 2,196.3 | 144.9 | 15.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,700.0 | 4,070.0 | 15.16× faster |
| any | 1,024 elements | 3,674.0 | 240.5 | 15.28× faster |
| argwhere | 3 elements | 2,355.5 | 153.7 | 15.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,075.0 | 200.0 | 15.37× faster |
| 2D vector length (norm) | pre-existing rows | 1,390.8 | 90.2 | 15.42× faster |
| 3D vector length (norm) | pre-existing rows | 1,407.7 | 91.1 | 15.45× faster |
| linalg.norm | 3 elements | 1,432.3 | 92.2 | 15.53× faster |
| determinant | 3 × 3 | 3,098.3 | 199.0 | 15.57× faster |
| roll | 1,024 elements | 8,399.5 | 535.0 | 15.70× faster |
| random.randint | 3 elements | 4,579.5 | 291.5 | 15.71× faster |
| linalg.det | 3 × 3 | 3,094.7 | 196.4 | 15.76× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,300.0 | 3,910.0 | 15.93× faster |
| distance | 3 elements | 2,397.6 | 150.3 | 15.95× faster |
| 2D vector squared distance | pre-existing rows | 1,394.9 | 86.6 | 16.11× faster |
| Output reuse: mean | 8 × 3, float64 | 4,630.0 | 285.0 | 16.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,780.0 | 1,080.0 | 16.46× faster |
| nanmax | 3 elements, finite/NaN | 2,890.0 | 175.0 | 16.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,740.0 | 220.0 | 17.00× faster |
| Output reuse: any | 512 × 3, float64 | 9,525.0 | 550.0 | 17.32× faster |
| roll | 3 elements | 7,381.5 | 421.5 | 17.51× faster |
| normalize | 3 elements | 2,351.9 | 132.2 | 17.79× faster |
| nanmin | 3 elements, finite/NaN | 2,886.0 | 161.0 | 17.93× faster |
| 3D vector normalization | pre-existing rows | 2,333.4 | 129.4 | 18.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| unique: return counts | 8 elements | 11,090.0 | 600.0 | 18.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: var | 8 × 3, float64 | 11,290.0 | 610.0 | 18.51× faster |
| 2D vector normalization | pre-existing rows | 2,337.0 | 125.8 | 18.58× faster |
| Output reuse: std | 8 × 3, float64 | 11,870.0 | 620.0 | 19.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 750.0 | 19.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,670.0 | 3,815.0 | 19.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,820.0 | 290.0 | 20.07× faster |
| Arguments: unique equal nan | 8 elements | 10,055.0 | 500.0 | 20.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,200.0 | 700.0 | 20.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,300.0 | 700.0 | 20.43× faster |
| linspace | 3 elements | 5,415.0 | 264.9 | 20.44× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,885.0 | 230.0 | 21.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,810.0 | 960.0 | 21.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,950.0 | 550.0 | 21.73× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,580.0 | 3,820.0 | 21.88× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,865.0 | 2,590.0 | 21.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,790.0 | 2,660.0 | 22.10× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,650.0 | 700.0 | 22.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 550.0 | 22.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,285.0 | 2,650.0 | 22.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,500.0 | 600.0 | 22.50× faster |
| Arguments: unique options | 8 elements | 19,660.0 | 870.0 | 22.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,850.0 | 700.0 | 22.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,740.0 | 3,390.0 | 22.93× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,380.0 | 490.0 | 23.22× faster |
| Arguments: var correction | 8 × 3, float64 | 11,410.0 | 490.0 | 23.29× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 85,200.0 | 3,640.0 | 23.41× faster |
| Array protocol: contains | 3 int64 elements | 1,717.3 | 72.3 | 23.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,930.0 | 2,435.0 | 24.20× faster |
| Arguments: std correction | 8 × 3, float64 | 11,470.0 | 470.0 | 24.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,285.0 | 460.0 | 24.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.0 | 500.0 | 25.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,780.0 | 460.0 | 25.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,725.0 | 450.0 | 26.06× faster |
| unique | 3 elements | 7,500.0 | 263.4 | 28.47× faster |
| isclose | 3 elements | 15,225.5 | 423.0 | 35.99× faster |
| std | 3 elements | 10,702.5 | 293.5 | 36.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,965.0 | 1,045.0 | 42.07× faster |
| unique: axis=0, return index | 8 × 2 | 36,340.0 | 730.0 | 49.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 56,175.0 | 1,040.0 | 54.01× faster |
| unique: axis=0, return counts | 8 × 2 | 43,170.0 | 725.0 | 59.54× faster |
| allclose | 3 elements | 17,240.0 | 263.0 | 65.55× faster |
| cross | 3 elements | 18,346.0 | 146.7 | 125.06× faster |
| 3D vector cross product | pre-existing rows | 18,676.5 | 140.2 | 133.21× faster |
| Array protocol: repr | 3 int64 elements | 22,741.0 | 108.3 | 209.98× faster |
| coplanar | 4 points | 23,986.0 | 76.0 | 315.61× faster |
| coplanar | 1,024 points | 1,409,300.5 | 2,078.0 | 678.20× faster |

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
