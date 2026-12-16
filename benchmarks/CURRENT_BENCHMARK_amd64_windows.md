# nvarray full benchmark (amd64, windows)

**2026-12-16 02:48 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **5.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| bitwise not **NumPy wins** | 1,024 elements | 1,074.7 | 1,359.5 | 1.27× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| log10 **NumPy wins** | 1,024 elements | 5,809.0 | 5,925.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 94.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 94.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.9 | 53.7 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.9 | 53.4 | 1.01× faster |
| Array method: prod | 1,024 elements | 1,804.5 | 1,742.5 | 1.04× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,310.0 | 9,885.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 99.0 | 94.1 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,265.0 | 8,780.0 | 1.06× faster |
| Output reuse: log | 512 × 3, float64 | 7,800.0 | 7,380.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,475.0 | 25,910.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,000.0 | 13,055.0 | 1.07× faster |
| arcsin | 1,024 elements | 6,925.5 | 6,403.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 11,520.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,845.0 | 25,680.0 | 1.08× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,090.0 | 7,420.0 | 1.09× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,720.0 | 18,890.0 | 1.10× faster |
| arcsinh | 1,024 elements | 19,810.0 | 18,041.5 | 1.10× faster |
| Array method: tolist | 3 elements | 131.6 | 119.6 | 1.10× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 780.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 252.9 | 229.3 | 1.10× faster |
| expm1 | 1,024 elements | 6,460.0 | 5,828.0 | 1.11× faster |
| log1p | 1,024 elements | 7,722.5 | 6,940.0 | 1.11× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,900.0 | 8,895.0 | 1.11× faster |
| sinh | 1,024 elements | 8,421.5 | 7,556.5 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,783.0 | 77,618.0 | 1.12× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 720.0 | 1.12× faster |
| Output reuse: exp | 512 × 3, float64 | 8,200.0 | 7,280.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,485.0 | 8,375.0 | 1.13× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,830.0 | 7,790.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| floor divide | 1,024 elements | 14,991.5 | 13,099.0 | 1.14× faster |
| log | 1,024 elements | 5,556.5 | 4,847.0 | 1.15× faster |
| Output reuse: tan | 512 × 3, float64 | 6,420.0 | 5,600.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,581.5 | 64,773.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 338.5 | 292.7 | 1.16× faster |
| Array method: transpose | 3 elements | 235.5 | 203.5 | 1.16× faster |
| Array method: tolist | 1,024 elements | 16,758.0 | 14,395.0 | 1.16× faster |
| sin out | 512 elements | 3,050.0 | 2,580.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,769.6 | 2,341.5 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,810.0 | 56,473.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,651.0 | 45,104.0 | 1.19× faster |
| bitwise invert | 1,024 elements | 1,044.4 | 874.9 | 1.19× faster |
| invert | 1,024 elements | 1,043.0 | 873.6 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 200.5 | 167.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,605.0 | 3,810.0 | 1.21× faster |
| exp | 1,024 elements | 5,940.0 | 4,913.5 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,700.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 4,100.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 238.5 | 195.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 3,300.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,290.0 | 1.26× faster |
| vecdot | 1,024 elements | 979.0 | 779.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,190.0 | 11,235.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 7,650.0 | 1.27× faster |
| log2 | 1,024 elements | 10,121.0 | 7,981.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,360.0 | 11,310.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| integer operator.invert | 1,024 elements, int64 | 1,034.1 | 796.5 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 4,985.0 | 3,780.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 7,500.0 | 1.32× faster |
| prod | 1,024 elements | 2,558.0 | 1,934.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 7,400.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 7,700.0 | 1.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| trunc | 1,024 elements | 774.5 | 576.5 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 164.5 | 122.0 | 1.35× faster |
| fmin.different | 1,024 elements | 787.0 | 583.5 | 1.35× faster |
| arctan | 1,024 elements | 6,164.5 | 4,554.0 | 1.35× faster |
| fmax | 1,024 elements | 879.5 | 649.5 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,510.0 | 1,110.0 | 1.36× faster |
| maximum | 1,024 elements | 815.7 | 598.0 | 1.36× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 600.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| isnan | 1,024 elements | 733.0 | 533.5 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,620.0 | 3,320.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,419.6 | 2,456.6 | 1.39× faster |
| minimum | 1,024 elements | 831.8 | 597.5 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 7,100.0 | 1.39× faster |
| fmin | 1,024 elements | 885.5 | 634.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 880.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| copysign | 1,024 elements | 2,861.0 | 2,023.0 | 1.41× faster |
| divide | 1,024 elements | 1,009.6 | 709.8 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 6,600.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| true divide | 1,024 elements | 1,012.9 | 709.8 | 1.43× faster |
| Array method: reshape | 1,024 elements | 209.8 | 146.9 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 1,024 | 126.5 | 88.5 | 1.43× faster |
| iterable | 1,024 elements | 123.5 | 86.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| float64 | scalar 3 | 126.0 | 87.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,600.0 | 1.44× faster |
| logical not | 1,024 elements | 1,206.5 | 835.2 | 1.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,205.0 | 18,810.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 6,600.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,500.0 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 1,530.0 | 1,050.0 | 1.46× faster |
| iterable | 3 elements | 124.5 | 85.0 | 1.46× faster |
| pow | 3 elements | 479.0 | 326.2 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 765.0 | 520.0 | 1.47× faster |
| power | 3 elements | 475.9 | 323.4 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,650.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,430.0 | 1,620.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,000.0 | 6,650.0 | 1.50× faster |
| Output reuse: floor | 512 × 3, float64 | 900.0 | 595.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| subtract | 3 elements | 430.5 | 282.2 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,090.0 | 2,010.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| add | 3 elements | 424.2 | 275.5 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| multiply | 3 elements | 425.3 | 276.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,865.0 | 1,855.0 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 803.8 | 520.0 | 1.55× faster |
| Output reuse: divide | 512 × 3, float64 | 1,440.0 | 930.0 | 1.55× faster |
| sqrt | 1,024 elements | 1,170.4 | 755.8 | 1.55× faster |
| signbit | 1,024 elements | 667.5 | 430.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,600.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 545.0 | 350.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,250.0 | 19,360.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,100.0 | 3,900.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,590.0 | 4,210.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 2,100.0 | 1.57× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 242.0 | 152.5 | 1.59× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,700.0 | 1.59× faster |
| Array method: reshape | 3 elements | 209.4 | 131.8 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,200.0 | 1.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,310.0 | 820.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,050.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| integer maximum | 1,024 elements, int64 | 835.5 | 515.5 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 186.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 144.5 | 89.1 | 1.62× faster |
| sqrt out | 512 elements | 830.0 | 510.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.5 | 185.0 | 1.63× faster |
| Array method: ravel | 3 elements | 145.9 | 89.5 | 1.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,550.0 | 950.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,225.0 | 750.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| mod | 3 elements | 464.3 | 282.4 | 1.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,520.0 | 2,140.0 | 1.64× faster |
| remainder | 3 elements | 464.6 | 281.8 | 1.65× faster |
| frombuffer.writable | 3 elements | 245.0 | 148.5 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,600.0 | 4,000.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,600.0 | 4,000.0 | 1.65× faster |
| rint | 1,024 elements | 756.0 | 457.5 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| around.decimals | 1,024 elements | 3,923.5 | 2,362.5 | 1.66× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 295.0 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 515.0 | 310.0 | 1.66× faster |
| arange | 1,024 elements | 810.8 | 487.3 | 1.66× faster |
| round.decimals | 1,024 elements | 3,967.5 | 2,381.5 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,815.0 | 1,680.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.0 | 13,900.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| ceil | 1,024 elements | 750.5 | 446.1 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,850.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,800.0 | 14,100.0 | 1.69× faster |
| bitwise xor | 1,024 elements | 1,133.5 | 670.7 | 1.69× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,080.0 | 2,410.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,680.0 | 990.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,350.0 | 13,700.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| sign | 1,024 elements | 1,578.3 | 924.9 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 480.0 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,710.0 | 1,000.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 13,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,200.0 | 13,500.0 | 1.72× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 13,600.0 | 1.73× faster |
| isfinite | 1,024 elements | 770.0 | 445.5 | 1.73× faster |
| zeros | 3 elements | 183.1 | 105.7 | 1.73× faster |
| floor | 1,024 elements | 766.7 | 442.0 | 1.73× faster |
| frombuffer | 3 elements | 256.0 | 147.5 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,300.0 | 1.74× faster |
| bitwise and | 1,024 elements | 1,167.9 | 671.2 | 1.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,700.0 | 1.74× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 630.0 | 1.75× faster |
| nvarray | 3 elements | 192.8 | 110.2 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,255.4 | 2,431.9 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.0 | 4,800.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| copysign | 3 elements | 420.0 | 239.5 | 1.75× faster |
| frombuffer | 1,024 elements | 252.5 | 143.5 | 1.76× faster |
| logical or | 1,024 elements | 1,579.3 | 895.4 | 1.76× faster |
| logical xor | 1,024 elements | 2,145.8 | 1,214.8 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,250.0 | 2,400.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| trunc | 3 elements | 393.0 | 221.5 | 1.77× faster |
| flip | 3 elements | 485.0 | 273.0 | 1.78× faster |
| empty | 3 elements | 188.9 | 106.3 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 3,700.0 | 1.78× faster |
| true divide | 3 elements | 414.5 | 232.0 | 1.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,665.0 | 930.0 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 1,094.8 | 611.1 | 1.79× faster |
| squeeze | 1 × 3 | 357.5 | 199.5 | 1.79× faster |
| flip | 1,024 elements | 488.5 | 272.5 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,440.0 | 15,230.0 | 1.80× faster |
| negative | 1,024 elements | 710.3 | 394.2 | 1.80× faster |
| divide | 3 elements | 419.4 | 232.4 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,525.0 | 15,205.0 | 1.81× faster |
| integer absolute | 1,024 elements, int64 | 1,107.0 | 610.5 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,566.9 | 1,413.7 | 1.82× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 455.2 | 249.6 | 1.82× faster |
| floor divide | 3 elements | 465.9 | 255.1 | 1.83× faster |
| size | 1,024 elements | 237.5 | 130.0 | 1.83× faster |
| var | 1,024 elements | 11,681.0 | 6,382.0 | 1.83× faster |
| fabs | 3 elements | 384.5 | 210.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,155.0 | 7,165.0 | 1.84× faster |
| unique | 1,024 elements | 13,589.0 | 7,390.6 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 390.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,950.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 2,950.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,500.0 | 4,600.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,350.0 | 5,600.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 620.0 | 335.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 450.4 | 243.3 | 1.85× faster |
| greater | 1,024 elements | 727.0 | 392.6 | 1.85× faster |
| 3D vector addition | pre-existing rows | 459.2 | 247.5 | 1.86× faster |
| zeros | 1,024 elements | 320.8 | 172.8 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 12,700.0 | 1.86× faster |
| operator.xor | 1,024 elements | 1,191.5 | 640.3 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 11,500.0 | 1.86× faster |
| linalg.norm | 1,024 elements | 1,617.7 | 869.1 | 1.86× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 950.0 | 1.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 455.7 | 244.4 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| greater equal | 1,024 elements | 734.9 | 393.6 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 462.0 | 247.4 | 1.87× faster |
| logical and | 1,024 elements | 1,590.1 | 851.3 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,535.0 | 15,275.0 | 1.87× faster |
| square | 3 elements | 385.0 | 206.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,740.0 | 930.0 | 1.87× faster |
| fmax | 3 elements | 456.0 | 243.5 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,550.0 | 11,500.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,275.0 | 3,882.2 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,200.0 | 1.88× faster |
| ndim | 3 elements | 202.5 | 108.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 565.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,650.0 | 12,600.0 | 1.88× faster |
| size | 3 elements | 237.5 | 126.5 | 1.88× faster |
| empty like | 3 elements | 329.5 | 175.5 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 2,100.0 | 1.88× faster |
| fmin | 3 elements | 459.0 | 243.5 | 1.89× faster |
| interp.periodic | 1,024 elements | 51,179.0 | 27,099.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,450.0 | 11,350.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,200.0 | 12,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| ndim | 1,024 elements | 205.5 | 108.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,050.0 | 12,150.0 | 1.90× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,246.5 | 656.8 | 1.90× faster |
| absolute | 1,024 elements | 747.1 | 393.3 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 475.6 | 249.7 | 1.90× faster |
| in-place mod | 1,024 elements | 8,200.0 | 4,300.0 | 1.91× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,240.0 | 650.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 12,000.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,090.1 | 570.5 | 1.91× faster |
| diagonal | 1 × 3 | 696.0 | 364.0 | 1.91× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,690.0 | 7,135.0 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,850.0 | 1.92× faster |
| abs | 1,024 elements | 750.0 | 390.3 | 1.92× faster |
| arcsinh | 3 elements | 475.0 | 247.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,600.0 | 10,700.0 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,700.0 | 12,300.0 | 1.93× faster |
| var | 3 elements | 9,418.5 | 4,887.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,750.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,050.0 | 10,900.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,100.0 | 1.94× faster |
| integer divmod | 3 elements, int64 | 1,054.2 | 544.6 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.0 | 12,000.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 10,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| diagonal | 32 × 32 | 713.0 | 366.5 | 1.95× faster |
| less | 1,024 elements | 728.1 | 373.7 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,784.5 | 1,427.3 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,200.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,814.1 | 1,950.4 | 1.96× faster |
| Array method: min | 1,024 elements | 912.7 | 466.2 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,000.0 | 1.97× faster |
| isscalar | 3 elements | 615.0 | 312.0 | 1.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,680.0 | 2,880.0 | 1.97× faster |
| Array method: max | 1,024 elements | 894.3 | 452.6 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,350.0 | 2,200.0 | 1.98× faster |
| isscalar | 1,024 elements | 628.0 | 317.5 | 1.98× faster |
| concatenate | 3 elements | 782.0 | 395.0 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,210.0 | 610.0 | 1.98× faster |
| multiply | 1,024 elements | 790.7 | 398.3 | 1.99× faster |
| nvarray | 1,024 elements | 332.0 | 167.0 | 1.99× faster |
| integer remainder | 1,024 elements, int64 | 7,813.7 | 3,914.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| equal | 1,024 elements | 748.0 | 374.0 | 2.00× faster |
| subtract | 1,024 elements | 798.4 | 397.2 | 2.01× faster |
| integer mod | 1,024 elements, int64 | 7,770.2 | 3,862.4 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,515.0 | 1,250.0 | 2.01× faster |
| expm1 | 3 elements | 438.5 | 217.0 | 2.02× faster |
| sinh | 3 elements | 388.5 | 192.0 | 2.02× faster |
| integer divide | 1,024 elements, int64 | 2,810.0 | 1,388.6 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 405.0 | 2.02× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 400.0 | 2.02× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 380.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 3,700.0 | 2.03× faster |
| rint | 3 elements | 404.5 | 199.0 | 2.03× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,245.0 | 11,410.0 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 795.0 | 390.0 | 2.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,207.9 | 4,021.4 | 2.04× faster |
| pow | 1,024 elements | 17,518.0 | 8,578.8 | 2.04× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 235.0 | 2.04× faster |
| empty | 1,024 elements | 236.6 | 115.8 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| normalize | 1,024 elements | 3,382.8 | 1,653.2 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 420.0 | 2.05× faster |
| add | 1,024 elements | 805.5 | 393.3 | 2.05× faster |
| arctan | 3 elements | 440.0 | 214.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| arcsin | 3 elements | 443.5 | 215.5 | 2.06× faster |
| remainder | 1,024 elements | 14,902.0 | 7,223.1 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| logical xor | 3 elements | 423.7 | 204.9 | 2.07× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| mod | 1,024 elements | 14,903.5 | 7,190.1 | 2.07× faster |
| bitwise or | 1,024 elements | 1,156.9 | 557.6 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 1,196.0 | 575.7 | 2.08× faster |
| log1p | 3 elements | 388.0 | 186.5 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| degrees | 3 elements | 384.6 | 184.3 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| power | 1,024 elements | 17,876.0 | 8,558.5 | 2.09× faster |
| exp | 3 elements | 431.5 | 206.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| log | 3 elements | 391.0 | 187.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,450.0 | 9,300.0 | 2.09× faster |
| fmin.different | 3 elements | 417.5 | 199.5 | 2.09× faster |
| sin out | 8 elements | 450.0 | 215.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| integer add | 3 elements, int64 | 421.1 | 199.9 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,600.0 | 9,300.0 | 2.11× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,830.0 | 14,625.0 | 2.11× faster |
| Array method: flatten | 3 elements | 270.7 | 128.4 | 2.11× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,540.0 | 730.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| log2 | 3 elements | 392.5 | 185.5 | 2.12× faster |
| Array method: copy | 3 elements | 269.5 | 127.3 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 1,080.0 | 510.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,455.0 | 2,570.0 | 2.12× faster |
| logical or | 3 elements | 430.7 | 202.9 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,250.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,540.0 | 725.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| not equal | 1,024 elements | 722.9 | 339.9 | 2.13× faster |
| array | 3 elements | 404.1 | 189.9 | 2.13× faster |
| Output reuse: rint | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,000.0 | 2.13× faster |
| log10 | 3 elements | 423.0 | 198.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 450.8 | 210.6 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| rad2deg | 3 elements | 384.3 | 179.3 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 4,800.0 | 2.15× faster |
| arctan2 | 1,024 elements | 13,898.0 | 6,474.2 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,700.0 | 2.15× faster |
| fromiter | 3 elements | 652.0 | 303.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 8,600.0 | 2.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,550.0 | 1,650.0 | 2.15× faster |
| deg2rad | 3 elements | 384.3 | 178.3 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 3,100.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| radians | 3 elements | 383.9 | 176.6 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer multiply | 3 elements, int64 | 408.2 | 187.5 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 427.6 | 196.1 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 9,300.0 | 2.18× faster |
| less equal | 1,024 elements | 741.3 | 339.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| Output reuse: equal | 512 × 3, float64 | 1,030.0 | 470.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 625.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,650.0 | 12,600.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,100.0 | 8,700.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,096.7 | 2,776.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 9,100.0 | 2.20× faster |
| integer subtract | 3 elements, int64 | 412.5 | 187.2 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| square | 1,024 elements | 751.0 | 340.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,400.0 | 12,400.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 8,900.0 | 2.21× faster |
| isinf | 1,024 elements | 782.5 | 353.5 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,300.0 | 2,390.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 12,400.0 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 870.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 3D vector component-wise division | pre-existing rows | 453.5 | 203.9 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,600.0 | 12,400.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| isnan | 3 elements | 437.0 | 196.0 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 1,500.0 | 2.23× faster |
| arctan2 | 3 elements | 462.9 | 207.2 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 11,900.0 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 850.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,150.0 | 2,750.0 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 785.3 | 350.6 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| argmax | 1,024 elements | 1,266.0 | 565.0 | 2.24× faster |
| where(condition): 2d | 512 × 2 | 6,690.0 | 2,985.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 11,900.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,850.0 | 2.25× faster |
| atleast 2d | 3 elements | 617.5 | 274.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| integer pow | 3 elements, int64 | 403.0 | 178.9 | 2.25× faster |
| empty like | 1,024 elements | 378.5 | 168.0 | 2.25× faster |
| cumprod | 1,024 elements | 4,890.5 | 2,170.5 | 2.25× faster |
| matmul | 1,024 elements | 1,077.4 | 478.1 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,100.0 | 8,900.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,900.0 | 11,900.0 | 2.26× faster |
| signbit | 3 elements | 427.5 | 189.0 | 2.26× faster |
| atleast 2d | 1,024 elements | 621.0 | 274.0 | 2.27× faster |
| integer less | 1,024 elements, int64 | 781.5 | 344.8 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 11,900.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,300.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,900.0 | 2.28× faster |
| integer power | 3 elements, int64 | 404.7 | 177.7 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.0 | 500.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,110.0 | 14,020.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,700.0 | 2.30× faster |
| left shift | 3 elements | 428.9 | 186.7 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,000.0 | 2.30× faster |
| around.decimals | 3 elements | 2,554.0 | 1,109.5 | 2.30× faster |
| integer remainder | 3 elements, int64 | 428.0 | 185.9 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 800.2 | 347.3 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 455.3 | 197.6 | 2.30× faster |
| integer power | 1,024 elements, int64 | 2,096.8 | 909.9 | 2.30× faster |
| integer less equal | 1,024 elements, int64 | 796.6 | 345.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,145.0 | 1,360.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 447.7 | 193.5 | 2.31× faster |
| integer pow | 1,024 elements, int64 | 2,089.6 | 902.5 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,264.2 | 545.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 431.1 | 185.8 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,800.0 | 2.32× faster |
| isfinite | 3 elements | 440.0 | 189.5 | 2.32× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,350.0 | 580.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| integer not equal | 3 elements, int64 | 428.5 | 183.6 | 2.33× faster |
| ceil | 3 elements | 392.1 | 168.0 | 2.33× faster |
| round.decimals | 3 elements | 2,465.0 | 1,056.0 | 2.33× faster |
| floor | 3 elements | 397.0 | 170.0 | 2.34× faster |
| bitwise xor | 3 elements | 426.4 | 182.4 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| Array method: astype | 1,024 elements | 1,025.2 | 437.1 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,244.4 | 529.9 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 895.0 | 380.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| isinf | 3 elements | 447.0 | 189.5 | 2.36× faster |
| Output reuse: amax | 512 × 3, float64 | 16,400.0 | 6,945.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| integer less | 3 elements, int64 | 415.7 | 175.1 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 413.6 | 174.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 420.9 | 176.9 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,100.0 | 3,400.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,100.0 | 3,400.0 | 2.38× faster |
| bitwise and | 3 elements | 429.9 | 180.3 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,800.0 | 2.39× faster |
| hypot | 3 elements | 425.5 | 177.8 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,900.0 | 3,300.0 | 2.39× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| maximum | 3 elements | 433.5 | 180.9 | 2.40× faster |
| equal | 3 elements | 440.5 | 183.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,200.0 | 2.41× faster |
| logical and | 3 elements | 431.2 | 178.4 | 2.42× faster |
| bincount | 3 elements | 491.0 | 203.0 | 2.42× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,790.0 | 740.0 | 2.42× faster |
| integer greater | 3 elements, int64 | 424.2 | 175.3 | 2.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,210.0 | 500.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| column stack | 1,024 elements | 3,570.5 | 1,470.0 | 2.43× faster |
| not equal | 3 elements | 437.5 | 180.1 | 2.43× faster |
| greater equal | 3 elements | 440.9 | 181.2 | 2.43× faster |
| greater | 3 elements | 440.5 | 180.9 | 2.44× faster |
| right shift | 3 elements | 457.4 | 187.7 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| less | 3 elements | 440.7 | 180.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 688.7 | 281.2 | 2.45× faster |
| minimum | 3 elements | 441.2 | 179.8 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| dot | 1,024 elements | 891.7 | 361.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,400.0 | 11,100.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| less equal | 3 elements | 441.9 | 178.7 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,350.0 | 10,550.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,000.0 | 10,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 361.5 | 144.5 | 2.50× faster |
| bitwise or | 3 elements | 454.8 | 181.7 | 2.50× faster |
| operator.divmod | 3 elements | 1,107.0 | 441.7 | 2.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,810.0 | 1,520.0 | 2.51× faster |
| copy | 3 elements | 520.5 | 207.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,350.0 | 10,900.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 7,700.0 | 2.52× faster |
| integer equal | 1,024 elements, int64 | 789.8 | 313.2 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,500.0 | 10,900.0 | 2.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 610.0 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| integer not equal | 1,024 elements, int64 | 771.1 | 303.2 | 2.54× faster |
| integer operator.less | 1,024 elements, int64 | 903.7 | 354.6 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,358.4 | 925.3 | 2.55× faster |
| concatenate | 1,024 elements | 1,499.5 | 588.0 | 2.55× faster |
| nanmin | 1,024 elements, finite/NaN | 3,162.5 | 1,240.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,900.0 | 5,050.0 | 2.55× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,010.0 | 1,960.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 10,200.0 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 2,500.0 | 2.56× faster |
| Output reuse: amin | 512 × 3, float64 | 16,400.0 | 6,405.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,100.0 | 9,800.0 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,500.0 | 7,600.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 10,400.0 | 2.57× faster |
| Output reuse: greater | 512 × 3, float64 | 1,105.0 | 430.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,800.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 458.6 | 176.9 | 2.59× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 270.0 | 2.59× faster |
| interp.unordered | 1,024 elements | 37,370.0 | 14,409.0 | 2.59× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| arccos | 3 elements | 404.7 | 155.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| operator.floordiv | 3 elements | 474.8 | 181.7 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,550.0 | 4,800.0 | 2.61× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| Array method: astype | 3 elements | 399.2 | 152.4 | 2.62× faster |
| tan | 3 elements | 398.5 | 151.9 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.5 | 151.5 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 7,100.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,200.0 | 2.64× faster |
| operator.matmul | 1,024 elements | 1,067.5 | 404.5 | 2.64× faster |
| Output reuse: less | 512 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| Array method: flatten | 1,024 elements | 515.3 | 195.1 | 2.64× faster |
| nonzero | 3 elements | 560.0 | 212.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 855.8 | 323.2 | 2.65× faster |
| arange | 3 elements | 478.8 | 180.7 | 2.65× faster |
| shape | 3 elements | 230.0 | 86.5 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 750.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 855.2 | 319.9 | 2.67× faster |
| sin | 3 elements | 393.0 | 147.0 | 2.67× faster |
| integer operator.greater | 1,024 elements, int64 | 869.7 | 324.7 | 2.68× faster |
| cos | 3 elements | 395.1 | 147.5 | 2.68× faster |
| shape | 1,024 elements | 218.5 | 81.5 | 2.68× faster |
| nanmax | 1,024 elements, finite/NaN | 3,228.5 | 1,203.5 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 477.2 | 177.8 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| logical not | 3 elements | 394.5 | 146.7 | 2.69× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 5,650.0 | 2.69× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 389.4 | 144.7 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,600.0 | 2.69× faster |
| integer positive | 3 elements, int64 | 384.2 | 142.6 | 2.69× faster |
| Array method: copy | 1,024 elements | 520.0 | 192.7 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,525.0 | 935.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| inner | 1,024 elements | 1,095.0 | 404.5 | 2.71× faster |
| unravel index | 3 elements | 862.5 | 318.5 | 2.71× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 155.0 | 2.71× faster |
| bitwise not | 3 elements | 390.3 | 143.8 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| positive | 3 elements | 390.8 | 143.9 | 2.72× faster |
| result type | 1,024 elements | 217.1 | 79.9 | 2.72× faster |
| sign | 3 elements | 398.8 | 146.5 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,400.0 | 4,550.0 | 2.73× faster |
| Arguments: interp period | 512 elements | 21,725.0 | 7,970.0 | 2.73× faster |
| integer operator.multiply | 3 elements, int64 | 479.8 | 175.9 | 2.73× faster |
| bitwise invert | 3 elements | 392.1 | 143.7 | 2.73× faster |
| integer maximum | 3 elements, int64 | 406.2 | 148.8 | 2.73× faster |
| transpose | 1 × 3 | 412.5 | 151.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| integer operator.negative | 1,024 elements, int64 | 710.2 | 259.1 | 2.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,070.0 | 390.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| result type | 3 elements | 217.4 | 79.0 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 5,500.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 430.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| invert | 3 elements | 398.5 | 143.9 | 2.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,350.0 | 5,900.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,550.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| operator.left shift | 3 elements | 460.8 | 165.6 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 485.9 | 174.5 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 4,700.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| operator.right shift | 3 elements | 464.8 | 166.3 | 2.79× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.8 | 481.2 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| count nonzero | 3 elements | 305.5 | 109.0 | 2.80× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,290.0 | 460.0 | 2.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| squared length | 1,024 elements | 976.3 | 346.9 | 2.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 550.0 | 2.82× faster |
| integer add | 1,024 elements, int64 | 1,042.9 | 369.9 | 2.82× faster |
| integer absolute | 3 elements, int64 | 389.9 | 138.1 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 471.6 | 166.9 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer abs | 3 elements, int64 | 392.6 | 138.2 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| operator.xor | 3 elements | 463.7 | 163.0 | 2.84× faster |
| reshape | 1,024 elements | 699.0 | 245.5 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.5 | 167.7 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| integer minimum | 3 elements, int64 | 426.4 | 149.2 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,600.0 | 5,800.0 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,265.0 | 1,490.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,780.0 | 970.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 477.6 | 166.5 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 4,600.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 6,050.0 | 2,100.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer subtract | 1,024 elements, int64 | 1,069.7 | 370.8 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 380.0 | 2.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 487.9 | 167.6 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,700.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,700.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 450.9 | 154.3 | 2.92× faster |
| transpose | 16 × 64 | 437.5 | 149.5 | 2.93× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 818.7 | 278.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 420.0 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 453.8 | 153.6 | 2.95× faster |
| sqrt | 3 elements | 385.0 | 130.1 | 2.96× faster |
| integer operator.not equal | 3 elements, int64 | 452.8 | 152.9 | 2.96× faster |
| where | 1,024 elements | 2,115.2 | 713.9 | 2.96× faster |
| absolute | 3 elements | 399.1 | 134.6 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 455.6 | 153.4 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 360.0 | 2.97× faster |
| Array protocol: contains | 1,024 int64 elements | 2,404.4 | 806.6 | 2.98× faster |
| argmin | 1,024 elements | 1,281.5 | 429.5 | 2.98× faster |
| random.rand | 1,024 elements | 6,891.5 | 2,305.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 450.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 460.5 | 152.9 | 3.01× faster |
| abs | 3 elements | 400.9 | 133.1 | 3.01× faster |
| integer operator.equal | 1,024 elements, int64 | 829.6 | 275.4 | 3.01× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,725.0 | 2,230.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,650.0 | 3.03× faster |
| negative | 3 elements | 406.0 | 133.7 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 391.4 | 128.6 | 3.04× faster |
| 3D vector absolute value | pre-existing rows | 393.7 | 129.3 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| reshape | 3 elements | 713.0 | 232.0 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,470.0 | 800.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,560.0 | 505.0 | 3.09× faster |
| squared distance | 1,024 elements | 2,112.0 | 681.3 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| copy | 1,024 elements | 822.5 | 264.5 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 392.7 | 125.2 | 3.14× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 397.3 | 124.8 | 3.18× faster |
| frombuffer.offset | 3 elements | 540.0 | 169.5 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 401.4 | 125.7 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 410.0 | 128.3 | 3.20× faster |
| 2D vector unary plus | pre-existing rows | 407.8 | 127.6 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 225.0 | 3.20× faster |
| indices | 32 × 32 | 4,068.0 | 1,270.5 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 6,990.0 | 2,180.0 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,145.0 | 980.0 | 3.21× faster |
| Output reuse: positive | 512 × 3, float64 | 965.0 | 300.0 | 3.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,920.0 | 2,150.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 923.5 | 286.5 | 3.22× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| bool | scalar 1,024 | 273.5 | 84.5 | 3.24× faster |
| Array method: all | 1,024 elements | 2,465.7 | 761.7 | 3.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,080.0 | 950.0 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,530.0 | 470.0 | 3.26× faster |
| take | 1,024 elements | 4,389.5 | 1,346.0 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| Arguments: index range | 512 × 3, float64 | 29,485.0 | 9,025.0 | 3.27× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,000.9 | 2,748.7 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,685.0 | 1,125.0 | 3.28× faster |
| Array method: prod | 3 elements | 707.5 | 215.5 | 3.28× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,905.0 | 3,010.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| integer divmod | 1,024 elements, int64 | 10,369.0 | 3,147.0 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 2,000.0 | 3.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,665.0 | 1,110.0 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| divmod | 1,024 elements | 14,608.0 | 4,407.4 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,445.0 | 4,640.0 | 3.33× faster |
| isneginf | 1,024 elements | 2,273.5 | 683.0 | 3.33× faster |
| integer operator.add | 1,024 elements, int64 | 1,202.3 | 361.1 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Array method: max | 3 elements | 676.3 | 202.0 | 3.35× faster |
| column stack | 3 elements | 2,309.5 | 689.0 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,515.0 | 750.0 | 3.35× faster |
| bool | scalar 3 | 283.5 | 84.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| array equal | 3 elements | 1,401.0 | 416.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,215.0 | 360.0 | 3.38× faster |
| integer operator.absolute | 3 elements, int64 | 406.5 | 120.1 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 2,170.0 | 640.0 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Array method: min | 3 elements | 665.4 | 195.4 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,850.0 | 3.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 440.0 | 3.41× faster |
| frombuffer.offset | 1,024 elements | 545.5 | 160.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| eye | 32 × 32 | 1,662.0 | 486.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 954.8 | 278.7 | 3.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,923.0 | 9,606.0 | 3.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,160.0 | 630.0 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: fromiter count | 512 Python integers | 9,190.0 | 2,680.0 | 3.43× faster |
| bincount | 1,024 elements | 1,615.0 | 470.5 | 3.43× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,265.0 | 368.1 | 3.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: sum | 512 × 3, float64 | 7,730.0 | 2,240.0 | 3.45× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,485.0 | 720.0 | 3.45× faster |
| linspace: dtype=bool | 512 samples | 8,150.0 | 2,360.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,080.0 | 890.0 | 3.46× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 355.0 | 102.5 | 3.46× faster |
| isclose | 1,024 elements | 19,437.0 | 5,611.5 | 3.46× faster |
| count nonzero | 1,024 elements | 1,006.5 | 289.5 | 3.48× faster |
| Array protocol: iter | 1,024 int64 elements | 33,171.0 | 9,536.8 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 966.5 | 276.5 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,715.0 | 490.0 | 3.50× faster |
| linspace: retstep=True | 512 samples | 6,450.0 | 1,840.0 | 3.51× faster |
| integer floor divide | 1,024 elements, int64 | 7,813.0 | 2,227.4 | 3.51× faster |
| 2D vector addition | indexed row, tuple as left operand | 961.5 | 273.9 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,700.0 | 3.51× faster |
| array equal | 1,024 elements | 2,062.5 | 586.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,100.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,700.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| fliplr | 3 elements | 425.5 | 120.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 969.9 | 272.7 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 979.0 | 275.2 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 996.4 | 279.8 | 3.56× faster |
| fliplr | 1,024 elements | 434.5 | 122.0 | 3.56× faster |
| unique: return counts | 512 elements | 14,680.0 | 4,120.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 935.8 | 262.5 | 3.56× faster |
| Output reuse: equal | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 4,000.0 | 3.57× faster |
| random.uniform | 1,024 elements | 9,089.5 | 2,542.5 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 975.5 | 272.5 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 990.3 | 276.5 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,700.0 | 4,100.0 | 3.59× faster |
| divmod | 3 elements | 1,151.1 | 320.9 | 3.59× faster |
| array equiv | 3 elements | 1,841.5 | 512.5 | 3.59× faster |
| vstack | 3 elements | 2,532.0 | 704.5 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 974.5 | 271.1 | 3.59× faster |
| operator.floordiv | 1,024 elements | 7,962.9 | 2,212.4 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| 3D vector negation | pre-existing rows | 419.9 | 116.6 | 3.60× faster |
| around | 1,024 elements | 1,495.0 | 415.0 | 3.60× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,530.0 | 2,090.0 | 3.60× faster |
| fromiter | 1,024 elements | 17,483.0 | 4,849.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,600.0 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 8,855.0 | 2,450.0 | 3.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,008.1 | 277.6 | 3.63× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 570.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector negation | pre-existing rows | 421.5 | 115.8 | 3.64× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| Array method: sum | 1,024 elements | 956.5 | 261.8 | 3.65× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,610.0 | 440.0 | 3.66× faster |
| random.rand | 3 elements | 664.5 | 181.5 | 3.66× faster |
| cumsum | 1,024 elements | 4,304.5 | 1,175.5 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,017.0 | 277.1 | 3.67× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,240.0 | 610.0 | 3.67× faster |
| outer | 1,024 elements | 16,163.0 | 4,396.5 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,018.4 | 276.8 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| diag | 3 elements | 1,273.0 | 345.5 | 3.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 23,250.0 | 6,300.0 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,011.8 | 273.7 | 3.70× faster |
| clip | 1,024 elements | 2,859.8 | 772.9 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 3,350.0 | 3.70× faster |
| Arguments: index range | 8 × 3, float64 | 2,445.0 | 660.0 | 3.70× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 725.0 | 3.71× faster |
| vstack | 1,024 elements | 3,520.0 | 948.0 | 3.71× faster |
| moveaxis | 16 × 64 | 2,358.5 | 635.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,025.9 | 275.8 | 3.72× faster |
| array equiv | 1,024 elements | 2,529.0 | 679.0 | 3.72× faster |
| diag | 32 elements | 1,702.5 | 457.0 | 3.73× faster |
| round | 1,024 elements | 1,575.7 | 422.7 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| linspace: endpoint=False | 512 samples | 5,590.0 | 1,495.0 | 3.74× faster |
| ptp | 1,024 elements | 3,047.5 | 814.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,400.0 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,650.0 | 700.0 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,010.7 | 266.7 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,570.0 | 940.0 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,050.0 | 3,695.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,610.0 | 420.0 | 3.83× faster |
| 2D vector addition | existing row, tuple as left operand | 759.7 | 198.1 | 3.83× faster |
| flatnonzero | 3 elements | 1,127.5 | 294.0 | 3.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,660.0 | 950.0 | 3.85× faster |
| int64 | scalar 3 | 314.0 | 81.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| intp | scalar 3 | 320.5 | 83.0 | 3.86× faster |
| trace | 32 × 32 | 1,217.5 | 315.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,940.0 | 760.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,600.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| Array protocol: iter | 3 int64 elements | 619.4 | 159.8 | 3.88× faster |
| eye | 2 × 2 | 1,433.0 | 369.0 | 3.88× faster |
| int64 | scalar 1,024 | 313.0 | 80.5 | 3.89× faster |
| moveaxis | 1 × 3 | 2,394.0 | 615.0 | 3.89× faster |
| Array method: any | 3 elements | 1,394.5 | 358.0 | 3.90× faster |
| allclose | 1,024 elements | 21,612.5 | 5,547.0 | 3.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,715.0 | 1,210.0 | 3.90× faster |
| intp | scalar 1,024 | 320.5 | 82.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,650.0 | 4,000.0 | 3.91× faster |
| amin | 1,024 elements | 1,627.8 | 415.7 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.0 | 3,200.0 | 3.92× faster |
| diff | 3 elements | 2,145.5 | 546.5 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,750.0 | 3,500.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 3,900.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,000.0 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,160.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,300.0 | 3.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,155.0 | 3.98× faster |
| 3D vector addition | existing row, tuple as left operand | 798.7 | 200.5 | 3.98× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,210.0 | 805.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 3,700.0 | 4.00× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 200.0 | 4.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 205.0 | 4.00× faster |
| unique: return index | 512 elements | 17,005.0 | 4,240.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,650.0 | 3,900.0 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 753.7 | 187.8 | 4.01× faster |
| positive | 1,024 elements | 850.8 | 211.6 | 4.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,500.0 | 4.03× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,290.0 | 320.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 763.8 | 189.3 | 4.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,250.0 | 1,300.0 | 4.04× faster |
| determinant | 32 × 32 | 11,245.0 | 2,780.4 | 4.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,300.0 | 5,500.0 | 4.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,960.0 | 730.0 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,650.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,200.0 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 759.2 | 186.7 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 756.2 | 185.9 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 280.0 | 4.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 891.8 | 218.8 | 4.08× faster |
| distance | 1,024 elements | 3,020.1 | 740.7 | 4.08× faster |
| stack | 1,024 elements | 3,348.9 | 821.2 | 4.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,450.0 | 5,500.0 | 4.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 350.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,900.0 | 3,400.0 | 4.09× faster |
| amax | 1,024 elements | 1,647.1 | 402.8 | 4.09× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 200.0 | 4.10× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,650.0 | 5,500.0 | 4.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,650.0 | 5,500.0 | 4.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 330.0 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 785.2 | 190.4 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 795.4 | 192.7 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as left operand | 756.7 | 183.3 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 785.5 | 189.9 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 560.0 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,550.0 | 5,200.0 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 794.9 | 191.8 | 4.14× faster |
| trace | 1 × 3 | 1,239.5 | 299.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,050.0 | 1,700.0 | 4.15× faster |
| searchsorted | 1,024 elements | 15,427.5 | 3,718.5 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,870.0 | 930.0 | 4.16× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 6,100.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| ravel multi index | 3 elements | 1,075.0 | 256.5 | 4.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 800.3 | 190.3 | 4.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,765.0 | 1,130.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.0 | 3,600.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 752.9 | 178.1 | 4.23× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,520.0 | 1,540.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,650.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,650.0 | 4.24× faster |
| rollaxis | 1 × 3 | 772.5 | 182.0 | 4.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| take | 3 elements | 1,039.5 | 244.0 | 4.26× faster |
| ix  | 1,024 elements | 2,206.4 | 517.5 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,750.0 | 3,450.0 | 4.28× faster |
| identity | 2 × 2 | 1,736.5 | 406.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: take clip | 512 × 3, float64 | 6,475.0 | 1,510.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,150.0 | 1,200.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| broadcast arrays | 3 elements | 1,424.5 | 331.5 | 4.30× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 5,900.0 | 4.31× faster |
| identity | 32 × 32 | 2,256.0 | 524.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 754.8 | 175.2 | 4.31× faster |
| linalg.det | 32 × 32 | 10,983.0 | 2,538.6 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| broadcast arrays | 1,024 elements | 1,467.5 | 338.5 | 4.34× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 2,200.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 795.1 | 182.1 | 4.37× faster |
| cross | 1,024 × 3 | 27,712.5 | 6,341.5 | 4.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,400.0 | 4.38× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,280.0 | 1,660.0 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 786.7 | 179.2 | 4.39× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,850.0 | 2,900.0 | 4.43× faster |
| ix  | 3 elements | 2,226.2 | 502.1 | 4.43× faster |
| isposinf | 1,024 elements | 2,652.0 | 598.0 | 4.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,950.0 | 5,400.0 | 4.44× faster |
| degrees | 1,024 elements | 2,060.4 | 464.2 | 4.44× faster |
| meshgrid | two 32-element vectors | 13,642.0 | 3,071.5 | 4.44× faster |
| rollaxis | 16 × 64 | 790.0 | 177.5 | 4.45× faster |
| integer positive | 1,024 elements, int64 | 928.7 | 208.5 | 4.45× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,570.0 | 2,590.0 | 4.47× faster |
| rad2deg | 1,024 elements | 2,043.5 | 456.7 | 4.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,300.0 | 5,200.0 | 4.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,650.0 | 5,500.0 | 4.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,800.0 | 5,300.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,520.0 | 560.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,600.0 | 5,000.0 | 4.52× faster |
| Output reuse: stack | 8 × 3, float64 | 2,990.0 | 660.0 | 4.53× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.0 | 410.0 | 4.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,770.0 | 610.0 | 4.54× faster |
| integer divide | 3 elements, int64 | 1,026.0 | 225.6 | 4.55× faster |
| right shift | 1,024 elements | 2,034.2 | 446.4 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| diff | 1,024 elements | 2,918.5 | 637.5 | 4.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 3,800.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,880.0 | 410.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 5,000.0 | 4.60× faster |
| integer true divide | 3 elements, int64 | 970.7 | 210.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| broadcast to | 3 elements | 2,361.5 | 509.5 | 4.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,275.0 | 1,780.0 | 4.65× faster |
| full like | 3 elements | 1,185.5 | 255.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,150.0 | 1,100.0 | 4.68× faster |
| full | 3 elements | 913.5 | 195.0 | 4.68× faster |
| all | 1,024 elements | 3,383.0 | 718.9 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| expand dims | 3 elements | 1,493.0 | 316.5 | 4.72× faster |
| expand dims | 1,024 elements | 1,524.5 | 323.0 | 4.72× faster |
| matmul | 3 elements | 920.1 | 194.2 | 4.74× faster |
| left shift | 1,024 elements | 1,637.0 | 344.7 | 4.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,860.0 | 2,070.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| interp.unordered | 3 elements | 956.5 | 199.5 | 4.79× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,550.0 | 2,200.0 | 4.80× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 3,850.0 | 4.81× faster |
| broadcast shapes | 1,024 elements | 1,336.0 | 277.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,350.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 1,400.0 | 4.82× faster |
| where | 3 elements | 921.4 | 190.8 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| vecdot | 3 elements | 839.5 | 173.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 650.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,354.0 | 278.0 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 928.7 | 190.4 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,005.0 | 2,040.0 | 4.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,535.0 | 720.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| flatnonzero | 1,024 elements | 4,908.0 | 997.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| operator.right shift | 1,024 elements | 2,057.7 | 416.3 | 4.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,945.0 | 1,605.0 | 4.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,180.0 | 440.0 | 4.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,865.0 | 1,990.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,085.0 | 420.0 | 4.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,350.0 | 4,700.0 | 4.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,190.0 | 440.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,750.0 | 1,350.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| full | 1,024 elements | 1,210.5 | 241.0 | 5.02× faster |
| full like | 1,024 elements | 1,523.5 | 302.5 | 5.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,720.0 | 540.0 | 5.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,400.0 | 5.04× faster |
| broadcast to | 1,024 elements | 2,405.5 | 477.0 | 5.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,800.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| stack | 3 elements | 2,590.0 | 509.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,370.0 | 660.0 | 5.11× faster |
| interp | 3 elements | 1,030.5 | 201.5 | 5.11× faster |
| nonzero | 1,024 elements | 4,573.5 | 892.0 | 5.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,105.0 | 5,870.0 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,465.0 | 670.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 1,400.0 | 5.25× faster |
| in-place bitwise xor | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,735.0 | 1,465.0 | 5.28× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,200.0 | 2,500.0 | 5.28× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 210.0 | 5.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,755.0 | 5,585.0 | 5.33× faster |
| integer operator.matmul | 3 elements, int64 | 874.5 | 164.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: unique equal nan | 512 elements | 14,690.0 | 2,750.0 | 5.34× faster |
| Output reuse: std | 512 × 3, float64 | 31,445.0 | 5,880.0 | 5.35× faster |
| Output reuse: mean | 512 × 3, float64 | 11,290.0 | 2,110.0 | 5.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,100.0 | 5.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,205.0 | 5,610.0 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 33,712.5 | 6,252.8 | 5.39× faster |
| Arguments: std correction | 512 × 3, float64 | 29,980.0 | 5,560.0 | 5.39× faster |
| operator.left shift | 1,024 elements | 1,690.7 | 313.1 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: var | 512 × 3, float64 | 30,535.0 | 5,650.0 | 5.40× faster |
| Arguments: var correction | 512 × 3, float64 | 29,375.0 | 5,435.0 | 5.40× faster |
| hypot | 1,024 elements | 5,360.7 | 990.5 | 5.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,520.0 | 650.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,780.0 | 13,575.0 | 5.43× faster |
| integer operator.true divide | 3 elements, int64 | 1,071.0 | 196.6 | 5.45× faster |
| Output reuse: stack | 512 × 3, float64 | 7,795.0 | 1,430.0 | 5.45× faster |
| hstack | 1,024 elements | 2,564.5 | 470.3 | 5.45× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,500.0 | 4,300.0 | 5.47× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,680.0 | 490.0 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,000.0 | 4,200.0 | 5.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,000.0 | 4,200.0 | 5.48× faster |
| searchsorted | 3 elements | 1,055.0 | 192.5 | 5.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 800.0 | 5.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 4,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,885.0 | 13,595.0 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,150.0 | 4,200.0 | 5.51× faster |
| repeat | 3 elements | 1,094.5 | 198.5 | 5.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,880.0 | 5,405.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,650.0 | 1,200.0 | 5.54× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,595.0 | 11,910.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,800.0 | 5.61× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,800.0 | 5.61× faster |
| argmax | 3 elements | 1,001.5 | 178.5 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,179.0 | 209.5 | 5.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,395.0 | 780.0 | 5.63× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,000.0 | 3,900.0 | 5.64× faster |
| fabs | 1,024 elements | 2,491.0 | 440.5 | 5.65× faster |
| argmin | 3 elements | 1,056.5 | 186.5 | 5.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,550.0 | 800.0 | 5.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,930.0 | 515.0 | 5.69× faster |
| std | 1,024 elements | 11,914.5 | 2,093.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 2,850.0 | 5.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,315.0 | 750.0 | 5.75× faster |
| Array method: mean | 1,024 elements | 2,806.5 | 487.0 | 5.76× faster |
| interp | 1,024 elements | 7,756.5 | 1,343.5 | 5.77× faster |
| 2D vector cross product | pre-existing rows | 466.7 | 80.8 | 5.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 900.0 | 5.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,965.0 | 12,095.0 | 5.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 3,450.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| repeat | 1,024 elements | 6,709.0 | 1,152.5 | 5.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 2,900.0 | 5.83× faster |
| random.randint | 1,024 elements | 12,158.5 | 2,075.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 950.0 | 5.89× faster |
| Array method: sum | 3 elements | 638.4 | 107.8 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 600.0 | 6.00× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,300.0 | 4,200.0 | 6.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 740.0 | 6.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,800.0 | 4,600.0 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 3,000.0 | 6.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,680.0 | 2,250.0 | 6.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,335.0 | 3,010.0 | 6.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,100.0 | 2,800.0 | 6.11× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,260.0 | 3,310.0 | 6.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 3,400.0 | 6.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,482.0 | 3,316.5 | 6.18× faster |
| array | 1,024 elements | 36,372.5 | 5,878.5 | 6.19× faster |
| sum | 1,024 elements | 1,779.4 | 287.4 | 6.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,440.0 | 1,040.0 | 6.19× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,610.0 | 260.0 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 1,049.0 | 169.0 | 6.21× faster |
| meshgrid | two 3-element vectors | 12,104.0 | 1,945.0 | 6.22× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 3,100.0 | 6.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 1,800.0 | 6.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,650.0 | 900.0 | 6.28× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| array split | 1,024 elements | 7,134.0 | 1,134.5 | 6.29× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,530.0 | 3,896.0 | 6.30× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,695.0 | 1,060.0 | 6.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 850.0 | 6.35× faster |
| split | 1,024 elements | 7,652.5 | 1,204.5 | 6.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,450.0 | 700.0 | 6.36× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 350.0 | 6.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,900.0 | 6.38× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 225.0 | 6.40× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,790.0 | 1,215.0 | 6.41× faster |
| split | 3 elements | 6,849.5 | 1,067.5 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| radians | 1,024 elements | 2,038.9 | 316.1 | 6.45× faster |
| deg2rad | 1,024 elements | 2,036.1 | 315.2 | 6.46× faster |
| Array method: all | 3 elements | 1,298.4 | 200.4 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,305.0 | 3,110.0 | 6.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,700.0 | 6.56× faster |
| zeros like: dtype=int | 512 elements | 1,510.0 | 230.0 | 6.57× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,350.0 | 510.0 | 6.57× faster |
| Output reuse: amax | 8 × 3, float64 | 2,300.0 | 350.0 | 6.57× faster |
| array split | 3 elements | 6,301.0 | 958.0 | 6.58× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,120.0 | 1,070.0 | 6.65× faster |
| operator.matmul | 3 elements | 905.5 | 134.5 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| ravel multi index | 1,024 elements | 6,037.5 | 889.0 | 6.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,260.0 | 480.0 | 6.79× faster |
| argwhere | 1,024 elements | 7,601.5 | 1,116.4 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 700.0 | 6.86× faster |
| nansum | 1,024 elements, finite/NaN | 10,183.5 | 1,482.5 | 6.87× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,920.0 | 570.0 | 6.88× faster |
| ones | 1,024 elements | 1,340.4 | 192.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,190.0 | 3,440.0 | 7.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 2,100.0 | 7.05× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,205.0 | 880.0 | 7.05× faster |
| Array method: mean | 3 elements | 2,357.5 | 334.0 | 7.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,320.0 | 470.0 | 7.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,620.0 | 370.0 | 7.08× faster |
| Array method: any | 1,024 elements | 2,569.0 | 361.5 | 7.11× faster |
| Output reuse: prod | 512 × 3, float64 | 6,920.0 | 970.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,550.0 | 910.0 | 7.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,900.0 | 7.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,300.0 | 7.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,700.0 | 4,760.0 | 7.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,910.0 | 670.0 | 7.33× faster |
| inner | 3 elements | 986.0 | 134.5 | 7.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,500.0 | 7.37× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,290.0 | 850.0 | 7.40× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 270.0 | 7.41× faster |
| Arguments: unique options | 512 elements | 34,990.0 | 4,720.0 | 7.41× faster |
| ones like | 3 elements | 1,401.0 | 188.5 | 7.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,400.0 | 7.44× faster |
| ones like | 1,024 elements | 1,752.0 | 235.0 | 7.46× faster |
| prod | 3 elements | 1,377.0 | 184.5 | 7.46× faster |
| sin | 1,024 elements | 4,291.8 | 574.5 | 7.47× faster |
| zeros like | 1,024 elements | 1,360.3 | 181.4 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,380.0 | 450.0 | 7.51× faster |
| cos | 1,024 elements | 4,340.2 | 575.7 | 7.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,400.0 | 7.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,280.0 | 430.0 | 7.63× faster |
| Output reuse: sum | 8 × 3, float64 | 2,070.0 | 270.0 | 7.67× faster |
| round | 3 elements | 1,105.7 | 143.5 | 7.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,710.0 | 1,000.0 | 7.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,185.0 | 280.0 | 7.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,980.0 | 630.0 | 7.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,825.0 | 230.0 | 7.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,750.0 | 850.0 | 7.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 316,170.0 | 39,780.0 | 7.95× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,170.0 | 650.0 | 7.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,995.0 | 250.0 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| isneginf | 3 elements | 1,380.0 | 172.5 | 8.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,390.0 | 420.0 | 8.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,955.0 | 610.0 | 8.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,950.0 | 240.0 | 8.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,170.0 | 630.0 | 8.21× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,490.0 | 180.0 | 8.28× faster |
| cumsum | 3 elements | 1,641.5 | 198.0 | 8.29× faster |
| ones | 3 elements | 981.4 | 118.3 | 8.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,125.0 | 250.0 | 8.50× faster |
| random.uniform | 3 elements | 2,017.0 | 234.0 | 8.62× faster |
| Arguments: interp period | 8 elements | 11,590.0 | 1,340.0 | 8.65× faster |
| zeros like | 3 elements | 1,064.3 | 122.9 | 8.66× faster |
| Output reuse: all | 8 × 3, float64 | 2,200.0 | 250.0 | 8.80× faster |
| clip | 3 elements | 2,170.5 | 246.6 | 8.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| indices | 2 × 2 | 2,882.5 | 326.0 | 8.84× faster |
| any | 3 elements | 2,132.0 | 239.0 | 8.92× faster |
| outer | 3 elements | 2,115.5 | 237.0 | 8.93× faster |
| mean | 1,024 elements | 3,536.5 | 393.5 | 8.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,985.0 | 220.0 | 9.02× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,725.0 | 190.0 | 9.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,635.0 | 620.0 | 9.09× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 190.0 | 9.11× faster |
| Output reuse: any | 8 × 3, float64 | 2,195.0 | 240.0 | 9.15× faster |
| hstack | 3 elements | 1,811.7 | 197.2 | 9.19× faster |
| diagflat | 32 elements | 4,952.5 | 533.5 | 9.28× faster |
| linspace | 1,024 elements | 6,824.7 | 733.9 | 9.30× faster |
| interp.periodic | 3 elements | 11,994.5 | 1,288.0 | 9.31× faster |
| unique: return index | 8 elements | 5,810.0 | 620.0 | 9.37× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,570.0 | 590.0 | 9.44× faster |
| dot | 3 elements | 773.4 | 80.9 | 9.56× faster |
| ptp | 3 elements | 2,434.0 | 253.5 | 9.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D vector dot product | pre-existing rows | 743.8 | 76.3 | 9.75× faster |
| amin | 3 elements | 1,341.0 | 136.5 | 9.82× faster |
| 3D vector dot product | pre-existing rows | 757.7 | 77.1 | 9.83× faster |
| Output reuse: take | 512 × 3, float64 | 6,210.0 | 630.0 | 9.86× faster |
| tile | 1,024 elements | 3,470.0 | 349.5 | 9.93× faster |
| amax | 3 elements | 1,359.4 | 136.5 | 9.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,680.0 | 570.0 | 9.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,660.0 | 560.0 | 10.11× faster |
| Output reuse: all | 512 × 3, float64 | 10,345.0 | 1,020.0 | 10.14× faster |
| cumprod | 3 elements | 1,440.9 | 140.8 | 10.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,055.0 | 490.0 | 10.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,600.0 | 1,800.0 | 10.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,600.0 | 1,800.0 | 10.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,170.0 | 210.0 | 10.33× faster |
| linspace: dtype=int64 | 8 samples | 7,135.0 | 690.0 | 10.34× faster |
| unique: axis=0, return counts | 512 × 2 | 229,440.0 | 22,000.0 | 10.43× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,595.0 | 630.0 | 10.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,090.0 | 5,335.0 | 10.51× faster |
| tan | 1,024 elements | 6,324.4 | 600.5 | 10.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,500.0 | 1,750.0 | 10.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,490.0 | 2,020.0 | 10.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,200.0 | 2,080.0 | 10.67× faster |
| diagflat | 3 elements | 4,505.0 | 421.5 | 10.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,365.0 | 5,085.0 | 10.69× faster |
| sum | 3 elements | 1,367.6 | 127.6 | 10.72× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,350.0 | 1,980.0 | 10.78× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,000.0 | 5,000.0 | 10.80× faster |
| arccos | 1,024 elements | 6,710.9 | 620.0 | 10.82× faster |
| isposinf | 3 elements | 1,734.0 | 160.0 | 10.84× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,100.0 | 2,300.0 | 10.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,600.0 | 1,700.0 | 10.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,235.0 | 5,130.0 | 10.96× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,310.0 | 210.0 | 11.00× faster |
| unique: axis=0, return index | 512 × 2 | 245,690.0 | 22,280.0 | 11.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,200.0 | 4,900.0 | 11.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,175.0 | 5,410.0 | 11.12× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,830.0 | 5,240.0 | 11.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,830.0 | 1,645.0 | 11.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,150.0 | 2,450.0 | 11.49× faster |
| linspace: dtype=float64 | 8 samples | 6,320.0 | 550.0 | 11.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,525.0 | 5,240.0 | 11.55× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,080.0 | 5,175.0 | 11.61× faster |
| squared length | 3 elements | 840.9 | 72.0 | 11.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 271,520.0 | 23,125.0 | 11.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,430.0 | 290.0 | 11.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,630.0 | 390.0 | 11.87× faster |
| nansum | 3 elements, finite/NaN | 4,422.5 | 360.5 | 12.27× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,440.0 | 280.0 | 12.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,710.0 | 380.0 | 12.39× faster |
| linspace: dtype=bool | 8 samples | 6,715.0 | 540.0 | 12.44× faster |
| 3D vector squared length | pre-existing rows | 841.9 | 67.7 | 12.44× faster |
| mean | 3 elements | 2,854.5 | 224.0 | 12.74× faster |
| 2D vector squared length | pre-existing rows | 848.1 | 66.5 | 12.75× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,410.0 | 570.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,800.0 | 210.0 | 13.33× faster |
| linspace: endpoint=False | 8 samples | 5,080.0 | 380.0 | 13.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,800.0 | 1,100.0 | 13.45× faster |
| unravel index | 1,024 elements | 14,751.0 | 1,077.5 | 13.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| linspace: retstep=True | 8 samples | 5,670.0 | 410.0 | 13.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,890.0 | 270.0 | 14.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,850.0 | 1,100.0 | 14.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,000.0 | 14.50× faster |
| random.seed | seed value | 1,370.0 | 94.0 | 14.57× faster |
| tile | 3 elements | 2,809.5 | 192.0 | 14.63× faster |
| all | 3 elements | 2,080.2 | 141.7 | 14.68× faster |
| any | 1,024 elements | 3,529.5 | 238.5 | 14.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,055.0 | 4,040.0 | 14.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,880.0 | 4,020.0 | 14.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,815.0 | 3,940.0 | 15.44× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 94,790.0 | 6,140.0 | 15.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 900.0 | 15.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 1,000.0 | 15.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,625.0 | 3,850.0 | 15.75× faster |
| distance | 3 elements | 2,202.3 | 139.4 | 15.80× faster |
| linalg.norm | 3 elements | 1,487.2 | 93.1 | 15.97× faster |
| argwhere | 3 elements | 2,514.3 | 153.9 | 16.34× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,110.0 | 190.0 | 16.37× faster |
| 3D vector distance | pre-existing rows | 2,198.6 | 133.8 | 16.43× faster |
| squared distance | 3 elements | 1,471.2 | 87.7 | 16.78× faster |
| determinant | 3 × 3 | 2,934.2 | 174.9 | 16.78× faster |
| 2D vector distance | pre-existing rows | 2,192.6 | 130.4 | 16.81× faster |
| linalg.det | 3 × 3 | 2,955.2 | 174.9 | 16.90× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,050.0 | 1,000.0 | 17.05× faster |
| Output reuse: mean | 8 × 3, float64 | 4,780.0 | 280.0 | 17.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 3D vector squared distance | pre-existing rows | 1,422.6 | 81.3 | 17.50× faster |
| roll | 1,024 elements | 9,480.5 | 539.5 | 17.57× faster |
| random.randint | 3 elements | 5,044.0 | 282.5 | 17.85× faster |
| 3D vector length (norm) | pre-existing rows | 1,578.2 | 88.1 | 17.91× faster |
| 2D vector length (norm) | pre-existing rows | 1,580.9 | 87.2 | 18.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,840.0 | 210.0 | 18.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| 2D vector squared distance | pre-existing rows | 1,379.8 | 74.5 | 18.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| Output reuse: any | 512 × 3, float64 | 9,795.0 | 520.0 | 18.84× faster |
| Output reuse: var | 8 × 3, float64 | 11,340.0 | 600.0 | 18.90× faster |
| Output reuse: std | 8 × 3, float64 | 11,905.0 | 620.0 | 19.20× faster |
| normalize | 3 elements | 2,483.4 | 128.7 | 19.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.0 | 700.0 | 19.64× faster |
| nanmax | 3 elements, finite/NaN | 2,869.0 | 146.0 | 19.65× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,590.0 | 2,860.0 | 20.14× faster |
| roll | 3 elements | 8,359.0 | 413.5 | 20.22× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,070.0 | 3,625.0 | 20.43× faster |
| nanmin | 3 elements, finite/NaN | 2,995.5 | 146.0 | 20.52× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,940.0 | 240.0 | 20.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,990.0 | 280.0 | 21.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| unique: return counts | 8 elements | 11,245.0 | 520.0 | 21.62× faster |
| 2D vector normalization | pre-existing rows | 2,709.4 | 124.1 | 21.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| 3D vector normalization | pre-existing rows | 2,727.7 | 124.6 | 21.89× faster |
| linspace | 3 elements | 5,486.1 | 249.6 | 21.98× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,820.0 | 2,530.0 | 22.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,250.0 | 600.0 | 22.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,350.0 | 600.0 | 22.25× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,255.0 | 3,650.0 | 22.26× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,125.0 | 3,400.0 | 22.39× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,480.0 | 2,500.0 | 22.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,220.0 | 3,560.0 | 23.10× faster |
| Arguments: unique equal nan | 8 elements | 10,540.0 | 450.0 | 23.42× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,265.0 | 480.0 | 23.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,480.0 | 870.0 | 23.54× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,945.0 | 2,450.0 | 23.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,500.0 | 600.0 | 24.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,700.0 | 600.0 | 24.50× faster |
| Array protocol: contains | 3 int64 elements | 1,776.1 | 71.5 | 24.84× faster |
| Arguments: var correction | 8 × 3, float64 | 11,560.0 | 460.0 | 25.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.0 | 500.0 | 25.30× faster |
| Arguments: unique options | 8 elements | 20,020.0 | 790.0 | 25.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,050.0 | 460.0 | 26.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,240.0 | 410.0 | 27.41× faster |
| Arguments: std correction | 8 × 3, float64 | 11,790.0 | 430.0 | 27.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,025.0 | 410.0 | 29.33× faster |
| unique | 3 elements | 7,800.0 | 259.9 | 30.01× faster |
| std | 3 elements | 10,141.5 | 288.5 | 35.15× faster |
| isclose | 3 elements | 14,856.5 | 416.0 | 35.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,595.0 | 1,010.0 | 45.14× faster |
| unique: axis=0, return index | 8 × 2 | 36,165.0 | 650.0 | 55.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,640.0 | 920.0 | 58.30× faster |
| unique: axis=0, return counts | 8 × 2 | 42,555.0 | 670.0 | 63.51× faster |
| allclose | 3 elements | 16,845.0 | 254.0 | 66.32× faster |
| cross | 3 elements | 17,877.0 | 137.5 | 130.01× faster |
| 3D vector cross product | pre-existing rows | 17,557.0 | 133.5 | 131.51× faster |
| Array protocol: repr | 3 int64 elements | 22,461.0 | 104.6 | 214.73× faster |
| coplanar | 4 points | 23,287.0 | 66.5 | 350.18× faster |
| coplanar | 1,024 points | 1,516,777.0 | 2,030.5 | 747.00× faster |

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
