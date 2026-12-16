# nvarray full benchmark (amd64, windows)

**2026-12-16 02:42 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **5.16× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,350.0 | 10,760.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 94.5 | 97.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 95.5 | 98.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 92.0 | 93.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 93.5 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 242.8 | 244.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.2 | 52.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.2 | 52.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,025.0 | 19,325.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 96.9 | 93.3 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 26,995.0 | 25,990.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,150.0 | 8,790.0 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 7,850.0 | 7,380.0 | 1.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,795.0 | 26,065.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,875.0 | 9,165.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 11,530.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,265.0 | 8,550.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,570.0 | 7,870.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,450.0 | 12,350.0 | 1.09× faster |
| Array method: tolist | 3 elements | 131.0 | 120.1 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 6,320.0 | 5,730.0 | 1.10× faster |
| log1p | 1,024 elements | 7,733.5 | 6,980.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,495.0 | 79,783.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 16,863.5 | 15,158.0 | 1.11× faster |
| log10 | 1,024 elements | 5,955.0 | 5,343.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,791.5 | 6,074.0 | 1.12× faster |
| log2 | 1,024 elements | 9,206.0 | 8,216.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,375.5 | 68,054.0 | 1.12× faster |
| arcsinh | 1,024 elements | 19,054.0 | 16,911.5 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,070.0 | 7,150.0 | 1.13× faster |
| log | 1,024 elements | 5,755.5 | 5,097.5 | 1.13× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 720.0 | 1.14× faster |
| sinh | 1,024 elements | 8,832.0 | 7,743.5 | 1.14× faster |
| expm1 | 1,024 elements | 6,524.0 | 5,692.0 | 1.15× faster |
| Output reuse: floor | 512 × 3, float64 | 840.0 | 730.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,684.0 | 2,327.8 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| sin out | 512 elements | 2,950.0 | 2,520.0 | 1.17× faster |
| Output reuse: ceil | 512 × 3, float64 | 835.0 | 710.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 335.0 | 284.3 | 1.18× faster |
| Array method: transpose | 1,024 elements | 245.0 | 207.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.5 | 178.0 | 1.19× faster |
| Array method: transpose | 3 elements | 242.5 | 204.0 | 1.19× faster |
| bitwise not | 1,024 elements | 995.8 | 835.8 | 1.19× faster |
| bitwise invert | 1,024 elements | 997.1 | 835.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,345.0 | 58,720.0 | 1.20× faster |
| exp | 1,024 elements | 5,754.0 | 4,802.0 | 1.20× faster |
| invert | 1,024 elements | 1,006.3 | 834.3 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,600.0 | 3,780.0 | 1.22× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,205.5 | 46,145.0 | 1.22× faster |
| logical and | 1,024 elements | 1,502.9 | 1,230.9 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arctan | 1,024 elements | 6,017.5 | 4,880.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,350.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,610.0 | 1,290.0 | 1.25× faster |
| integer operator.invert | 1,024 elements, int64 | 1,051.5 | 841.6 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| floor divide | 1,024 elements | 17,899.0 | 14,315.0 | 1.25× faster |
| Output reuse: exp | 512 × 3, float64 | 8,835.0 | 7,065.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 620.0 | 1.26× faster |
| copysign | 1,024 elements | 2,869.0 | 2,277.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,250.0 | 11,250.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,500.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,400.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,365.0 | 11,200.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 520.0 | 1.29× faster |
| bitwise xor | 1,024 elements | 1,175.0 | 908.5 | 1.29× faster |
| fmax | 1,024 elements | 867.5 | 670.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 7,100.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| fmin | 1,024 elements | 907.5 | 690.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.5 | 131.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 4,300.0 | 1.33× faster |
| vecdot | 1,024 elements | 1,014.5 | 761.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| sign | 1,024 elements | 1,576.3 | 1,179.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 7,400.0 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 3,400.0 | 1.34× faster |
| fmin.different | 1,024 elements | 824.5 | 613.5 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 4,200.0 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 640.0 | 1.36× faster |
| logical not | 1,024 elements | 1,110.5 | 812.3 | 1.37× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,890.0 | 2,110.0 | 1.37× faster |
| Output reuse: sin | 512 × 3, float64 | 5,035.0 | 3,675.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,300.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,350.0 | 6,800.0 | 1.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,590.0 | 1,155.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,400.0 | 1,740.0 | 1.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,389.8 | 2,443.3 | 1.39× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,225.0 | 3,040.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,750.0 | 7,000.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,800.0 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| maximum | 1,024 elements | 802.9 | 572.9 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| float64 | scalar 3 | 131.0 | 93.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,550.0 | 1,800.0 | 1.42× faster |
| divide | 1,024 elements | 1,162.3 | 816.4 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,700.0 | 4,700.0 | 1.43× faster |
| float64 | scalar 1,024 | 131.5 | 92.0 | 1.43× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,620.0 | 1,130.0 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,665.0 | 1,160.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 220.4 | 153.4 | 1.44× faster |
| minimum | 1,024 elements | 822.2 | 571.3 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 380.0 | 1.45× faster |
| true divide | 1,024 elements | 993.5 | 682.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: round | 512 × 3, float64 | 1,675.0 | 1,130.0 | 1.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,330.0 | 18,390.0 | 1.49× faster |
| isnan | 1,024 elements | 680.0 | 457.5 | 1.49× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 390.0 | 1.49× faster |
| power | 3 elements | 461.9 | 309.9 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,500.0 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 7,500.0 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 301.5 | 200.5 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 960.0 | 1.51× faster |
| pow | 3 elements | 466.9 | 308.7 | 1.51× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 780.0 | 1.51× faster |
| round.decimals | 1,024 elements | 4,132.5 | 2,730.5 | 1.51× faster |
| Array method: ravel | 3 elements | 151.6 | 99.8 | 1.52× faster |
| iterable | 3 elements | 133.0 | 87.5 | 1.52× faster |
| iterable | 1,024 elements | 133.0 | 87.5 | 1.52× faster |
| remainder | 3 elements | 442.3 | 290.2 | 1.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,200.0 | 6,000.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,870.0 | 1,860.0 | 1.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,820.0 | 2,470.0 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,100.0 | 1.55× faster |
| rint | 1,024 elements | 778.5 | 502.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,900.0 | 5,700.0 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Array method: ravel | 1,024 elements | 151.6 | 96.8 | 1.57× faster |
| trunc | 1,024 elements | 780.0 | 498.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 810.0 | 1.57× faster |
| around.decimals | 1,024 elements | 4,197.5 | 2,675.5 | 1.57× faster |
| sqrt | 1,024 elements | 1,188.3 | 756.3 | 1.57× faster |
| subtract | 3 elements | 403.1 | 256.0 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Output reuse: log | 8 × 3, float64 | 505.0 | 320.0 | 1.58× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 1,900.0 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,680.0 | 19,425.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| ceil | 1,024 elements | 716.4 | 451.6 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,400.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| sqrt out | 512 elements | 820.0 | 510.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,847.5 | 1,148.0 | 1.61× faster |
| multiply | 3 elements | 408.0 | 253.1 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 812.8 | 503.3 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| add | 3 elements | 427.6 | 264.6 | 1.62× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,600.0 | 990.0 | 1.62× faster |
| Array method: reshape | 3 elements | 221.1 | 136.1 | 1.62× faster |
| mod | 3 elements | 443.4 | 272.6 | 1.63× faster |
| atleast 1d | 3 elements | 301.0 | 185.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,515.0 | 930.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,550.0 | 3,400.0 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,185.0 | 3,780.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| integer minimum | 1,024 elements, int64 | 827.9 | 505.4 | 1.64× faster |
| floor | 1,024 elements | 701.5 | 428.1 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 252.5 | 154.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.0 | 13,500.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 750.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 2,500.0 | 1.68× faster |
| isfinite | 1,024 elements | 709.5 | 421.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| bitwise and | 1,024 elements | 1,218.9 | 720.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,400.0 | 13,800.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 13,400.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 249.5 | 146.5 | 1.70× faster |
| divide | 3 elements | 423.4 | 248.4 | 1.70× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 645.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,350.0 | 13,600.0 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| zeros | 3 elements | 182.8 | 106.2 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| nvarray | 3 elements | 192.9 | 111.6 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,350.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,700.0 | 1.74× faster |
| floor divide | 3 elements | 491.6 | 281.7 | 1.75× faster |
| signbit | 1,024 elements | 704.5 | 403.5 | 1.75× faster |
| empty | 3 elements | 188.5 | 107.9 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 455.0 | 260.0 | 1.75× faster |
| logical or | 1,024 elements | 1,503.3 | 855.3 | 1.76× faster |
| logical xor | 1,024 elements | 2,043.4 | 1,162.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,500.0 | 1.76× faster |
| frombuffer | 1,024 elements | 260.5 | 148.0 | 1.76× faster |
| arange | 1,024 elements | 865.7 | 491.7 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 13,000.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,309.0 | 2,445.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.0 | 13,100.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| negative | 1,024 elements | 714.0 | 401.5 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| zeros | 1,024 elements | 317.4 | 177.9 | 1.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,535.0 | 15,430.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,855.0 | 7,200.0 | 1.79× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,715.0 | 960.0 | 1.79× faster |
| copysign | 3 elements | 436.0 | 244.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| add | 1,024 elements | 802.1 | 447.7 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,400.0 | 1.80× faster |
| trunc | 3 elements | 412.5 | 229.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| diagonal | 1 × 3 | 693.0 | 384.5 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,551.0 | 1,414.4 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,150.0 | 2,300.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,920.0 | 15,400.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 430.0 | 1.81× faster |
| flip | 1,024 elements | 513.5 | 283.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,579.1 | 1,418.4 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 560.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 420.0 | 230.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,021.1 | 559.1 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 1,023.2 | 560.2 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,380.0 | 1,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| interp.periodic | 1,024 elements | 50,323.5 | 27,430.0 | 1.83× faster |
| fabs | 3 elements | 394.5 | 215.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,850.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,150.0 | 11,500.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,200.0 | 1.84× faster |
| frombuffer | 3 elements | 268.0 | 145.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| squeeze | 1 × 3 | 376.0 | 204.0 | 1.84× faster |
| operator.xor | 1,024 elements | 1,210.4 | 656.2 | 1.84× faster |
| abs | 1,024 elements | 718.0 | 388.8 | 1.85× faster |
| fmin | 3 elements | 471.5 | 255.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,300.0 | 12,600.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| square | 3 elements | 409.0 | 221.0 | 1.85× faster |
| var | 1,024 elements | 12,095.5 | 6,535.5 | 1.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,843.7 | 4,228.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,950.0 | 3,200.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,150.0 | 3,300.0 | 1.86× faster |
| diagonal | 32 × 32 | 738.0 | 395.0 | 1.87× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 380.0 | 1.87× faster |
| fmax | 3 elements | 466.5 | 249.5 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| ndim | 3 elements | 205.0 | 109.5 | 1.87× faster |
| ndim | 1,024 elements | 205.0 | 109.5 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,545.0 | 15,235.0 | 1.87× faster |
| absolute | 1,024 elements | 725.3 | 387.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| true divide | 3 elements | 400.7 | 213.6 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 2,985.0 | 1,590.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,300.0 | 12,400.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,045.1 | 556.1 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,100.0 | 11,200.0 | 1.88× faster |
| Output reuse: isfinite | 512 × 3, float64 | 735.0 | 390.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,637.0 | 1,397.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,612.0 | 4,031.2 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,185.0 | 12,270.0 | 1.89× faster |
| size | 3 elements | 246.0 | 130.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,900.0 | 1.89× faster |
| remainder | 1,024 elements | 14,959.5 | 7,892.9 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,657.8 | 873.4 | 1.90× faster |
| mod | 1,024 elements | 14,238.0 | 7,485.1 | 1.90× faster |
| unique | 1,024 elements | 15,328.0 | 8,056.5 | 1.90× faster |
| empty like | 3 elements | 332.0 | 174.5 | 1.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,100.0 | 1.90× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| flip | 3 elements | 544.5 | 284.5 | 1.91× faster |
| concatenate | 3 elements | 768.5 | 401.5 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 454.0 | 237.1 | 1.91× faster |
| size | 1,024 elements | 248.0 | 129.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,600.0 | 1.92× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,229.4 | 640.9 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,600.0 | 12,300.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,825.5 | 1,992.5 | 1.92× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 630.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,500.0 | 5,450.0 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 460.4 | 238.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,600.0 | 11,700.0 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,250.0 | 5,300.0 | 1.93× faster |
| integer multiply | 1,024 elements, int64 | 1,016.6 | 525.3 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 3,100.0 | 1.94× faster |
| 3D vector addition | pre-existing rows | 451.4 | 233.0 | 1.94× faster |
| Array method: min | 1,024 elements | 940.6 | 485.3 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 11,800.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| arctan2 | 3 elements | 571.4 | 294.2 | 1.94× faster |
| bitwise or | 1,024 elements | 1,060.7 | 546.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,850.0 | 10,700.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,050.0 | 10,800.0 | 1.95× faster |
| isscalar | 1,024 elements | 651.5 | 333.5 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,425.0 | 6,870.0 | 1.95× faster |
| arcsinh | 3 elements | 461.5 | 236.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 490.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 450.1 | 229.4 | 1.96× faster |
| not equal | 1,024 elements | 699.3 | 356.3 | 1.96× faster |
| fromiter | 3 elements | 668.5 | 340.5 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,000.0 | 1.97× faster |
| arcsin | 3 elements | 428.0 | 217.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D vector subtraction | pre-existing rows | 459.1 | 233.1 | 1.97× faster |
| rint | 3 elements | 411.0 | 208.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,500.0 | 5,300.0 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 460.8 | 232.4 | 1.98× faster |
| empty | 1,024 elements | 236.7 | 119.2 | 1.99× faster |
| Arguments: fromiter count | 8 Python integers | 785.0 | 395.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,850.0 | 12,000.0 | 1.99× faster |
| integer remainder | 1,024 elements, int64 | 7,757.4 | 3,881.5 | 2.00× faster |
| multiply | 1,024 elements | 779.9 | 390.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,230.0 | 615.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,050.0 | 11,500.0 | 2.00× faster |
| greater equal | 1,024 elements | 736.3 | 366.5 | 2.01× faster |
| nvarray | 1,024 elements | 334.5 | 166.5 | 2.01× faster |
| isscalar | 3 elements | 669.5 | 332.0 | 2.02× faster |
| greater | 1,024 elements | 771.6 | 381.8 | 2.02× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,295.0 | 640.0 | 2.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,495.0 | 14,080.0 | 2.02× faster |
| Array method: max | 1,024 elements | 955.1 | 471.7 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| integer mod | 1,024 elements, int64 | 7,744.2 | 3,814.0 | 2.03× faster |
| var | 3 elements | 10,077.0 | 4,952.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 11,300.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,650.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| equal | 1,024 elements | 764.0 | 374.7 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,630.0 | 2,760.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,350.0 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 700.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| rad2deg | 3 elements | 385.9 | 188.6 | 2.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,510.0 | 2.05× faster |
| subtract | 1,024 elements | 780.5 | 381.1 | 2.05× faster |
| log1p | 3 elements | 404.5 | 197.5 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| logical xor | 3 elements | 407.3 | 198.4 | 2.05× faster |
| degrees | 3 elements | 368.6 | 179.4 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,490.0 | 2,670.0 | 2.06× faster |
| less | 1,024 elements | 722.6 | 351.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| normalize | 1,024 elements | 3,389.0 | 1,641.0 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 475.0 | 230.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| radians | 3 elements | 386.9 | 187.0 | 2.07× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| deg2rad | 3 elements | 365.9 | 176.6 | 2.07× faster |
| power | 1,024 elements | 17,238.0 | 8,316.1 | 2.07× faster |
| pow | 1,024 elements | 17,154.0 | 8,261.9 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| sinh | 3 elements | 442.0 | 212.5 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 442.3 | 212.6 | 2.08× faster |
| arctan | 3 elements | 412.0 | 198.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,700.0 | 5,600.0 | 2.09× faster |
| fmin.different | 3 elements | 426.5 | 204.0 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 15,600.0 | 7,450.0 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,100.0 | 2.10× faster |
| exp | 3 elements | 430.0 | 205.0 | 2.10× faster |
| less equal | 1,024 elements | 738.1 | 351.5 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| logical or | 3 elements | 413.3 | 196.8 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,600.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,750.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,100.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 9,100.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| arctan2 | 1,024 elements | 14,973.5 | 7,063.4 | 2.12× faster |
| square | 1,024 elements | 769.5 | 362.5 | 2.12× faster |
| Array method: flatten | 3 elements | 272.6 | 128.4 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 4,800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,100.0 | 2.13× faster |
| concatenate | 1,024 elements | 1,303.0 | 612.0 | 2.13× faster |
| expm1 | 3 elements | 436.5 | 205.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| integer add | 3 elements, int64 | 405.0 | 189.8 | 2.13× faster |
| Array method: copy | 3 elements | 280.3 | 131.3 | 2.13× faster |
| log2 | 3 elements | 438.0 | 205.0 | 2.14× faster |
| log10 | 3 elements | 425.5 | 199.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 9,150.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| array | 3 elements | 404.9 | 188.5 | 2.15× faster |
| integer subtract | 3 elements, int64 | 407.2 | 189.2 | 2.15× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 750.0 | 2.16× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,100.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 3,700.0 | 2.16× faster |
| atleast 2d | 1,024 elements | 608.5 | 281.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,950.0 | 900.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 3,600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,950.0 | 9,200.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,085.0 | 500.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 3,500.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 520.0 | 2.17× faster |
| log | 3 elements | 430.0 | 197.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 429.0 | 195.6 | 2.19× faster |
| prod | 1,024 elements | 2,599.0 | 1,181.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 3,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,970.0 | 2,255.0 | 2.20× faster |
| left shift | 3 elements | 421.3 | 190.9 | 2.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 430.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| signbit | 3 elements | 407.0 | 184.0 | 2.21× faster |
| round.decimals | 3 elements | 2,716.0 | 1,227.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 8,400.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,100.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 8,400.0 | 2.23× faster |
| integer multiply | 3 elements, int64 | 421.9 | 189.2 | 2.23× faster |
| integer pow | 3 elements, int64 | 403.2 | 180.7 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 4,650.0 | 2.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,850.0 | 14,220.0 | 2.24× faster |
| around.decimals | 3 elements | 2,704.5 | 1,207.0 | 2.24× faster |
| atleast 2d | 3 elements | 609.0 | 271.5 | 2.24× faster |
| isinf | 1,024 elements | 735.0 | 327.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| integer less | 1,024 elements, int64 | 780.9 | 346.9 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,850.0 | 2,150.0 | 2.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| isfinite | 3 elements | 407.5 | 180.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,550.0 | 8,650.0 | 2.26× faster |
| empty like | 1,024 elements | 381.0 | 168.5 | 2.26× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,177.9 | 520.6 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,800.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 784.9 | 345.6 | 2.27× faster |
| cumprod | 1,024 elements | 4,946.6 | 2,172.4 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,100.0 | 11,900.0 | 2.28× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: amax | 512 × 3, float64 | 16,030.0 | 7,035.0 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.0 | 500.0 | 2.28× faster |
| integer power | 3 elements, int64 | 407.4 | 178.4 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 792.2 | 346.9 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 11,900.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,750.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| in-place mod | 1,024 elements | 8,700.0 | 3,800.0 | 2.29× faster |
| copy | 3 elements | 522.0 | 228.0 | 2.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,260.0 | 550.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,750.0 | 8,600.0 | 2.30× faster |
| Output reuse: greater | 512 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,400.0 | 11,900.0 | 2.30× faster |
| bincount | 3 elements | 500.0 | 217.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 426.1 | 184.9 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,550.0 | 11,500.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 802.9 | 346.9 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer pow | 1,024 elements, int64 | 2,101.5 | 907.0 | 2.32× faster |
| integer remainder | 3 elements, int64 | 429.8 | 185.5 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 2,500.0 | 2.32× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 280.0 | 2.32× faster |
| isnan | 3 elements | 382.0 | 164.5 | 2.32× faster |
| bitwise and | 3 elements | 448.5 | 192.8 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 850.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,350.0 | 11,300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer equal | 3 elements, int64 | 409.7 | 175.1 | 2.34× faster |
| matmul | 1,024 elements | 1,107.5 | 472.3 | 2.34× faster |
| Output reuse: amin | 512 × 3, float64 | 15,950.0 | 6,790.0 | 2.35× faster |
| nanmin | 1,024 elements, finite/NaN | 3,378.0 | 1,438.0 | 2.35× faster |
| Array method: astype | 1,024 elements | 1,072.5 | 456.0 | 2.35× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 625.0 | 2.35× faster |
| argmax | 1,024 elements | 1,318.5 | 560.5 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| bitwise xor | 3 elements | 431.4 | 183.2 | 2.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,790.0 | 760.0 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,119.7 | 898.9 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,650.0 | 11,300.0 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 410.2 | 173.9 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 11,400.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 3,050.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 425.0 | 180.0 | 2.36× faster |
| greater | 3 elements | 470.1 | 199.1 | 2.36× faster |
| Array protocol: pickle | 3 int64 elements | 6,653.3 | 2,817.2 | 2.36× faster |
| nanmax | 1,024 elements, finite/NaN | 3,396.0 | 1,437.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| isinf | 3 elements | 422.0 | 178.5 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 455.2 | 192.3 | 2.37× faster |
| shape | 1,024 elements | 228.5 | 96.5 | 2.37× faster |
| integer less equal | 3 elements, int64 | 408.5 | 172.5 | 2.37× faster |
| integer less | 3 elements, int64 | 418.3 | 176.4 | 2.37× faster |
| hypot | 3 elements | 453.3 | 191.1 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| minimum | 3 elements | 422.6 | 177.4 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 650.0 | 2.38× faster |
| floor | 3 elements | 377.1 | 158.1 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| sqrt out | 8 elements | 430.0 | 180.0 | 2.39× faster |
| maximum | 3 elements | 421.0 | 176.2 | 2.39× faster |
| ceil | 3 elements | 377.9 | 158.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| Array method: astype | 3 elements | 381.2 | 158.7 | 2.40× faster |
| integer greater | 3 elements, int64 | 420.8 | 174.4 | 2.41× faster |
| right shift | 3 elements | 425.7 | 176.1 | 2.42× faster |
| less equal | 3 elements | 441.0 | 182.4 | 2.42× faster |
| integer not equal | 3 elements, int64 | 414.7 | 171.5 | 2.42× faster |
| greater equal | 3 elements | 442.2 | 182.8 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,600.0 | 2.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,192.0 | 491.1 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 454.3 | 186.9 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 664.3 | 272.5 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| equal | 3 elements | 469.9 | 192.4 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 5,100.0 | 2.45× faster |
| not equal | 3 elements | 426.3 | 173.7 | 2.45× faster |
| less | 3 elements | 442.6 | 180.2 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 381.5 | 155.0 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 690.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 2,700.0 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,025.0 | 2,025.0 | 2.48× faster |
| logical and | 3 elements | 414.0 | 166.6 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,750.0 | 2.49× faster |
| dot | 1,024 elements | 897.4 | 360.9 | 2.49× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| integer equal | 1,024 elements, int64 | 738.5 | 296.9 | 2.49× faster |
| column stack | 1,024 elements | 3,538.5 | 1,418.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 4,300.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,800.0 | 2,700.0 | 2.52× faster |
| arccos | 3 elements | 391.0 | 155.1 | 2.52× faster |
| bitwise or | 3 elements | 461.6 | 183.1 | 2.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,150.0 | 2.52× faster |
| operator.matmul | 1,024 elements | 1,062.0 | 421.0 | 2.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,760.0 | 1,490.0 | 2.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 610.0 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 766.2 | 302.5 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,990.0 | 1,570.0 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 6,545.0 | 2,570.0 | 2.55× faster |
| nonzero | 3 elements | 587.0 | 230.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,300.0 | 7,550.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,058.2 | 413.5 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 2,500.0 | 2.56× faster |
| integer operator.less | 1,024 elements, int64 | 839.8 | 328.0 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 7,500.0 | 2.57× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| operator.floordiv | 3 elements | 485.8 | 188.6 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,500.0 | 4,850.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 456.5 | 176.8 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.add | 3 elements, int64 | 450.3 | 173.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,100.0 | 10,450.0 | 2.59× faster |
| operator.divmod | 3 elements | 1,184.3 | 456.6 | 2.59× faster |
| tan | 3 elements | 394.7 | 152.1 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 380.0 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,800.0 | 2.61× faster |
| Array method: copy | 1,024 elements | 526.0 | 201.7 | 2.61× faster |
| result type | 3 elements | 218.0 | 83.4 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 476.5 | 182.2 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,200.0 | 10,400.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,950.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 10,300.0 | 2.62× faster |
| transpose | 1 × 3 | 403.0 | 154.0 | 2.62× faster |
| result type | 1,024 elements | 219.1 | 83.6 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,350.0 | 7,000.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 876.0 | 333.6 | 2.63× faster |
| sin | 3 elements | 394.5 | 150.2 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 4,900.0 | 2.63× faster |
| Output reuse: signbit | 8 × 3, float64 | 475.0 | 180.0 | 2.64× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,435.0 | 1,300.0 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 155.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| bitwise invert | 3 elements | 357.0 | 134.8 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.0 | 10,300.0 | 2.65× faster |
| inner | 1,024 elements | 1,102.5 | 415.5 | 2.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 872.1 | 328.1 | 2.66× faster |
| count nonzero | 3 elements | 316.5 | 119.0 | 2.66× faster |
| Array method: flatten | 1,024 elements | 519.5 | 195.2 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,100.0 | 9,800.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 450.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| bitwise not | 3 elements | 368.0 | 137.7 | 2.67× faster |
| integer operator.negative | 1,024 elements, int64 | 695.0 | 259.7 | 2.68× faster |
| cos | 3 elements | 373.9 | 139.7 | 2.68× faster |
| operator.left shift | 3 elements | 468.8 | 175.1 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 10,000.0 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 877.8 | 327.2 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| operator.right shift | 3 elements | 467.3 | 173.8 | 2.69× faster |
| invert | 3 elements | 369.3 | 137.3 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| integer negative | 3 elements, int64 | 378.3 | 140.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,700.0 | 2.70× faster |
| indices | 32 × 32 | 4,282.0 | 1,583.5 | 2.70× faster |
| shape | 3 elements | 228.5 | 84.5 | 2.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 355.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| sign | 3 elements | 399.8 | 147.4 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,750.0 | 6,900.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| Arguments: searchsorted right | 512 elements | 1,170.0 | 430.0 | 2.72× faster |
| logical not | 3 elements | 376.4 | 138.3 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| arange | 3 elements | 503.3 | 184.8 | 2.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 220.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: invert | 512 × 3, int64 | 1,205.0 | 440.0 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 436.0 | 159.0 | 2.74× faster |
| unravel index | 3 elements | 891.5 | 324.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,900.0 | 9,400.0 | 2.76× faster |
| positive | 3 elements | 394.6 | 143.1 | 2.76× faster |
| Arguments: interp period | 512 elements | 21,015.0 | 7,610.0 | 2.76× faster |
| integer abs | 3 elements, int64 | 375.1 | 135.8 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 9,600.0 | 2.77× faster |
| integer operator.power | 1,024 elements, int64 | 2,385.5 | 860.3 | 2.77× faster |
| integer positive | 3 elements, int64 | 384.1 | 138.5 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| squared length | 1,024 elements | 975.9 | 349.7 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,000.0 | 2,500.0 | 2.80× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 464.1 | 165.6 | 2.80× faster |
| operator.xor | 3 elements | 479.6 | 171.1 | 2.80× faster |
| interp.unordered | 1,024 elements | 42,880.5 | 15,272.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,850.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| integer absolute | 3 elements, int64 | 375.8 | 133.5 | 2.81× faster |
| integer operator.power | 3 elements, int64 | 483.2 | 171.5 | 2.82× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,375.4 | 487.4 | 2.82× faster |
| integer maximum | 3 elements, int64 | 419.7 | 148.7 | 2.82× faster |
| integer minimum | 3 elements, int64 | 419.9 | 148.5 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 465.1 | 163.6 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 4,600.0 | 2.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,620.0 | 920.0 | 2.85× faster |
| Output reuse: argmin | 8 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 466.5 | 163.4 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 455.0 | 158.2 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| reshape | 1,024 elements | 726.0 | 251.0 | 2.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,360.0 | 470.0 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 459.4 | 158.6 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 461.0 | 157.9 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| absolute | 3 elements | 390.1 | 133.4 | 2.92× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,400.0 | 2.93× faster |
| transpose | 16 × 64 | 451.0 | 154.0 | 2.93× faster |
| sqrt | 3 elements | 387.9 | 132.3 | 2.93× faster |
| Output reuse: divide | 8 × 3, float64 | 675.0 | 230.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| integer operator.less equal | 3 elements, int64 | 464.3 | 157.7 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,000.0 | 4,400.0 | 2.95× faster |
| abs | 3 elements | 380.8 | 128.2 | 2.97× faster |
| integer subtract | 1,024 elements, int64 | 1,117.2 | 375.7 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 473.9 | 159.1 | 2.98× faster |
| random.rand | 1,024 elements | 7,212.5 | 2,416.5 | 2.98× faster |
| integer operator.remainder | 3 elements, int64 | 513.6 | 171.4 | 3.00× faster |
| integer add | 1,024 elements, int64 | 1,114.3 | 371.7 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| integer operator.equal | 1,024 elements, int64 | 836.8 | 277.8 | 3.01× faster |
| argmin | 1,024 elements | 1,339.0 | 443.0 | 3.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 853.0 | 282.0 | 3.02× faster |
| 3D vector absolute value | pre-existing rows | 391.4 | 129.1 | 3.03× faster |
| where | 1,024 elements | 2,111.6 | 696.4 | 3.03× faster |
| 2D vector absolute value | pre-existing rows | 390.6 | 128.5 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| negative | 3 elements | 398.3 | 130.0 | 3.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,075.0 | 350.0 | 3.07× faster |
| reshape | 3 elements | 734.5 | 238.5 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,600.0 | 2,140.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 6,980.0 | 2,255.0 | 3.10× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: copysign | 8 × 3, float64 | 715.0 | 230.0 | 3.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| integer operator.invert | 3 elements, int64 | 400.6 | 128.7 | 3.11× faster |
| squared distance | 1,024 elements | 2,112.9 | 678.8 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,700.0 | 3.15× faster |
| integer operator.negative | 3 elements, int64 | 407.5 | 129.2 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 402.4 | 127.4 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 480.0 | 3.17× faster |
| unique: return counts | 512 elements | 14,235.0 | 4,490.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 574.5 | 181.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 670.0 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 576.0 | 181.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,945.0 | 4,655.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,650.0 | 3.21× faster |
| vstack | 1,024 elements | 3,195.5 | 993.0 | 3.22× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,750.0 | 5,200.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| eye | 32 × 32 | 1,656.5 | 514.0 | 3.22× faster |
| Array method: prod | 3 elements | 740.5 | 229.5 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,360.0 | 730.0 | 3.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,620.0 | 810.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,365.3 | 2,892.7 | 3.24× faster |
| bincount | 1,024 elements | 1,596.0 | 492.0 | 3.24× faster |
| bool | scalar 3 | 289.0 | 89.0 | 3.25× faster |
| bool | scalar 1,024 | 289.0 | 89.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,600.0 | 800.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 2,000.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 991.5 | 305.0 | 3.25× faster |
| Arguments: index range | 512 × 3, float64 | 29,180.0 | 8,950.0 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 8,911.9 | 2,733.4 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| divmod | 1,024 elements | 15,309.0 | 4,690.7 | 3.26× faster |
| copy | 1,024 elements | 896.0 | 274.5 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,535.0 | 470.0 | 3.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,225.3 | 374.7 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,605.0 | 490.0 | 3.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 907.1 | 276.4 | 3.28× faster |
| integer operator.add | 1,024 elements, int64 | 1,163.9 | 354.5 | 3.28× faster |
| 3D vector unary plus | pre-existing rows | 409.5 | 124.5 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: fromiter count | 512 Python integers | 8,765.0 | 2,650.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| integer operator.absolute | 3 elements, int64 | 402.8 | 121.3 | 3.32× faster |
| 2D vector unary plus | pre-existing rows | 414.4 | 124.5 | 3.33× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,080.0 | 925.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Array method: all | 1,024 elements | 2,588.4 | 776.2 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,535.0 | 1,060.0 | 3.33× faster |
| take | 1,024 elements | 4,618.5 | 1,384.5 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,900.0 | 5,050.0 | 3.35× faster |
| Output reuse: clip | 8 × 3, float64 | 2,030.0 | 605.0 | 3.36× faster |
| linspace: dtype=bool | 512 samples | 8,025.0 | 2,385.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,520.0 | 450.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,430.0 | 710.0 | 3.42× faster |
| isclose | 1,024 elements | 20,223.0 | 5,902.5 | 3.43× faster |
| count nonzero | 1,024 elements | 1,057.5 | 308.5 | 3.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,505.0 | 730.0 | 3.43× faster |
| around | 1,024 elements | 1,654.5 | 481.5 | 3.44× faster |
| linspace: retstep=True | 512 samples | 6,460.0 | 1,880.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,469.0 | 717.5 | 3.44× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,500.0 | 4,500.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 4,100.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,750.0 | 3.47× faster |
| Output reuse: sum | 512 × 3, float64 | 7,385.0 | 2,130.0 | 3.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,125.0 | 900.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| array equal | 3 elements | 1,478.5 | 424.0 | 3.49× faster |
| linspace: dtype=int64 | 512 samples | 8,840.0 | 2,535.0 | 3.49× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,680.0 | 2,770.0 | 3.49× faster |
| round | 1,024 elements | 1,599.6 | 457.2 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 340.0 | 3.50× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,540.0 | 440.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 7,811.7 | 2,228.3 | 3.51× faster |
| random.uniform | 1,024 elements | 9,330.0 | 2,659.5 | 3.51× faster |
| fromiter | 1,024 elements | 17,941.0 | 5,098.5 | 3.52× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,200.0 | 4,600.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 986.5 | 279.8 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| operator.floordiv | 1,024 elements | 8,162.4 | 2,314.6 | 3.53× faster |
| array equiv | 3 elements | 1,866.0 | 528.5 | 3.53× faster |
| Array method: min | 3 elements | 711.7 | 201.5 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,003.4 | 283.3 | 3.54× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,713.0 | 8,661.0 | 3.55× faster |
| linspace: endpoint=False | 512 samples | 5,480.0 | 1,540.0 | 3.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,380.0 | 1,230.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 973.1 | 272.1 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 986.4 | 275.8 | 3.58× faster |
| Array method: sum | 1,024 elements | 937.6 | 262.1 | 3.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,970.0 | 830.0 | 3.58× faster |
| random.rand | 3 elements | 683.5 | 191.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| eye | 2 × 2 | 1,424.5 | 397.0 | 3.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,730.0 | 760.0 | 3.59× faster |
| Array method: max | 3 elements | 727.7 | 202.3 | 3.60× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,000.4 | 278.1 | 3.60× faster |
| moveaxis | 16 × 64 | 2,536.0 | 704.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 4,000.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| cumsum | 1,024 elements | 3,718.0 | 1,030.0 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,600.0 | 3.61× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,240.0 | 620.0 | 3.61× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 210.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,025.3 | 283.1 | 3.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.5 | 105.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 570.0 | 3.63× faster |
| Arguments: take clip | 512 × 3, float64 | 6,215.0 | 1,710.0 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,021.3 | 281.0 | 3.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,280.0 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| diag | 3 elements | 1,355.0 | 371.5 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 30,188.0 | 8,272.0 | 3.65× faster |
| ptp | 1,024 elements | 3,024.0 | 827.0 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,500.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,011.0 | 276.1 | 3.66× faster |
| fliplr | 1,024 elements | 452.5 | 123.5 | 3.66× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,660.0 | 2,090.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| allclose | 1,024 elements | 22,061.0 | 6,011.5 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| fliplr | 3 elements | 450.0 | 122.0 | 3.69× faster |
| diag | 32 elements | 1,741.0 | 471.5 | 3.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,810.0 | 490.0 | 3.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| vstack | 3 elements | 2,524.5 | 681.5 | 3.70× faster |
| flatnonzero | 3 elements | 1,152.5 | 310.5 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,490.0 | 940.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| column stack | 3 elements | 2,296.5 | 617.5 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,850.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,029.2 | 273.2 | 3.77× faster |
| Arguments: index range | 8 × 3, float64 | 2,450.0 | 650.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,660.0 | 705.0 | 3.77× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| 2D vector negation | pre-existing rows | 422.1 | 111.7 | 3.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,390.0 | 1,690.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| trace | 32 × 32 | 1,268.5 | 335.0 | 3.79× faster |
| 3D vector negation | pre-existing rows | 427.6 | 112.9 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 6,100.0 | 3.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,495.0 | 1,180.0 | 3.81× faster |
| diff | 3 elements | 2,172.0 | 570.0 | 3.81× faster |
| unique: return index | 512 elements | 16,440.0 | 4,305.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,004.9 | 263.1 | 3.82× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,055.8 | 276.4 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,400.0 | 3.82× faster |
| Array method: any | 3 elements | 1,379.5 | 360.0 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,675.0 | 955.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| identity | 2 × 2 | 1,687.5 | 436.5 | 3.87× faster |
| int64 | scalar 1,024 | 327.0 | 84.5 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,900.0 | 3.87× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,200.0 | 3.88× faster |
| intp | scalar 3 | 329.5 | 85.0 | 3.88× faster |
| intp | scalar 1,024 | 337.5 | 87.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,750.0 | 450.0 | 3.89× faster |
| amin | 1,024 elements | 1,636.3 | 420.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,094.5 | 280.8 | 3.90× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 200.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,049.8 | 268.9 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 3,300.0 | 3.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,850.0 | 1,750.0 | 3.91× faster |
| int64 | scalar 3 | 329.5 | 84.0 | 3.92× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,065.0 | 1,800.0 | 3.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 280.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,300.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,900.0 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 537.3 | 135.9 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.0 | 1,400.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,062.3 | 267.4 | 3.97× faster |
| distance | 1,024 elements | 2,977.5 | 749.2 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,830.0 | 3,225.0 | 3.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,695.0 | 1,180.0 | 3.98× faster |
| clip | 1,024 elements | 2,842.4 | 714.0 | 3.98× faster |
| amax | 1,024 elements | 1,619.5 | 406.7 | 3.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,910.0 | 730.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 3,900.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,560.0 | 2,390.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,094.4 | 273.2 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 885.2 | 220.4 | 4.02× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,410.0 | 600.0 | 4.02× faster |
| identity | 32 × 32 | 2,254.0 | 560.5 | 4.02× faster |
| stack | 1,024 elements | 3,354.2 | 826.4 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,650.0 | 4.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,600.0 | 5,800.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.0 | 3,300.0 | 4.08× faster |
| positive | 1,024 elements | 864.5 | 211.8 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,700.0 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.0 | 3,500.0 | 4.10× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 833.6 | 202.2 | 4.12× faster |
| array equiv | 1,024 elements | 2,958.5 | 717.5 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,650.0 | 400.0 | 4.12× faster |
| Array protocol: contains | 1,024 int64 elements | 2,371.2 | 574.1 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,100.0 | 2,200.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,100.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 320.0 | 4.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,550.0 | 3,500.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| broadcast arrays | 3 elements | 1,400.0 | 336.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Output reuse: stack | 8 × 3, float64 | 2,840.0 | 680.0 | 4.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 550.0 | 4.18× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,310.0 | 310.0 | 4.23× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,395.0 | 330.0 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,355.0 | 320.0 | 4.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,245.0 | 1,710.0 | 4.24× faster |
| ravel multi index | 3 elements | 1,133.0 | 267.0 | 4.24× faster |
| trace | 1 × 3 | 1,298.5 | 306.0 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| rollaxis | 1 × 3 | 774.5 | 182.0 | 4.26× faster |
| meshgrid | two 32-element vectors | 14,246.0 | 3,347.0 | 4.26× faster |
| cross | 1,024 × 3 | 27,673.5 | 6,482.9 | 4.27× faster |
| 2D vector addition | existing row, tuple as left operand | 785.0 | 183.4 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 792.8 | 185.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,450.0 | 2,200.0 | 4.30× faster |
| ix  | 1,024 elements | 2,243.9 | 521.5 | 4.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,830.0 | 890.0 | 4.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,650.0 | 3,400.0 | 4.31× faster |
| degrees | 1,024 elements | 1,957.3 | 454.0 | 4.31× faster |
| 2D vector addition | existing row, tuple as right operand | 795.6 | 184.5 | 4.31× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 6,000.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| broadcast arrays | 1,024 elements | 1,462.5 | 337.0 | 4.34× faster |
| rad2deg | 1,024 elements | 2,107.1 | 485.4 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 837.9 | 192.9 | 4.34× faster |
| diff | 1,024 elements | 3,002.5 | 691.0 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as right operand | 820.9 | 188.5 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 797.9 | 182.8 | 4.36× faster |
| isneginf | 1,024 elements | 2,631.0 | 602.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 781.2 | 177.9 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 834.7 | 189.7 | 4.40× faster |
| rollaxis | 16 × 64 | 795.0 | 180.5 | 4.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 800.7 | 181.6 | 4.41× faster |
| take | 3 elements | 1,093.0 | 247.5 | 4.42× faster |
| 3D vector addition | existing row, tuple as right operand | 831.6 | 188.2 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.0 | 3,400.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 3 elements | 2,244.8 | 505.5 | 4.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,275.0 | 2,080.0 | 4.46× faster |
| integer positive | 1,024 elements, int64 | 907.3 | 203.4 | 4.46× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 832.7 | 185.9 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 787.9 | 175.1 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| integer divide | 3 elements, int64 | 960.5 | 212.4 | 4.52× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,470.0 | 325.0 | 4.52× faster |
| integer true divide | 3 elements, int64 | 960.9 | 212.2 | 4.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,400.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,825.0 | 1,720.0 | 4.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 400.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,300.0 | 4,900.0 | 4.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,700.0 | 4.55× faster |
| 3D vector addition | existing row, tuple as left operand | 836.9 | 183.6 | 4.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 830.6 | 182.1 | 4.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,600.0 | 4.57× faster |
| full like | 3 elements | 1,181.0 | 258.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 2,800.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,900.0 | 4.57× faster |
| expand dims | 1,024 elements | 1,541.5 | 337.0 | 4.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,600.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,500.0 | 4.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,480.0 | 1,625.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,650.0 | 5,100.0 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 5,600.0 | 4.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,090.0 | 450.0 | 4.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,100.0 | 5,400.0 | 4.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,790.0 | 600.0 | 4.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,095.0 | 450.0 | 4.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 4,400.0 | 4.66× faster |
| full | 3 elements | 907.0 | 194.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,100.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| all | 1,024 elements | 3,240.0 | 692.9 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,500.0 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 833.2 | 177.0 | 4.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,050.0 | 3,400.0 | 4.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 900.0 | 4.72× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,260.0 | 690.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| determinant | 32 × 32 | 10,472.0 | 2,210.4 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,350.0 | 4,500.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,400.0 | 4.75× faster |
| expand dims | 3 elements | 1,568.0 | 330.0 | 4.75× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,500.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 2,700.0 | 4.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| vecdot | 3 elements | 846.5 | 177.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,450.0 | 4,480.0 | 4.79× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 550.0 | 4.80× faster |
| interp.unordered | 3 elements | 1,113.0 | 230.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| linalg.det | 32 × 32 | 10,910.0 | 2,241.1 | 4.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,170.0 | 650.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| broadcast to | 3 elements | 2,490.0 | 509.0 | 4.89× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,100.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| integer operator.positive | 1,024 elements, int64 | 940.1 | 191.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| right shift | 1,024 elements | 1,881.7 | 382.2 | 4.92× faster |
| broadcast to | 1,024 elements | 2,477.0 | 503.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| stack | 3 elements | 2,596.9 | 526.1 | 4.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,300.0 | 3,300.0 | 4.94× faster |
| matmul | 3 elements | 956.5 | 193.6 | 4.94× faster |
| outer | 1,024 elements | 17,199.0 | 3,480.0 | 4.94× faster |
| flatnonzero | 1,024 elements | 5,026.0 | 1,016.5 | 4.94× faster |
| interp | 3 elements | 1,068.0 | 216.0 | 4.94× faster |
| Output reuse: std | 512 × 3, float64 | 29,780.0 | 6,015.0 | 4.95× faster |
| full like | 1,024 elements | 1,517.5 | 306.5 | 4.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,520.0 | 710.0 | 4.96× faster |
| left shift | 1,024 elements | 1,675.2 | 337.6 | 4.96× faster |
| broadcast shapes | 3 elements | 1,394.5 | 279.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 4,200.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: var correction | 512 × 3, float64 | 27,910.0 | 5,530.0 | 5.05× faster |
| broadcast shapes | 1,024 elements | 1,409.0 | 279.0 | 5.05× faster |
| full | 1,024 elements | 1,215.5 | 240.5 | 5.05× faster |
| operator.right shift | 1,024 elements | 1,959.5 | 387.2 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,010.0 | 395.0 | 5.09× faster |
| searchsorted | 1,024 elements | 15,964.0 | 3,136.5 | 5.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,275.0 | 5,750.0 | 5.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,300.0 | 5.09× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,750.0 | 2,110.0 | 5.09× faster |
| Output reuse: var | 512 × 3, float64 | 28,665.0 | 5,605.0 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,200.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 210.0 | 5.14× faster |
| nonzero | 1,024 elements | 4,791.0 | 931.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| array equal | 1,024 elements | 3,046.5 | 588.5 | 5.18× faster |
| divmod | 3 elements | 1,776.4 | 341.9 | 5.20× faster |
| isposinf | 1,024 elements | 3,199.0 | 615.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,390.0 | 650.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,200.0 | 5.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.0 | 660.0 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| in-place left shift | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,100.0 | 5.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,185.0 | 5,530.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| integer operator.true divide | 3 elements, int64 | 1,011.6 | 190.8 | 5.30× faster |
| Array protocol: repr | 1,024 int64 elements | 33,566.0 | 6,300.9 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,250.0 | 5.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,850.0 | 5.37× faster |
| Arguments: unique equal nan | 512 elements | 14,125.0 | 2,620.0 | 5.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: stack | 512 × 3, float64 | 8,000.0 | 1,480.0 | 5.41× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,300.0 | 5.41× faster |
| searchsorted | 3 elements | 1,098.0 | 202.5 | 5.42× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,205.0 | 5,195.0 | 5.43× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,610.0 | 5,265.0 | 5.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,790.0 | 1,800.0 | 5.44× faster |
| operator.left shift | 1,024 elements | 1,759.4 | 323.0 | 5.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,445.0 | 815.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| argmin | 3 elements | 1,063.0 | 194.0 | 5.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,225.0 | 1,315.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,800.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 901.5 | 163.6 | 5.51× faster |
| repeat | 3 elements | 1,105.5 | 200.5 | 5.51× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,540.0 | 640.0 | 5.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 760.0 | 5.54× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,600.0 | 5.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,300.0 | 5.57× faster |
| interp | 1,024 elements | 7,833.5 | 1,407.0 | 5.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,535.0 | 455.0 | 5.57× faster |
| Output reuse: prod | 512 × 3, float64 | 6,455.0 | 1,155.0 | 5.59× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,700.0 | 5.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 520.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: std correction | 512 × 3, float64 | 29,055.0 | 5,150.0 | 5.64× faster |
| hstack | 1,024 elements | 2,530.2 | 447.4 | 5.66× faster |
| hypot | 1,024 elements | 5,750.0 | 1,015.8 | 5.66× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 2,900.0 | 5.67× faster |
| Array method: mean | 1,024 elements | 2,905.0 | 511.5 | 5.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 770.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: mean | 512 × 3, float64 | 10,575.0 | 1,850.0 | 5.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,300.0 | 1,100.0 | 5.73× faster |
| where | 3 elements | 998.6 | 174.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| repeat | 1,024 elements | 7,028.0 | 1,222.0 | 5.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| argmax | 3 elements | 1,092.0 | 188.5 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,670.0 | 2,180.0 | 5.81× faster |
| random.randint | 1,024 elements | 12,581.5 | 2,155.0 | 5.84× faster |
| 2D vector cross product | pre-existing rows | 466.7 | 79.8 | 5.85× faster |
| fabs | 1,024 elements | 2,702.5 | 458.0 | 5.90× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 210.0 | 5.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 750.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 1,400.0 | 5.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 250.0 | 5.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,080.0 | 1,020.0 | 5.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| Output reuse: amin | 8 × 3, float64 | 2,100.0 | 350.0 | 6.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,550.0 | 2,750.0 | 6.02× faster |
| Output reuse: amax | 8 × 3, float64 | 2,110.0 | 350.0 | 6.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,780.0 | 3,270.0 | 6.05× faster |
| ravel multi index | 1,024 elements | 6,229.5 | 1,028.5 | 6.06× faster |
| sum | 1,024 elements | 1,765.5 | 290.9 | 6.07× faster |
| split | 1,024 elements | 8,050.0 | 1,324.0 | 6.08× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,355.0 | 3,180.0 | 6.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,920.0 | 2,940.0 | 6.10× faster |
| argsort | 3 elements, non-monotonic | 1,392.0 | 228.0 | 6.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,694.5 | 4,177.0 | 6.15× faster |
| deg2rad | 1,024 elements | 1,964.8 | 317.7 | 6.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,185.0 | 11,960.0 | 6.20× faster |
| array split | 1,024 elements | 7,258.5 | 1,168.0 | 6.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,590.0 | 1,220.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| array | 1,024 elements | 36,690.0 | 5,871.6 | 6.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,710.0 | 10,665.0 | 6.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,480.0 | 11,890.0 | 6.26× faster |
| around | 3 elements | 1,150.0 | 183.5 | 6.27× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| split | 3 elements | 7,235.0 | 1,148.0 | 6.30× faster |
| radians | 1,024 elements | 2,146.6 | 340.1 | 6.31× faster |
| meshgrid | two 3-element vectors | 12,762.0 | 2,012.5 | 6.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,600.5 | 3,399.0 | 6.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| array split | 3 elements | 6,430.5 | 1,000.5 | 6.43× faster |
| zeros like: dtype=float | 8 elements | 1,235.0 | 190.0 | 6.50× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,600.0 | 3,000.0 | 6.53× faster |
| Array method: sum | 3 elements | 680.5 | 103.9 | 6.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,150.0 | 1,700.0 | 6.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,400.0 | 2,800.0 | 6.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,090.0 | 470.0 | 6.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,145.0 | 930.0 | 6.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,050.0 | 10,560.0 | 6.63× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,000.0 | 900.0 | 6.67× faster |
| Array method: all | 3 elements | 1,369.5 | 205.2 | 6.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,815.0 | 1,020.0 | 6.68× faster |
| zeros like: dtype=int | 8 elements | 1,340.0 | 200.0 | 6.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,095.0 | 460.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 3,000.0 | 6.77× faster |
| zeros like: dtype=int | 512 elements | 1,505.0 | 220.0 | 6.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,600.0 | 6.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,225.0 | 470.0 | 6.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,600.0 | 3,700.0 | 6.92× faster |
| nansum | 1,024 elements, finite/NaN | 10,298.5 | 1,481.5 | 6.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| std | 1,024 elements | 12,537.0 | 1,786.5 | 7.02× faster |
| argwhere | 1,024 elements | 8,031.9 | 1,140.9 | 7.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,600.0 | 7.08× faster |
| ones | 1,024 elements | 1,309.0 | 184.7 | 7.09× faster |
| Array method: mean | 3 elements | 2,487.5 | 350.0 | 7.11× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,400.0 | 900.0 | 7.11× faster |
| operator.matmul | 3 elements | 1,015.5 | 140.5 | 7.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,470.0 | 480.0 | 7.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,215.0 | 4,730.0 | 7.23× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,925.0 | 540.0 | 7.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,020.0 | 690.0 | 7.28× faster |
| Output reuse: sum | 8 × 3, float64 | 1,970.0 | 270.0 | 7.30× faster |
| Arguments: unique options | 512 elements | 33,475.0 | 4,585.0 | 7.30× faster |
| Array method: any | 1,024 elements | 2,627.0 | 358.5 | 7.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,565.0 | 350.0 | 7.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,840.0 | 250.0 | 7.36× faster |
| ones like | 3 elements | 1,386.5 | 187.5 | 7.39× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 307,455.0 | 41,540.0 | 7.40× faster |
| sin | 1,024 elements | 4,307.2 | 576.7 | 7.47× faster |
| prod | 3 elements | 1,413.0 | 188.5 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,200.0 | 7.50× faster |
| zeros like | 1,024 elements | 1,350.3 | 180.0 | 7.50× faster |
| cos | 1,024 elements | 4,094.9 | 545.6 | 7.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,380.0 | 450.0 | 7.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,135.0 | 680.0 | 7.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,350.0 | 3,750.0 | 7.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,890.0 | 250.0 | 7.56× faster |
| Output reuse: prod | 8 × 3, float64 | 1,890.0 | 250.0 | 7.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,410.0 | 450.0 | 7.58× faster |
| ones like | 1,024 elements | 1,770.0 | 233.5 | 7.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,465.0 | 850.0 | 7.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,300.0 | 7.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,140.0 | 280.0 | 7.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,780.0 | 230.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,405.0 | 180.0 | 7.81× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,300.0 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 600.0 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,900.0 | 1,900.0 | 7.84× faster |
| inner | 3 elements | 1,024.0 | 130.5 | 7.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| round | 3 elements | 1,145.1 | 145.3 | 7.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,625.0 | 960.0 | 7.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,690.0 | 590.0 | 7.95× faster |
| cumsum | 3 elements | 1,414.5 | 176.5 | 8.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,200.0 | 8.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,025.0 | 620.0 | 8.10× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,030.0 | 250.0 | 8.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,120.0 | 630.0 | 8.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,800.0 | 8.17× faster |
| Arguments: interp period | 8 elements | 11,060.0 | 1,350.0 | 8.19× faster |
| ones | 3 elements | 1,002.3 | 120.5 | 8.32× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,675.0 | 2,940.0 | 8.39× faster |
| Output reuse: all | 8 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| isneginf | 3 elements | 1,453.0 | 171.0 | 8.50× faster |
| indices | 2 × 2 | 2,897.5 | 337.0 | 8.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| zeros like | 3 elements | 1,083.1 | 124.1 | 8.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 190.0 | 8.79× faster |
| Output reuse: any | 8 × 3, float64 | 2,110.0 | 240.0 | 8.79× faster |
| outer | 3 elements | 2,199.5 | 250.0 | 8.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.0 | 210.0 | 8.90× faster |
| mean | 1,024 elements | 3,452.0 | 387.5 | 8.91× faster |
| clip | 3 elements | 2,161.0 | 242.3 | 8.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 190.0 | 9.11× faster |
| hstack | 3 elements | 1,825.4 | 199.9 | 9.13× faster |
| 3D vector dot product | pre-existing rows | 748.3 | 81.9 | 9.14× faster |
| linspace | 1,024 elements | 6,804.1 | 743.7 | 9.15× faster |
| linspace: dtype=int64 | 8 samples | 7,140.0 | 780.0 | 9.15× faster |
| 2D vector dot product | pre-existing rows | 744.3 | 81.1 | 9.18× faster |
| any | 3 elements | 2,228.0 | 241.0 | 9.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,760.0 | 620.0 | 9.29× faster |
| random.uniform | 3 elements | 2,162.0 | 232.5 | 9.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,600.0 | 600.0 | 9.33× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,590.0 | 490.0 | 9.37× faster |
| unique: return index | 8 elements | 5,820.0 | 620.0 | 9.39× faster |
| diagflat | 32 elements | 5,210.5 | 554.5 | 9.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,065.0 | 6,070.0 | 9.40× faster |
| dot | 3 elements | 772.4 | 81.9 | 9.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,200.0 | 6,060.0 | 9.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,635.0 | 590.0 | 9.55× faster |
| amax | 3 elements | 1,276.1 | 133.6 | 9.55× faster |
| interp.periodic | 3 elements | 11,890.0 | 1,241.0 | 9.58× faster |
| amin | 3 elements | 1,312.7 | 136.8 | 9.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,410.0 | 6,190.0 | 9.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,710.0 | 6,420.0 | 9.61× faster |
| ptp | 3 elements | 2,472.0 | 254.5 | 9.71× faster |
| Output reuse: take | 512 × 3, float64 | 6,260.0 | 640.0 | 9.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,885.0 | 6,100.0 | 9.82× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,780.0 | 180.0 | 9.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,045.0 | 6,055.0 | 9.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,710.0 | 6,075.0 | 9.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| tile | 1,024 elements | 3,707.0 | 369.5 | 10.03× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,725.0 | 560.0 | 10.22× faster |
| cumprod | 3 elements | 1,465.9 | 142.7 | 10.27× faster |
| tan | 1,024 elements | 6,448.4 | 621.5 | 10.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,180.0 | 2,025.0 | 10.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,005.0 | 5,720.0 | 10.49× faster |
| linspace: dtype=float64 | 8 samples | 6,190.0 | 590.0 | 10.49× faster |
| sum | 3 elements | 1,380.8 | 131.4 | 10.51× faster |
| diagflat | 3 elements | 4,648.5 | 442.0 | 10.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,210.0 | 210.0 | 10.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,600.0 | 10.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,240.0 | 210.0 | 10.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,100.0 | 290.0 | 10.69× faster |
| Output reuse: all | 512 × 3, float64 | 9,665.0 | 900.0 | 10.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,600.0 | 10.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,250.0 | 1,970.0 | 10.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,225.0 | 2,055.0 | 10.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,600.0 | 11.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,205.0 | 290.0 | 11.05× faster |
| isposinf | 3 elements | 1,924.5 | 174.0 | 11.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,800.0 | 1,600.0 | 11.12× faster |
| linspace: endpoint=False | 8 samples | 5,030.0 | 450.0 | 11.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,900.0 | 4,800.0 | 11.23× faster |
| arccos | 1,024 elements | 6,839.9 | 608.3 | 11.24× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,950.0 | 2,300.0 | 11.28× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,890.0 | 610.0 | 11.30× faster |
| linspace: dtype=bool | 8 samples | 6,710.0 | 580.0 | 11.57× faster |
| 3D vector squared length | pre-existing rows | 805.5 | 69.4 | 11.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,530.0 | 390.0 | 11.62× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,800.0 | 4,800.0 | 11.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,570.0 | 390.0 | 11.72× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,700.0 | 230.0 | 11.74× faster |
| 2D vector squared length | pre-existing rows | 795.4 | 67.3 | 11.82× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,550.0 | 2,400.0 | 11.90× faster |
| linspace: retstep=True | 8 samples | 5,725.0 | 480.0 | 11.93× faster |
| unique: axis=0, return counts | 512 × 2 | 233,530.0 | 19,530.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.0 | 1,200.0 | 11.96× faster |
| squared length | 3 elements | 867.1 | 72.5 | 11.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,670.0 | 1,520.0 | 12.28× faster |
| unique: axis=0, return index | 512 × 2 | 253,505.0 | 20,055.0 | 12.64× faster |
| nansum | 3 elements, finite/NaN | 4,549.0 | 359.5 | 12.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,430.0 | 560.0 | 13.27× faster |
| mean | 3 elements | 2,951.0 | 219.0 | 13.47× faster |
| unravel index | 1,024 elements | 15,412.0 | 1,140.5 | 13.51× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,775.0 | 20,185.0 | 13.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 1,050.0 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,350.0 | 1,100.0 | 13.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| tile | 3 elements | 2,976.0 | 203.0 | 14.66× faster |
| any | 1,024 elements | 3,534.5 | 241.0 | 14.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,680.0 | 250.0 | 14.72× faster |
| all | 3 elements | 2,005.2 | 136.0 | 14.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,845.0 | 4,010.0 | 14.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,015.0 | 4,000.0 | 15.00× faster |
| random.seed | seed value | 1,464.0 | 97.5 | 15.02× faster |
| 3D vector distance | pre-existing rows | 2,133.8 | 142.0 | 15.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 350.0 | 15.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,735.0 | 3,950.0 | 15.38× faster |
| distance | 3 elements | 2,213.3 | 142.3 | 15.55× faster |
| 3D vector squared distance | pre-existing rows | 1,347.4 | 85.8 | 15.70× faster |
| 2D vector length (norm) | pre-existing rows | 1,438.2 | 91.1 | 15.79× faster |
| random.randint | 3 elements | 5,053.5 | 320.0 | 15.79× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,900.0 | 3,830.0 | 15.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,050.0 | 190.0 | 16.05× faster |
| linalg.norm | 3 elements | 1,478.0 | 91.1 | 16.22× faster |
| determinant | 3 × 3 | 2,875.5 | 176.5 | 16.29× faster |
| 2D vector distance | pre-existing rows | 2,128.2 | 130.6 | 16.30× faster |
| 2D vector squared distance | pre-existing rows | 1,340.0 | 82.1 | 16.32× faster |
| squared distance | 3 elements | 1,470.8 | 90.0 | 16.34× faster |
| linalg.det | 3 × 3 | 2,879.0 | 176.1 | 16.35× faster |
| argwhere | 3 elements | 2,651.0 | 160.9 | 16.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,220.0 | 1,020.0 | 16.88× faster |
| 3D vector length (norm) | pre-existing rows | 1,459.3 | 85.8 | 17.01× faster |
| Output reuse: var | 8 × 3, float64 | 10,450.0 | 590.0 | 17.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 800.0 | 18.00× faster |
| roll | 1,024 elements | 9,182.0 | 507.0 | 18.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,840.0 | 210.0 | 18.29× faster |
| Output reuse: std | 8 × 3, float64 | 11,050.0 | 600.0 | 18.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,750.0 | 800.0 | 18.44× faster |
| nanmax | 3 elements, finite/NaN | 2,952.5 | 159.5 | 18.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 800.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 800.0 | 19.06× faster |
| Output reuse: any | 512 × 3, float64 | 9,355.0 | 490.0 | 19.09× faster |
| normalize | 3 elements | 2,501.7 | 130.3 | 19.20× faster |
| nanmin | 3 elements, finite/NaN | 3,093.0 | 161.0 | 19.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,550.0 | 700.0 | 19.36× faster |
| roll | 3 elements | 8,336.5 | 430.0 | 19.39× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,460.0 | 280.0 | 19.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,855.0 | 3,720.0 | 19.85× faster |
| 3D vector normalization | pre-existing rows | 2,458.8 | 123.4 | 19.93× faster |
| unique: return counts | 8 elements | 10,970.0 | 550.0 | 19.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,590.0 | 230.0 | 19.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,310.0 | 2,850.0 | 20.11× faster |
| 2D vector normalization | pre-existing rows | 2,452.9 | 120.1 | 20.42× faster |
| linspace | 3 elements | 5,506.8 | 265.2 | 20.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,550.0 | 600.0 | 20.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,105.0 | 3,760.0 | 21.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,180.0 | 2,580.0 | 21.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 700.0 | 21.86× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,660.0 | 2,540.0 | 21.91× faster |
| Arguments: unique equal nan | 8 elements | 10,170.0 | 460.0 | 22.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,500.0 | 600.0 | 22.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,945.0 | 3,400.0 | 22.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,615.0 | 910.0 | 22.65× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,295.0 | 3,610.0 | 22.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,785.0 | 470.0 | 22.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,410.0 | 2,500.0 | 23.36× faster |
| Arguments: var correction | 8 × 3, float64 | 10,630.0 | 440.0 | 24.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,600.0 | 600.0 | 24.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,000.0 | 600.0 | 25.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,355.0 | 450.0 | 25.23× faster |
| Arguments: unique options | 8 elements | 19,340.0 | 760.0 | 25.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,750.0 | 500.0 | 25.50× faster |
| Array protocol: contains | 3 int64 elements | 1,784.1 | 68.3 | 26.12× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,890.0 | 410.0 | 26.56× faster |
| Arguments: std correction | 8 × 3, float64 | 11,460.0 | 420.0 | 27.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,245.0 | 410.0 | 27.43× faster |
| unique | 3 elements | 8,900.0 | 290.8 | 30.61× faster |
| std | 3 elements | 10,640.5 | 302.0 | 35.23× faster |
| isclose | 3 elements | 15,572.0 | 426.0 | 36.55× faster |
| Output reuse: mean | 8 × 3, float64 | 11,825.0 | 270.0 | 43.80× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,860.0 | 960.0 | 45.69× faster |
| unique: axis=0, return index | 8 × 2 | 35,670.0 | 650.0 | 54.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,460.0 | 930.0 | 57.48× faster |
| unique: axis=0, return counts | 8 × 2 | 42,215.0 | 650.0 | 64.95× faster |
| allclose | 3 elements | 17,637.0 | 257.0 | 68.63× faster |
| cross | 3 elements | 18,024.0 | 142.2 | 126.75× faster |
| 3D vector cross product | pre-existing rows | 17,858.5 | 132.9 | 134.38× faster |
| Array protocol: repr | 3 int64 elements | 22,451.0 | 110.1 | 203.91× faster |
| coplanar | 4 points | 24,334.5 | 70.0 | 347.64× faster |
| coplanar | 1,024 points | 1,564,381.0 | 2,118.0 | 738.61× faster |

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
