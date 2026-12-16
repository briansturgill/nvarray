# nvarray full benchmark (amd64, windows)

**2026-12-16 03:29 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| iterable **NumPy wins** | 3 elements | 128.5 | 191.5 | 1.49× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 94.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.2 | 53.2 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| asarray | 1,024 elements | 95.5 | 95.5 | same speed |
| Array method: tobytes | 1,024 elements | 237.3 | 236.3 | 1.00× faster |
| asarray | 3 elements | 96.0 | 94.5 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,000.0 | 19,470.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 98.1 | 93.6 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 7,900.0 | 7,485.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,370.0 | 8,780.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 342.9 | 321.1 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,690.0 | 12,810.0 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 27,550.0 | 25,715.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,530.0 | 7,920.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,860.0 | 7,290.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,415.0 | 9,600.0 | 1.08× faster |
| Array method: tolist | 3 elements | 135.4 | 124.6 | 1.09× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,120.0 | 25,830.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,960.0 | 9,110.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 95,796.5 | 87,101.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,435.5 | 5,820.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,645.0 | 16,812.5 | 1.11× faster |
| log10 | 1,024 elements | 5,936.0 | 5,351.5 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,820.0 | 11,530.0 | 1.11× faster |
| log1p | 1,024 elements | 7,748.5 | 6,957.0 | 1.11× faster |
| log2 | 1,024 elements | 9,186.0 | 8,202.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 81,032.0 | 71,471.5 | 1.13× faster |
| sin out | 512 elements | 2,940.0 | 2,590.0 | 1.14× faster |
| sinh | 1,024 elements | 8,813.0 | 7,759.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,480.0 | 8,280.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,210.0 | 7,130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log | 1,024 elements | 5,810.5 | 5,018.0 | 1.16× faster |
| arcsin | 1,024 elements | 6,976.0 | 5,996.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,686.8 | 2,308.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,523.5 | 15,029.0 | 1.17× faster |
| exp | 1,024 elements | 5,609.0 | 4,797.5 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,795.0 | 5,810.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 239.0 | 204.0 | 1.17× faster |
| floor divide | 1,024 elements | 15,111.0 | 12,725.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,792.0 | 58,385.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 194.0 | 160.5 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,695.0 | 3,880.0 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,230.5 | 46,412.0 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 207.3 | 168.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| copysign | 1,024 elements | 3,017.0 | 2,446.5 | 1.23× faster |
| Array method: transpose | 1,024 elements | 497.0 | 402.0 | 1.24× faster |
| arctan | 1,024 elements | 6,055.5 | 4,874.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,310.0 | 11,280.0 | 1.27× faster |
| Array method: transpose | 3 elements | 568.0 | 446.5 | 1.27× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 690.0 | 1.28× faster |
| vecdot | 1,024 elements | 1,069.5 | 832.5 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,670.0 | 1,295.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,390.0 | 11,100.0 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 650.0 | 1.31× faster |
| Output reuse: sin | 512 × 3, float64 | 4,990.0 | 3,770.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,800.0 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,800.0 | 1.36× faster |
| maximum | 1,024 elements | 828.5 | 609.9 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,400.0 | 1.36× faster |
| isnan | 1,024 elements | 661.0 | 484.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| Array method: reshape | 3 elements | 208.3 | 151.4 | 1.38× faster |
| sign | 1,024 elements | 1,586.9 | 1,152.6 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| float64 | scalar 3 | 145.5 | 104.5 | 1.39× faster |
| minimum | 1,024 elements | 843.5 | 604.8 | 1.39× faster |
| float64 | scalar 1,024 | 146.5 | 105.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: floor | 512 × 3, float64 | 840.0 | 600.0 | 1.40× faster |
| fmax | 1,024 elements | 1,005.0 | 716.5 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,650.0 | 4,700.0 | 1.41× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| fmin | 1,024 elements | 1,022.5 | 719.5 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| fmin.different | 1,024 elements | 952.0 | 665.5 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,680.0 | 1,170.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,409.8 | 2,366.4 | 1.44× faster |
| sqrt | 1,024 elements | 1,188.6 | 815.6 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 410.0 | 1.46× faster |
| divide | 1,024 elements | 1,033.5 | 705.6 | 1.46× faster |
| true divide | 1,024 elements | 986.0 | 672.5 | 1.47× faster |
| iterable | 1,024 elements | 126.5 | 86.0 | 1.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,645.0 | 18,780.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| logical not | 1,024 elements | 1,238.0 | 835.2 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 3,050.0 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,750.0 | 1,170.0 | 1.50× faster |
| power | 3 elements | 462.5 | 309.2 | 1.50× faster |
| trunc | 1,024 elements | 799.5 | 533.5 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 400.0 | 1.50× faster |
| pow | 3 elements | 465.9 | 309.7 | 1.50× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,410.0 | 1,600.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| add | 3 elements | 422.2 | 278.3 | 1.52× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| flip | 3 elements | 509.0 | 330.5 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 460.0 | 1.54× faster |
| around.decimals | 1,024 elements | 4,908.0 | 3,174.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,010.0 | 1,940.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 836.5 | 537.3 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,670.0 | 2,990.0 | 1.56× faster |
| Array method: ravel | 1,024 elements | 144.2 | 92.2 | 1.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,330.0 | 850.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,675.0 | 4,260.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 1,310.0 | 835.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 2,900.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 350.0 | 1.57× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 355.0 | 1.58× faster |
| subtract | 3 elements | 409.6 | 259.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| integer minimum | 1,024 elements, int64 | 852.6 | 539.3 | 1.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,840.0 | 2,420.0 | 1.59× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,930.0 | 1,845.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,780.0 | 1,120.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,700.0 | 1.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,855.0 | 19,290.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,500.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| Array method: ravel | 3 elements | 145.2 | 90.4 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,200.0 | 1.62× faster |
| sqrt out | 512 elements | 845.0 | 520.0 | 1.62× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 1,020.0 | 1.63× faster |
| atleast 1d | 3 elements | 302.0 | 185.5 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,515.0 | 930.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.5 | 185.0 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,475.0 | 900.0 | 1.64× faster |
| logical xor | 1,024 elements | 2,161.2 | 1,313.7 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 515.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| remainder | 3 elements | 449.3 | 269.1 | 1.67× faster |
| frombuffer.writable | 3 elements | 286.5 | 171.5 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,850.0 | 2,900.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 13,600.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| Output reuse: round | 512 × 3, float64 | 1,670.0 | 995.0 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 286.5 | 170.5 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,900.0 | 1,725.0 | 1.68× faster |
| mod | 3 elements | 472.6 | 280.9 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,750.0 | 13,500.0 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,300.0 | 770.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| ceil | 1,024 elements | 759.5 | 448.5 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,450.0 | 13,800.0 | 1.70× faster |
| bitwise and | 1,024 elements | 1,143.1 | 671.3 | 1.70× faster |
| nvarray | 3 elements | 194.2 | 114.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| floor | 1,024 elements | 760.7 | 445.9 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| isfinite | 1,024 elements | 710.5 | 414.5 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,100.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| arange | 1,024 elements | 811.9 | 470.3 | 1.73× faster |
| bitwise xor | 1,024 elements | 1,155.1 | 668.8 | 1.73× faster |
| multiply | 3 elements | 429.4 | 248.4 | 1.73× faster |
| round.decimals | 1,024 elements | 4,680.0 | 2,699.5 | 1.73× faster |
| integer divide | 1,024 elements, int64 | 2,769.1 | 1,595.4 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.0 | 13,700.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,300.0 | 1.74× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,175.2 | 674.4 | 1.74× faster |
| empty | 3 elements | 183.5 | 104.9 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,455.0 | 15,690.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| logical or | 1,024 elements | 1,571.5 | 897.3 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,220.8 | 2,409.6 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,113.8 | 634.8 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.0 | 13,100.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 13,000.0 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 1,083.0 | 614.7 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 630.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,320.0 | 7,550.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| trunc | 3 elements | 417.5 | 236.5 | 1.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,700.0 | 15,690.0 | 1.77× faster |
| zeros | 3 elements | 184.3 | 104.2 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| copysign | 3 elements | 492.5 | 276.5 | 1.78× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| zeros | 1,024 elements | 319.2 | 178.0 | 1.79× faster |
| diagonal | 32 × 32 | 697.0 | 388.0 | 1.80× faster |
| frombuffer | 3 elements | 303.0 | 168.5 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| size | 3 elements | 247.0 | 137.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,654.3 | 1,471.6 | 1.80× faster |
| flip | 1,024 elements | 500.0 | 276.5 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| squeeze | 1 × 3 | 376.0 | 207.0 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,635.0 | 15,750.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| frombuffer | 1,024 elements | 301.0 | 165.5 | 1.82× faster |
| signbit | 1,024 elements | 700.5 | 382.5 | 1.83× faster |
| floor divide | 3 elements | 468.5 | 255.7 | 1.83× faster |
| negative | 1,024 elements | 734.3 | 400.3 | 1.83× faster |
| linalg.norm | 1,024 elements | 1,540.6 | 839.3 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,325.0 | 1,260.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,254.2 | 3,931.3 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,795.0 | 970.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,400.0 | 1.85× faster |
| unique | 1,024 elements | 13,549.0 | 7,310.4 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,500.0 | 1.86× faster |
| fmin | 3 elements | 520.0 | 279.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,900.0 | 1.86× faster |
| abs | 1,024 elements | 761.2 | 408.5 | 1.86× faster |
| ndim | 1,024 elements | 210.0 | 112.5 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,850.0 | 7,410.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,400.0 | 12,500.0 | 1.87× faster |
| true divide | 3 elements | 402.1 | 214.7 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,450.0 | 12,500.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 457.4 | 243.8 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 2,100.0 | 1.88× faster |
| logical and | 1,024 elements | 1,591.6 | 845.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,350.0 | 5,500.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,128.2 | 598.9 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,550.0 | 5,600.0 | 1.88× faster |
| ndim | 3 elements | 212.0 | 112.5 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| divide | 3 elements | 421.5 | 223.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,400.0 | 5,500.0 | 1.89× faster |
| vstack | 3 elements | 2,582.5 | 1,362.0 | 1.90× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 390.0 | 1.90× faster |
| fmax | 3 elements | 520.5 | 274.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 456.9 | 240.2 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 410.0 | 1.90× faster |
| empty like | 3 elements | 332.0 | 174.5 | 1.90× faster |
| fabs | 3 elements | 418.0 | 219.5 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,757.4 | 1,447.1 | 1.91× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,600.0 | 5,550.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 3,500.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,500.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,500.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,550.0 | 12,300.0 | 1.91× faster |
| size | 1,024 elements | 249.0 | 130.0 | 1.92× faster |
| operator.xor | 1,024 elements | 1,287.8 | 672.1 | 1.92× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| absolute | 1,024 elements | 772.2 | 402.8 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| diagonal | 1 × 3 | 715.5 | 372.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 11,800.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,080.0 | 560.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| square | 3 elements | 416.5 | 215.5 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 3,800.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,850.0 | 11,800.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 464.5 | 239.5 | 1.94× faster |
| interp.periodic | 1,024 elements | 56,988.5 | 29,371.0 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,675.0 | 12,190.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 380.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,900.0 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 1,072.7 | 549.5 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 12,000.0 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 456.7 | 233.1 | 1.96× faster |
| Array protocol: unpickle | 3 int64 elements | 3,914.8 | 1,997.7 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 465.6 | 237.3 | 1.96× faster |
| arcsinh | 3 elements | 467.5 | 237.5 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 3,400.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 3,500.0 | 1.97× faster |
| isscalar | 3 elements | 697.5 | 353.5 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,750.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,800.0 | 1.97× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,140.0 | 1,590.0 | 1.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 410.0 | 1.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,430.0 | 14,890.0 | 1.98× faster |
| isscalar | 1,024 elements | 699.0 | 353.5 | 1.98× faster |
| Array method: min | 1,024 elements | 896.8 | 452.7 | 1.98× faster |
| not equal | 1,024 elements | 701.3 | 353.5 | 1.98× faster |
| mod | 1,024 elements | 14,959.5 | 7,528.3 | 1.99× faster |
| less equal | 1,024 elements | 738.1 | 370.9 | 1.99× faster |
| add | 1,024 elements | 820.7 | 412.0 | 1.99× faster |
| remainder | 1,024 elements | 14,349.0 | 7,191.3 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,850.0 | 11,450.0 | 2.00× faster |
| empty | 1,024 elements | 229.7 | 115.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 468.8 | 234.3 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 11,300.0 | 2.01× faster |
| var | 1,024 elements | 14,450.5 | 7,187.0 | 2.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,050.0 | 3,000.0 | 2.02× faster |
| integer add | 3 elements, int64 | 425.8 | 210.9 | 2.02× faster |
| Array method: max | 1,024 elements | 886.6 | 438.4 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| nvarray | 1,024 elements | 338.8 | 167.4 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 405.0 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| sinh | 3 elements | 436.5 | 214.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,650.0 | 1,300.0 | 2.04× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| fromiter | 3 elements | 677.0 | 330.5 | 2.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 436.5 | 213.0 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| pow | 1,024 elements | 17,209.0 | 8,386.1 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| fmin.different | 3 elements | 473.0 | 229.0 | 2.07× faster |
| rint | 3 elements | 424.5 | 205.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,900.0 | 2.07× faster |
| multiply | 1,024 elements | 766.8 | 370.6 | 2.07× faster |
| radians | 3 elements | 392.6 | 189.6 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| log2 | 3 elements | 452.0 | 217.0 | 2.08× faster |
| power | 1,024 elements | 17,195.5 | 8,255.3 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 3,600.0 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 480.0 | 2.08× faster |
| array | 3 elements | 394.6 | 189.4 | 2.08× faster |
| rad2deg | 3 elements | 394.0 | 189.1 | 2.08× faster |
| degrees | 3 elements | 396.6 | 189.6 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 650.0 | 2.09× faster |
| logical xor | 3 elements | 434.9 | 207.8 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| normalize | 1,024 elements | 3,453.6 | 1,639.8 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| expm1 | 3 elements | 431.5 | 204.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| arctan | 3 elements | 415.0 | 196.5 | 2.11× faster |
| deg2rad | 3 elements | 395.8 | 187.4 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,550.0 | 3,100.0 | 2.11× faster |
| log1p | 3 elements | 416.5 | 197.0 | 2.11× faster |
| subtract | 1,024 elements | 795.6 | 376.2 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,100.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 12,400.0 | 2.12× faster |
| exp | 3 elements | 444.5 | 209.5 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Array method: flatten | 3 elements | 291.6 | 137.1 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,050.0 | 2.13× faster |
| integer multiply | 3 elements, int64 | 430.2 | 201.8 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| arctan2 | 1,024 elements | 13,920.0 | 6,513.4 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| logical or | 3 elements | 434.9 | 202.9 | 2.14× faster |
| bitwise or | 1,024 elements | 1,186.4 | 553.3 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 9,000.0 | 2.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,030.0 | 2,810.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,700.0 | 2.15× faster |
| equal | 1,024 elements | 730.2 | 339.8 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 424.2 | 196.9 | 2.15× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 550.0 | 255.0 | 2.16× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 540.0 | 250.0 | 2.16× faster |
| Array method: copy | 3 elements | 267.3 | 123.6 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 452.6 | 209.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| log10 | 3 elements | 432.5 | 199.5 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,210.0 | 2,400.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| less | 1,024 elements | 746.7 | 343.0 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 1,155.0 | 530.0 | 2.18× faster |
| greater | 1,024 elements | 743.4 | 341.1 | 2.18× faster |
| greater equal | 1,024 elements | 749.5 | 343.7 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| arctan2 | 3 elements | 466.8 | 213.7 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 9,100.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,600.0 | 2.19× faster |
| right shift | 3 elements | 421.7 | 191.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| var | 3 elements | 11,813.5 | 5,366.0 | 2.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,630.0 | 740.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,288.5 | 2,847.9 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,350.0 | 2.21× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,300.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| matmul | 1,024 elements | 1,049.4 | 473.6 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,650.0 | 3,000.0 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,620.0 | 730.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| log | 3 elements | 442.0 | 198.5 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,250.0 | 4,600.0 | 2.23× faster |
| left shift | 3 elements | 438.9 | 196.9 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| concatenate | 3 elements | 739.0 | 330.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,350.0 | 9,100.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,100.0 | 12,100.0 | 2.24× faster |
| atleast 2d | 3 elements | 612.5 | 273.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,550.0 | 4,700.0 | 2.24× faster |
| atleast 2d | 1,024 elements | 609.5 | 271.5 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,200.0 | 12,100.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Array method: astype | 1,024 elements | 965.0 | 428.6 | 2.25× faster |
| isnan | 3 elements | 390.5 | 173.0 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 500.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,350.0 | 2.26× faster |
| square | 1,024 elements | 794.5 | 351.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 12,100.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| signbit | 3 elements | 411.5 | 181.5 | 2.27× faster |
| integer mod | 1,024 elements, int64 | 8,149.2 | 3,588.3 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| isinf | 1,024 elements | 768.5 | 337.5 | 2.28× faster |
| integer power | 3 elements, int64 | 428.8 | 188.3 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 2,500.0 | 2.28× faster |
| rint | 1,024 elements | 806.0 | 353.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| empty like | 1,024 elements | 380.5 | 166.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,350.0 | 11,500.0 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,720.0 | 750.0 | 2.29× faster |
| integer remainder | 1,024 elements, int64 | 8,211.2 | 3,568.3 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 860.0 | 2.30× faster |
| cumprod | 1,024 elements | 5,003.6 | 2,170.6 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,800.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 425.9 | 184.6 | 2.31× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,215.6 | 3,559.1 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 453.5 | 195.9 | 2.31× faster |
| integer less | 1,024 elements, int64 | 827.4 | 357.4 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,650.0 | 11,500.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,450.0 | 11,400.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 444.7 | 191.6 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,750.0 | 8,500.0 | 2.32× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,750.0 | 11,500.0 | 2.33× faster |
| integer greater | 1,024 elements, int64 | 821.3 | 352.9 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| in-place mod | 1,024 elements | 9,100.0 | 3,900.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| integer less equal | 1,024 elements, int64 | 834.2 | 357.2 | 2.34× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,800.0 | 770.0 | 2.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,075.0 | 13,720.0 | 2.34× faster |
| Output reuse: round | 8 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,200.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| isinf | 3 elements | 422.0 | 180.0 | 2.34× faster |
| Output reuse: amax | 512 × 3, float64 | 16,235.0 | 6,920.0 | 2.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,150.0 | 490.0 | 2.35× faster |
| integer remainder | 3 elements, int64 | 447.5 | 190.5 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| integer greater equal | 1,024 elements, int64 | 837.9 | 356.5 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,255.9 | 533.0 | 2.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,296.1 | 548.2 | 2.36× faster |
| hypot | 3 elements | 433.6 | 182.9 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,400.0 | 2.38× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| round.decimals | 3 elements | 2,980.5 | 1,248.5 | 2.39× faster |
| argmax | 1,024 elements | 1,297.5 | 543.5 | 2.39× faster |
| Array method: astype | 3 elements | 359.8 | 150.7 | 2.39× faster |
| integer not equal | 3 elements, int64 | 436.8 | 182.1 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| bitwise and | 3 elements | 432.5 | 180.1 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 456.5 | 190.0 | 2.40× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,610.0 | 670.0 | 2.40× faster |
| nanmin | 1,024 elements, finite/NaN | 3,815.5 | 1,586.0 | 2.41× faster |
| isfinite | 3 elements | 420.0 | 174.5 | 2.41× faster |
| ceil | 3 elements | 404.1 | 167.8 | 2.41× faster |
| minimum | 3 elements | 445.3 | 184.9 | 2.41× faster |
| dot | 1,024 elements | 845.9 | 351.1 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 290.0 | 2.41× faster |
| less equal | 3 elements | 444.2 | 184.0 | 2.41× faster |
| nanmax | 1,024 elements, finite/NaN | 3,841.0 | 1,590.5 | 2.41× faster |
| less | 3 elements | 444.3 | 183.9 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| integer less equal | 3 elements, int64 | 436.7 | 180.3 | 2.42× faster |
| maximum | 3 elements | 445.2 | 183.8 | 2.42× faster |
| floor | 3 elements | 406.8 | 167.6 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 435.0 | 179.1 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 800.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer equal | 3 elements, int64 | 442.7 | 181.4 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,203.9 | 901.2 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,300.0 | 8,300.0 | 2.45× faster |
| integer greater | 3 elements, int64 | 434.6 | 177.3 | 2.45× faster |
| greater | 3 elements | 446.2 | 182.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 473.8 | 193.2 | 2.45× faster |
| integer pow | 1,024 elements, int64 | 2,207.5 | 900.0 | 2.45× faster |
| bincount | 3 elements | 509.0 | 207.0 | 2.46× faster |
| not equal | 3 elements | 421.3 | 171.3 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,490.0 | 605.0 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| logical and | 3 elements | 441.6 | 178.3 | 2.48× faster |
| equal | 3 elements | 444.6 | 179.4 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 620.0 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| integer less | 3 elements, int64 | 444.1 | 178.4 | 2.49× faster |
| greater equal | 3 elements | 445.0 | 178.7 | 2.49× faster |
| bitwise or | 3 elements | 448.6 | 180.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| arcsin | 3 elements | 510.5 | 204.0 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,940.0 | 1,570.0 | 2.51× faster |
| integer negative | 1,024 elements, int64 | 726.9 | 289.3 | 2.51× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 10,600.0 | 2.52× faster |
| interp.unordered | 1,024 elements | 39,272.0 | 15,570.0 | 2.52× faster |
| squeeze | 1 × 16 × 64 | 391.0 | 155.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,900.0 | 10,600.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,650.0 | 10,500.0 | 2.54× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 390.0 | 2.54× faster |
| transpose | 1 × 3 | 404.0 | 159.0 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,750.0 | 2.54× faster |
| column stack | 1,024 elements | 3,661.5 | 1,439.0 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,750.0 | 4,600.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 10,600.0 | 2.56× faster |
| integer equal | 1,024 elements, int64 | 787.4 | 307.8 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 7,500.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.0 | 8,300.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,092.7 | 426.2 | 2.56× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| reshape | 3 elements | 710.0 | 276.5 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.less | 1,024 elements, int64 | 908.5 | 351.6 | 2.58× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 441.5 | 170.5 | 2.59× faster |
| arange | 3 elements | 463.0 | 178.7 | 2.59× faster |
| arccos | 3 elements | 411.7 | 158.7 | 2.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 6,580.0 | 2,530.0 | 2.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,335.9 | 897.9 | 2.60× faster |
| operator.floordiv | 3 elements | 478.2 | 183.6 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,400.0 | 8,200.0 | 2.61× faster |
| nonzero | 3 elements | 582.0 | 223.0 | 2.61× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,100.0 | 1,950.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.0 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,750.0 | 2,580.0 | 2.62× faster |
| result type | 1,024 elements | 217.5 | 83.1 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,350.0 | 4,700.0 | 2.63× faster |
| integer not equal | 1,024 elements, int64 | 817.6 | 311.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 471.8 | 179.2 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 2,600.0 | 2.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 897.0 | 340.3 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 9,900.0 | 2.64× faster |
| count nonzero | 3 elements | 310.0 | 117.5 | 2.64× faster |
| tan | 3 elements | 401.9 | 152.3 | 2.64× faster |
| Array method: copy | 1,024 elements | 509.0 | 192.4 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| Output reuse: amin | 512 × 3, float64 | 16,045.0 | 6,050.0 | 2.65× faster |
| integer operator.subtract | 3 elements, int64 | 486.1 | 183.2 | 2.65× faster |
| shape | 1,024 elements | 233.5 | 88.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| Array method: flatten | 1,024 elements | 545.0 | 205.2 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 9,900.0 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,750.0 | 2.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| shape | 3 elements | 234.0 | 88.0 | 2.66× faster |
| sin | 3 elements | 397.7 | 149.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,100.0 | 9,800.0 | 2.66× faster |
| around.decimals | 3 elements | 3,114.0 | 1,168.5 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| result type | 3 elements | 220.6 | 82.7 | 2.67× faster |
| invert | 3 elements | 395.4 | 148.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,450.0 | 9,900.0 | 2.67× faster |
| bitwise not | 3 elements | 395.5 | 148.0 | 2.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,070.0 | 400.0 | 2.68× faster |
| cos | 3 elements | 399.0 | 148.9 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| squared length | 1,024 elements | 947.0 | 352.6 | 2.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| operator.matmul | 1,024 elements | 1,109.0 | 412.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| integer positive | 3 elements, int64 | 395.2 | 146.7 | 2.69× faster |
| copy | 3 elements | 597.0 | 221.5 | 2.70× faster |
| integer operator.negative | 1,024 elements, int64 | 740.3 | 274.3 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| positive | 3 elements | 398.2 | 147.2 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,400.0 | 3,100.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,150.0 | 1,900.0 | 2.71× faster |
| bitwise invert | 3 elements | 397.4 | 146.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| operator.right shift | 3 elements | 492.4 | 181.2 | 2.72× faster |
| integer operator.greater | 1,024 elements, int64 | 908.9 | 333.8 | 2.72× faster |
| operator.left shift | 3 elements | 511.8 | 187.8 | 2.73× faster |
| logical not | 3 elements | 404.1 | 147.9 | 2.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 925.0 | 338.5 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 7,600.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| unravel index | 3 elements | 946.5 | 345.5 | 2.74× faster |
| integer negative | 3 elements, int64 | 401.4 | 146.4 | 2.74× faster |
| bitwise not | 1,024 elements | 1,062.7 | 386.6 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| integer absolute | 3 elements, int64 | 393.2 | 142.8 | 2.75× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| integer abs | 3 elements, int64 | 399.3 | 144.4 | 2.77× faster |
| sign | 3 elements | 405.6 | 146.5 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 7,500.0 | 2.77× faster |
| concatenate | 1,024 elements | 1,501.0 | 540.5 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| operator.divmod | 3 elements | 1,174.0 | 422.4 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,750.0 | 7,100.0 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| frombuffer.offset | 1,024 elements | 637.0 | 228.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| bitwise invert | 1,024 elements | 1,082.9 | 387.5 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 490.1 | 175.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 6,700.0 | 2.81× faster |
| invert | 1,024 elements | 1,073.2 | 382.4 | 2.81× faster |
| integer maximum | 3 elements, int64 | 436.4 | 155.3 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 480.8 | 169.8 | 2.83× faster |
| Arguments: interp period | 512 elements | 22,705.0 | 8,015.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,670.0 | 940.0 | 2.84× faster |
| integer minimum | 3 elements, int64 | 444.0 | 156.3 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 430.0 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,195.0 | 1,460.0 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 483.3 | 168.2 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,461.5 | 505.5 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 1,900.0 | 2.89× faster |
| transpose | 16 × 64 | 441.5 | 152.5 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 6,600.0 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 496.2 | 170.3 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 380.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 460.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,600.0 | 885.0 | 2.94× faster |
| integer operator.invert | 1,024 elements, int64 | 1,090.6 | 370.7 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 482.8 | 164.1 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: searchsorted right | 512 elements | 1,325.0 | 450.0 | 2.94× faster |
| random.rand | 1,024 elements | 7,400.0 | 2,512.5 | 2.95× faster |
| integer subtract | 1,024 elements, int64 | 1,123.4 | 381.0 | 2.95× faster |
| integer operator.greater equal | 3 elements, int64 | 483.4 | 163.7 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 483.5 | 163.7 | 2.95× faster |
| abs | 3 elements | 411.2 | 139.2 | 2.95× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 483.1 | 163.0 | 2.96× faster |
| absolute | 3 elements | 414.7 | 139.8 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 486.2 | 163.2 | 2.98× faster |
| integer operator.equal | 3 elements, int64 | 487.1 | 162.7 | 2.99× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| integer operator.equal | 1,024 elements, int64 | 874.2 | 289.6 | 3.02× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 235.0 | 3.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,750.0 | 1,900.0 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,300.0 | 3.04× faster |
| negative | 3 elements | 411.2 | 135.2 | 3.04× faster |
| sqrt | 3 elements | 397.8 | 130.7 | 3.04× faster |
| squared distance | 1,024 elements | 2,125.8 | 698.4 | 3.04× faster |
| integer operator.not equal | 1,024 elements, int64 | 879.2 | 288.7 | 3.05× faster |
| copy | 1,024 elements | 910.0 | 298.5 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,455.0 | 800.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 396.4 | 129.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| integer operator.negative | 3 elements, int64 | 424.2 | 137.1 | 3.09× faster |
| 3D vector absolute value | pre-existing rows | 402.4 | 129.9 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,010.0 | 970.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,400.0 | 3.12× faster |
| where | 1,024 elements | 2,177.0 | 695.6 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| argmin | 1,024 elements | 1,340.0 | 427.5 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,750.0 | 3.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 2,100.0 | 3.14× faster |
| integer operator.positive | 3 elements, int64 | 425.0 | 135.2 | 3.14× faster |
| inner | 1,024 elements | 1,358.0 | 432.0 | 3.14× faster |
| integer operator.invert | 3 elements, int64 | 426.1 | 135.5 | 3.14× faster |
| reshape | 1,024 elements | 910.0 | 288.5 | 3.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,620.0 | 510.0 | 3.18× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 735.0 | 230.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,750.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,750.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| random.rand | 3 elements | 679.0 | 212.0 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 7,420.0 | 2,315.0 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,450.0 | 1,700.0 | 3.21× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,200.0 | 5,050.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,650.0 | 3.21× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,060.0 | 330.0 | 3.21× faster |
| array equiv | 3 elements | 1,921.5 | 597.5 | 3.22× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,475.0 | 4,810.0 | 3.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 996.5 | 309.0 | 3.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| indices | 32 × 32 | 5,602.0 | 1,734.5 | 3.23× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,700.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 410.2 | 126.7 | 3.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,270.0 | 2,240.0 | 3.25× faster |
| bool | scalar 1,024 | 310.0 | 95.5 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,328.7 | 2,868.3 | 3.25× faster |
| frombuffer.offset | 3 elements | 636.0 | 195.5 | 3.25× faster |
| operator.divmod | 1,024 elements | 8,645.3 | 2,654.8 | 3.26× faster |
| bool | scalar 3 | 309.5 | 95.0 | 3.26× faster |
| bincount | 1,024 elements | 1,564.0 | 480.0 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,350.0 | 3.26× faster |
| divmod | 1,024 elements | 14,594.0 | 4,475.9 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,990.0 | 610.0 | 3.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,720.0 | 1,140.0 | 3.26× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 7,160.0 | 2,190.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 3D vector unary plus | pre-existing rows | 415.0 | 126.8 | 3.27× faster |
| Array method: all | 1,024 elements | 2,432.1 | 742.5 | 3.28× faster |
| Array method: prod | 3 elements | 854.5 | 260.5 | 3.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.0 | 660.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 2,000.0 | 3.30× faster |
| integer operator.absolute | 3 elements, int64 | 426.6 | 129.2 | 3.30× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,255.9 | 380.1 | 3.30× faster |
| unique: return counts | 512 elements | 14,660.0 | 4,435.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| take | 1,024 elements | 4,727.5 | 1,425.5 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,600.0 | 5,000.0 | 3.32× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.0 | 370.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,720.0 | 1,110.0 | 3.35× faster |
| Arguments: index range | 512 × 3, float64 | 30,295.0 | 9,015.0 | 3.36× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,345.0 | 995.0 | 3.36× faster |
| eye | 32 × 32 | 1,644.0 | 489.0 | 3.36× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,590.0 | 470.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| operator.xor | 3 elements | 523.1 | 153.6 | 3.41× faster |
| meshgrid | two 32-element vectors | 16,861.5 | 4,944.0 | 3.41× faster |
| isclose | 1,024 elements | 19,973.0 | 5,856.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| count nonzero | 1,024 elements | 1,049.5 | 307.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,212.0 | 9,669.2 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,550.0 | 450.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 2,096.0 | 607.0 | 3.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,210.0 | 640.0 | 3.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,400.0 | 3.45× faster |
| Array method: min | 3 elements | 655.5 | 189.5 | 3.46× faster |
| linspace: endpoint=False | 512 samples | 5,680.0 | 1,640.0 | 3.46× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,470.0 | 710.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,461.0 | 706.5 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,100.0 | 3.49× faster |
| linspace: dtype=bool | 512 samples | 8,105.0 | 2,320.0 | 3.49× faster |
| integer floor divide | 1,024 elements, int64 | 8,153.7 | 2,333.6 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,350.0 | 4,100.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 600.0 | 3.50× faster |
| Array method: max | 3 elements | 668.7 | 190.6 | 3.51× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,050.0 | 3,700.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 9,670.0 | 2,740.0 | 3.53× faster |
| array equal | 3 elements | 1,562.0 | 442.5 | 3.53× faster |
| operator.floordiv | 1,024 elements | 8,106.0 | 2,295.1 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.5 | 106.5 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 4,100.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,700.0 | 3.54× faster |
| random.uniform | 1,024 elements | 9,192.0 | 2,596.0 | 3.54× faster |
| divmod | 3 elements | 1,142.9 | 322.7 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,550.0 | 4,100.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| Arguments: index range | 8 × 3, float64 | 2,425.0 | 680.0 | 3.57× faster |
| Array protocol: iter | 1,024 int64 elements | 33,336.0 | 9,335.5 | 3.57× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| fromiter | 1,024 elements | 18,286.0 | 5,103.5 | 3.58× faster |
| moveaxis | 16 × 64 | 2,500.5 | 697.0 | 3.59× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,580.0 | 440.0 | 3.59× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 440.0 | 3.59× faster |
| Array method: sum | 1,024 elements | 945.9 | 262.9 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,920.0 | 810.0 | 3.60× faster |
| column stack | 3 elements | 2,277.5 | 631.0 | 3.61× faster |
| linspace: retstep=True | 512 samples | 6,545.0 | 1,810.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 966.7 | 267.3 | 3.62× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,220.0 | 890.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,050.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,700.0 | 3.62× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 505.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,105.0 | 580.0 | 3.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 220.0 | 3.64× faster |
| ptp | 1,024 elements | 2,990.5 | 821.5 | 3.64× faster |
| diag | 3 elements | 1,282.5 | 352.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,845.0 | 780.0 | 3.65× faster |
| linspace: dtype=int64 | 512 samples | 8,940.0 | 2,450.0 | 3.65× faster |
| fliplr | 1,024 elements | 427.0 | 117.0 | 3.65× faster |
| vstack | 1,024 elements | 3,538.0 | 968.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,200.0 | 3.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,680.0 | 730.0 | 3.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,445.0 | 1,210.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| flatnonzero | 3 elements | 1,134.5 | 306.5 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,485.0 | 2,830.0 | 3.70× faster |
| integer add | 1,024 elements, int64 | 1,161.2 | 312.8 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,450.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,450.0 | 3.72× faster |
| 2D vector negation | pre-existing rows | 425.9 | 114.3 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 973.9 | 261.3 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 968.8 | 259.9 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,011.9 | 271.1 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| diag | 32 elements | 1,758.5 | 468.5 | 3.75× faster |
| 3D vector negation | pre-existing rows | 426.9 | 113.6 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 982.6 | 261.4 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 960.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 987.6 | 262.3 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 4,100.0 | 3.77× faster |
| ix  | 1,024 elements | 2,152.7 | 569.9 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,009.6 | 266.7 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,650.0 | 700.0 | 3.79× faster |
| diff | 3 elements | 2,200.5 | 581.0 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 966.1 | 255.0 | 3.79× faster |
| cumsum | 1,024 elements | 4,068.0 | 1,073.5 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,715.0 | 2,560.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,014.1 | 266.7 | 3.80× faster |
| bitwise xor | 3 elements | 688.3 | 180.8 | 3.81× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| identity | 2 × 2 | 1,728.0 | 453.5 | 3.81× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| trace | 32 × 32 | 1,316.5 | 345.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 4,000.0 | 3.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,795.0 | 1,250.0 | 3.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,800.0 | 990.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.0 | 4,100.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,016.2 | 264.3 | 3.84× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,300.0 | 3.86× faster |
| clip | 1,024 elements | 2,819.6 | 729.3 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| Array protocol: iter | 3 int64 elements | 616.0 | 159.2 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,280.0 | 330.0 | 3.88× faster |
| eye | 2 × 2 | 1,442.0 | 371.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| unique: return index | 512 elements | 16,685.0 | 4,295.0 | 3.88× faster |
| allclose | 1,024 elements | 22,150.0 | 5,697.0 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,040.2 | 266.8 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 996.9 | 255.6 | 3.90× faster |
| ix  | 3 elements | 2,154.5 | 551.4 | 3.91× faster |
| intp | scalar 1,024 | 367.5 | 94.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,034.4 | 264.4 | 3.91× faster |
| array equiv | 1,024 elements | 2,935.0 | 750.0 | 3.91× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,740.0 | 700.0 | 3.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,840.0 | 470.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 1,800.0 | 3.92× faster |
| int64 | scalar 1,024 | 368.5 | 94.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,550.0 | 3,200.0 | 3.92× faster |
| intp | scalar 3 | 365.0 | 93.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,068.5 | 271.8 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 980.6 | 249.4 | 3.93× faster |
| Array method: any | 3 elements | 2,236.0 | 567.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| int64 | scalar 3 | 365.0 | 92.5 | 3.95× faster |
| identity | 32 × 32 | 2,233.5 | 566.0 | 3.95× faster |
| integer operator.add | 1,024 elements, int64 | 1,227.1 | 309.2 | 3.97× faster |
| amin | 1,024 elements | 1,608.9 | 404.2 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 650.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 200.0 | 4.00× faster |
| fliplr | 3 elements | 468.5 | 117.0 | 4.00× faster |
| determinant | 32 × 32 | 11,065.5 | 2,762.5 | 4.01× faster |
| stack | 1,024 elements | 3,370.3 | 840.3 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,076.9 | 268.4 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,820.0 | 1,200.0 | 4.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 754.6 | 186.5 | 4.05× faster |
| distance | 1,024 elements | 2,918.4 | 720.8 | 4.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 200.0 | 4.05× faster |
| positive | 1,024 elements | 877.3 | 216.2 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,400.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,200.0 | 4.06× faster |
| amax | 1,024 elements | 1,568.4 | 386.0 | 4.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,480.0 | 3,315.0 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,600.0 | 5,800.0 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 758.0 | 186.2 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| isneginf | 1,024 elements | 2,668.0 | 652.5 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 753.5 | 184.1 | 4.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,140.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,750.0 | 3,100.0 | 4.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 879.2 | 213.7 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| Arguments: searchsorted right | 8 elements | 1,195.0 | 290.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,500.0 | 5,700.0 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.0 | 3,200.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,700.0 | 410.0 | 4.15× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,260.0 | 785.0 | 4.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,370.0 | 570.0 | 4.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 759.4 | 182.6 | 4.16× faster |
| linalg.det | 32 × 32 | 11,543.0 | 2,772.2 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: take clip | 8 × 3, float64 | 1,295.0 | 310.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,350.0 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,000.0 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 795.3 | 189.2 | 4.20× faster |
| trace | 1 × 3 | 1,286.5 | 306.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| array equal | 1,024 elements | 2,540.0 | 601.5 | 4.22× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| take | 3 elements | 1,142.0 | 268.5 | 4.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,890.0 | 910.0 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 793.9 | 185.5 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 766.8 | 179.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 3,500.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,375.0 | 320.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| broadcast arrays | 1,024 elements | 1,453.5 | 336.5 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 787.2 | 181.9 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 773.6 | 177.7 | 4.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,350.0 | 310.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 790.8 | 180.9 | 4.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 802.3 | 183.4 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 825.7 | 188.7 | 4.38× faster |
| Array protocol: contains | 1,024 int64 elements | 2,411.2 | 548.9 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 769.7 | 174.6 | 4.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,200.0 | 4.41× faster |
| rollaxis | 1 × 3 | 818.0 | 185.5 | 4.41× faster |
| rad2deg | 1,024 elements | 2,072.9 | 469.7 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,900.0 | 430.0 | 4.42× faster |
| cross | 1,024 × 3 | 26,729.5 | 6,048.5 | 4.42× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 789.3 | 178.4 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| degrees | 1,024 elements | 2,097.3 | 473.0 | 4.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,880.0 | 2,220.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,150.0 | 3,400.0 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,950.0 | 3,350.0 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,430.0 | 320.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,950.0 | 4,900.0 | 4.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,110.0 | 1,810.0 | 4.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 3,300.0 | 4.48× faster |
| integer positive | 1,024 elements, int64 | 948.6 | 211.2 | 4.49× faster |
| Output reuse: stack | 8 × 3, float64 | 3,010.0 | 670.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,520.0 | 560.0 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 761.6 | 169.2 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,745.0 | 1,710.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| integer divide | 3 elements, int64 | 1,017.3 | 224.4 | 4.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 1,200.0 | 4.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,240.0 | 1,590.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| integer true divide | 3 elements, int64 | 1,006.9 | 219.8 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 798.2 | 174.2 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| isposinf | 1,024 elements | 3,293.5 | 718.5 | 4.58× faster |
| diff | 1,024 elements | 3,080.5 | 672.0 | 4.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,600.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,900.0 | 4.59× faster |
| outer | 1,024 elements | 16,860.0 | 3,666.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,600.0 | 4.61× faster |
| full like | 3 elements | 1,180.0 | 256.0 | 4.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,800.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,500.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,500.0 | 4.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 620.0 | 4.63× faster |
| full | 3 elements | 908.0 | 196.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 2,800.0 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,500.0 | 4.64× faster |
| searchsorted | 1,024 elements | 15,944.5 | 3,423.5 | 4.66× faster |
| rollaxis | 16 × 64 | 843.5 | 181.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| expand dims | 1,024 elements | 1,576.5 | 337.5 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 650.0 | 4.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,065.0 | 440.0 | 4.69× faster |
| all | 1,024 elements | 3,317.9 | 706.5 | 4.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 2,700.0 | 4.70× faster |
| Output reuse: mean | 512 × 3, float64 | 10,655.0 | 2,265.0 | 4.70× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,930.0 | 410.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| broadcast arrays | 3 elements | 1,586.0 | 336.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,520.0 | 1,590.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 800.0 | 4.75× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| broadcast to | 1,024 elements | 2,429.5 | 509.0 | 4.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 4,600.0 | 4.78× faster |
| prod | 1,024 elements | 2,581.5 | 539.5 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,085.0 | 435.0 | 4.79× faster |
| stack | 3 elements | 2,551.5 | 532.1 | 4.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,610.0 | 750.0 | 4.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,200.0 | 1,700.0 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 850.0 | 4.82× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,545.0 | 320.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| vecdot | 3 elements | 952.5 | 197.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| expand dims | 3 elements | 1,565.5 | 322.0 | 4.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,880.0 | 1,615.0 | 4.88× faster |
| interp.unordered | 3 elements | 1,033.0 | 211.5 | 4.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 655.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,350.0 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,900.0 | 4.90× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 550.0 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,500.0 | 4.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: std | 512 × 3, float64 | 30,155.0 | 6,130.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: var correction | 512 × 3, float64 | 29,125.0 | 5,910.0 | 4.93× faster |
| broadcast shapes | 1,024 elements | 1,412.0 | 286.5 | 4.93× faster |
| integer operator.positive | 1,024 elements, int64 | 979.3 | 198.4 | 4.94× faster |
| around | 1,024 elements | 1,871.0 | 379.0 | 4.94× faster |
| broadcast shapes | 3 elements | 1,385.0 | 280.5 | 4.94× faster |
| interp | 3 elements | 1,074.0 | 217.5 | 4.94× faster |
| flatnonzero | 1,024 elements | 5,052.0 | 1,019.5 | 4.96× faster |
| Output reuse: var | 512 × 3, float64 | 29,790.0 | 6,010.0 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,050.0 | 210.0 | 5.00× faster |
| full | 1,024 elements | 1,210.0 | 241.0 | 5.02× faster |
| full like | 1,024 elements | 1,521.0 | 302.5 | 5.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,570.0 | 710.0 | 5.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.0 | 680.0 | 5.03× faster |
| ravel multi index | 3 elements | 1,403.5 | 279.0 | 5.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,650.0 | 4,300.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,350.0 | 5.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,750.0 | 4,300.0 | 5.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,080.0 | 410.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,650.0 | 1,900.0 | 5.08× faster |
| nonzero | 1,024 elements | 4,772.0 | 937.0 | 5.09× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,570.0 | 1,875.0 | 5.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 1,900.0 | 5.11× faster |
| matmul | 3 elements | 913.5 | 178.9 | 5.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,760.0 | 540.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,400.0 | 5.11× faster |
| Arguments: std correction | 512 × 3, float64 | 30,080.0 | 5,860.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,820.0 | 5,970.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,840.0 | 5,755.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,200.0 | 5.19× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,335.0 | 4,300.0 | 5.19× faster |
| where | 3 elements | 934.9 | 179.9 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,000.0 | 2,100.0 | 5.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 1,400.0 | 5.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 200.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,715.0 | 5,810.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 33,613.5 | 6,302.4 | 5.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,800.0 | 5.36× faster |
| Output reuse: prod | 512 × 3, float64 | 6,680.0 | 1,245.0 | 5.37× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,765.0 | 5,900.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,065.7 | 197.8 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 1,000.0 | 5.40× faster |
| integer operator.matmul | 3 elements, int64 | 949.9 | 175.7 | 5.41× faster |
| hypot | 1,024 elements | 5,398.2 | 996.3 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,525.0 | 650.0 | 5.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,450.0 | 820.0 | 5.43× faster |
| argmax | 3 elements | 1,049.5 | 193.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 2,800.0 | 5.46× faster |
| hstack | 1,024 elements | 2,396.3 | 438.4 | 5.47× faster |
| fabs | 1,024 elements | 2,573.5 | 469.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,520.0 | 820.0 | 5.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,250.0 | 5.52× faster |
| round | 1,024 elements | 1,661.5 | 299.1 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: unique equal nan | 512 elements | 14,810.0 | 2,630.0 | 5.63× faster |
| searchsorted | 3 elements | 1,183.5 | 210.0 | 5.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,455.0 | 790.0 | 5.64× faster |
| argmin | 3 elements | 1,080.0 | 191.5 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,700.0 | 5.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,600.0 | 2,220.0 | 5.68× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 2,800.0 | 5.68× faster |
| interp | 1,024 elements | 7,992.0 | 1,405.5 | 5.69× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,655.0 | 2,225.0 | 5.69× faster |
| 2D vector cross product | pre-existing rows | 465.0 | 81.5 | 5.71× faster |
| right shift | 1,024 elements | 1,895.7 | 331.7 | 5.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,150.0 | 2,300.0 | 5.72× faster |
| argsort | 3 elements, non-monotonic | 1,330.5 | 232.0 | 5.73× faster |
| repeat | 1,024 elements | 6,847.5 | 1,192.0 | 5.74× faster |
| left shift | 1,024 elements | 1,645.2 | 286.1 | 5.75× faster |
| repeat | 3 elements | 1,152.0 | 200.0 | 5.76× faster |
| Array method: sum | 3 elements | 636.3 | 110.4 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,960.0 | 510.0 | 5.80× faster |
| Arguments: take clip | 512 × 3, float64 | 6,750.0 | 1,160.0 | 5.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,705.0 | 12,820.0 | 5.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,885.0 | 1,180.0 | 5.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,610.0 | 12,950.0 | 5.84× faster |
| sum | 1,024 elements | 1,713.6 | 292.9 | 5.85× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,020.0 | 3,060.0 | 5.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,550.0 | 2,800.0 | 5.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,470.0 | 750.0 | 5.96× faster |
| random.randint | 1,024 elements | 12,790.0 | 2,132.5 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 950.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 260.0 | 6.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,746.5 | 4,223.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| deg2rad | 1,024 elements | 2,082.5 | 334.9 | 6.22× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,235.0 | 520.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,900.0 | 6.24× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,910.0 | 3,190.0 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 1,600.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,000.0 | 1,600.0 | 6.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 1,240.0 | 6.25× faster |
| around | 3 elements | 1,285.0 | 205.5 | 6.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,045.0 | 10,690.0 | 6.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| radians | 1,024 elements | 2,051.1 | 326.3 | 6.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,319.0 | 3,550.0 | 6.29× faster |
| split | 1,024 elements | 8,198.5 | 1,302.5 | 6.29× faster |
| array split | 1,024 elements | 7,361.5 | 1,163.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| zeros like: dtype=float | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| broadcast to | 3 elements | 3,002.0 | 471.5 | 6.37× faster |
| Output reuse: stack | 512 × 3, float64 | 8,980.0 | 1,410.0 | 6.37× faster |
| array | 1,024 elements | 35,512.5 | 5,574.2 | 6.37× faster |
| zeros like: dtype=int | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,050.0 | 3,140.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,600.0 | 6.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,800.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 1,500.0 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,925.0 | 10,790.0 | 6.48× faster |
| operator.left shift | 1,024 elements | 1,744.3 | 267.5 | 6.52× faster |
| zeros like: dtype=float | 512 elements | 1,435.0 | 220.0 | 6.52× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| ravel multi index | 1,024 elements | 6,734.0 | 1,028.5 | 6.55× faster |
| operator.right shift | 1,024 elements | 2,149.3 | 328.2 | 6.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,400.0 | 3,100.0 | 6.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,800.0 | 6.61× faster |
| array split | 3 elements | 6,513.0 | 981.5 | 6.64× faster |
| Array method: all | 3 elements | 1,269.2 | 190.1 | 6.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,700.0 | 6.70× faster |
| Output reuse: amin | 8 × 3, float64 | 2,280.0 | 340.0 | 6.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,295.0 | 340.0 | 6.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,320.0 | 490.0 | 6.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,100.0 | 3,700.0 | 6.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,600.0 | 970.0 | 6.80× faster |
| split | 3 elements | 7,292.0 | 1,069.0 | 6.82× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 900.0 | 6.82× faster |
| operator.matmul | 3 elements | 984.5 | 144.0 | 6.84× faster |
| zeros like: dtype=int | 512 elements | 1,510.0 | 220.0 | 6.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,910.0 | 1,150.0 | 6.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,900.0 | 2,600.0 | 6.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,400.0 | 3,100.0 | 6.90× faster |
| Array method: any | 1,024 elements | 5,197.0 | 750.0 | 6.93× faster |
| ones | 1,024 elements | 1,291.2 | 185.1 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| interp.periodic | 3 elements | 13,512.5 | 1,930.0 | 7.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,040.0 | 990.0 | 7.11× faster |
| argwhere | 1,024 elements | 7,295.8 | 1,025.4 | 7.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,990.0 | 560.0 | 7.12× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,495.0 | 490.0 | 7.13× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,425.0 | 900.0 | 7.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,265.0 | 4,790.0 | 7.15× faster |
| prod | 3 elements | 1,391.0 | 194.0 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Array method: mean | 1,024 elements | 4,554.5 | 625.5 | 7.28× faster |
| cos | 1,024 elements | 4,350.6 | 591.4 | 7.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,665.0 | 905.0 | 7.36× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,160.0 | 700.0 | 7.37× faster |
| sin | 1,024 elements | 4,304.3 | 582.6 | 7.39× faster |
| meshgrid | two 3-element vectors | 18,900.0 | 2,554.5 | 7.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,115.0 | 690.0 | 7.41× faster |
| Array method: mean | 3 elements | 3,910.5 | 525.5 | 7.44× faster |
| std | 1,024 elements | 14,232.0 | 1,911.5 | 7.45× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,410.0 | 860.0 | 7.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 550.0 | 7.45× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,700.0 | 3,700.0 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| round | 3 elements | 1,109.1 | 147.3 | 7.53× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,250.0 | 7.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,290.0 | 42,105.0 | 7.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,405.0 | 450.0 | 7.57× faster |
| zeros like | 1,024 elements | 1,359.8 | 179.6 | 7.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,550.0 | 600.0 | 7.58× faster |
| ones like | 1,024 elements | 1,774.0 | 233.5 | 7.60× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,660.0 | 350.0 | 7.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,980.0 | 260.0 | 7.62× faster |
| nansum | 1,024 elements, finite/NaN | 10,281.0 | 1,348.0 | 7.63× faster |
| Output reuse: sum | 8 × 3, float64 | 2,060.0 | 270.0 | 7.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 260.0 | 7.69× faster |
| mean | 1,024 elements | 3,416.0 | 443.5 | 7.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 440.0 | 7.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,945.0 | 250.0 | 7.78× faster |
| Arguments: unique options | 512 elements | 37,175.0 | 4,770.0 | 7.79× faster |
| ones like | 3 elements | 1,438.5 | 184.0 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,420.0 | 180.0 | 7.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,200.0 | 1,900.0 | 8.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,840.0 | 230.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,000.0 | 250.0 | 8.00× faster |
| ones | 3 elements | 975.3 | 121.6 | 8.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,980.0 | 620.0 | 8.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,800.0 | 8.06× faster |
| inner | 3 elements | 1,067.5 | 132.5 | 8.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,800.0 | 3,200.0 | 8.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,265.0 | 280.0 | 8.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,200.0 | 8.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 1,600.0 | 8.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,930.0 | 2,920.0 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| cumsum | 3 elements | 1,507.5 | 183.5 | 8.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,425.0 | 660.0 | 8.22× faster |
| indices | 2 × 2 | 4,879.0 | 593.0 | 8.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,770.0 | 940.0 | 8.27× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,460.0 | 660.0 | 8.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,395.0 | 410.0 | 8.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| Output reuse: all | 8 × 3, float64 | 2,240.0 | 270.0 | 8.30× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 200.0 | 8.35× faster |
| isneginf | 3 elements | 1,469.0 | 174.5 | 8.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,050.0 | 3,200.0 | 8.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: any | 8 × 3, float64 | 2,235.0 | 260.0 | 8.60× faster |
| Arguments: interp period | 8 elements | 11,520.0 | 1,340.0 | 8.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,860.0 | 680.0 | 8.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 200.0 | 8.75× faster |
| zeros like | 3 elements | 1,098.3 | 124.9 | 8.79× faster |
| random.uniform | 3 elements | 2,224.0 | 251.0 | 8.86× faster |
| unique: return index | 8 elements | 5,760.0 | 650.0 | 8.86× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 215.0 | 8.88× faster |
| any | 3 elements | 2,133.0 | 240.0 | 8.89× faster |
| diagflat | 32 elements | 5,184.5 | 582.5 | 8.90× faster |
| outer | 3 elements | 2,262.5 | 253.5 | 8.93× faster |
| clip | 3 elements | 2,112.0 | 235.6 | 8.96× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,980.0 | 220.0 | 9.00× faster |
| ptp | 3 elements | 2,415.0 | 267.5 | 9.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,400.0 | 6,235.0 | 9.21× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,860.0 | 630.0 | 9.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,240.0 | 6,150.0 | 9.31× faster |
| dot | 3 elements | 759.3 | 81.4 | 9.33× faster |
| hstack | 3 elements | 1,784.2 | 190.9 | 9.35× faster |
| linspace | 1,024 elements | 6,622.5 | 707.0 | 9.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 500.0 | 9.40× faster |
| 3D vector dot product | pre-existing rows | 752.3 | 79.6 | 9.45× faster |
| 2D vector dot product | pre-existing rows | 752.0 | 79.2 | 9.49× faster |
| amax | 3 elements | 1,289.3 | 134.7 | 9.57× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,625.0 | 6,420.0 | 9.60× faster |
| amin | 3 elements | 1,293.0 | 134.3 | 9.63× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,510.0 | 6,330.0 | 9.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,300.0 | 6,170.0 | 9.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 500.0 | 9.80× faster |
| linspace: dtype=int64 | 8 samples | 7,190.0 | 730.0 | 9.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,220.0 | 6,190.0 | 9.89× faster |
| tile | 1,024 elements | 3,662.5 | 370.0 | 9.90× faster |
| diagflat | 3 elements | 4,583.0 | 461.5 | 9.93× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,710.0 | 6,110.0 | 9.94× faster |
| Output reuse: take | 512 × 3, float64 | 6,310.0 | 630.0 | 10.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,880.0 | 485.0 | 10.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| sum | 3 elements | 1,386.3 | 134.7 | 10.29× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 2,500.0 | 10.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,700.0 | 10.41× faster |
| cumprod | 3 elements | 1,473.6 | 141.4 | 10.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,190.0 | 210.0 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,880.0 | 180.0 | 10.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,005.0 | 5,745.0 | 10.44× faster |
| Output reuse: all | 512 × 3, float64 | 9,540.0 | 910.0 | 10.48× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,315.0 | 220.0 | 10.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,000.0 | 2,090.0 | 10.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 350.0 | 10.57× faster |
| tan | 1,024 elements | 6,684.5 | 631.9 | 10.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,730.0 | 540.0 | 10.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,600.0 | 10.62× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,600.0 | 2,500.0 | 10.64× faster |
| arccos | 1,024 elements | 6,706.7 | 629.9 | 10.65× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,345.0 | 2,000.0 | 10.67× faster |
| linspace: dtype=float64 | 8 samples | 6,205.0 | 580.0 | 10.70× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,480.0 | 690.0 | 10.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,600.0 | 10.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,630.0 | 1,980.0 | 10.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,200.0 | 2,300.0 | 10.96× faster |
| 3D vector squared length | pre-existing rows | 777.0 | 69.7 | 11.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 300.0 | 11.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,850.0 | 11.24× faster |
| isposinf | 3 elements | 1,983.5 | 176.0 | 11.27× faster |
| unique: axis=0, return counts | 512 × 2 | 233,470.0 | 20,530.0 | 11.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,500.0 | 11.40× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,290.0 | 550.0 | 11.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,700.0 | 11.51× faster |
| squared length | 3 elements | 854.6 | 73.4 | 11.64× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,000.0 | 2,400.0 | 11.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,670.0 | 400.0 | 11.68× faster |
| linspace: dtype=bool | 8 samples | 6,805.0 | 570.0 | 11.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,670.0 | 1,560.0 | 11.97× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,685.0 | 390.0 | 12.01× faster |
| 2D vector squared length | pre-existing rows | 816.4 | 67.6 | 12.08× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,790.0 | 230.0 | 12.13× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,525.0 | 290.0 | 12.16× faster |
| nansum | 3 elements, finite/NaN | 4,437.5 | 365.0 | 12.16× faster |
| unique: axis=0, return index | 512 × 2 | 252,510.0 | 20,335.0 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,150.0 | 12.52× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,650.0 | 290.0 | 12.59× faster |
| mean | 3 elements | 2,902.0 | 229.0 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 272,420.0 | 20,960.0 | 13.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 1,000.0 | 13.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,490.0 | 560.0 | 13.38× faster |
| unravel index | 1,024 elements | 16,112.5 | 1,194.5 | 13.49× faster |
| linspace: endpoint=False | 8 samples | 5,035.0 | 370.0 | 13.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 950.0 | 13.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,700.0 | 1,800.0 | 13.72× faster |
| random.seed | seed value | 1,434.0 | 104.5 | 13.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 1,100.0 | 14.00× faster |
| linspace: retstep=True | 8 samples | 5,770.0 | 410.0 | 14.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,210.0 | 4,200.0 | 14.57× faster |
| any | 1,024 elements | 3,528.5 | 239.5 | 14.73× faster |
| all | 3 elements | 2,055.4 | 139.0 | 14.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 1,000.0 | 14.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,460.0 | 3,990.0 | 14.90× faster |
| tile | 3 elements | 3,029.0 | 199.5 | 15.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,930.0 | 4,010.0 | 15.19× faster |
| distance | 3 elements | 2,134.8 | 134.7 | 15.85× faster |
| 2D vector distance | pre-existing rows | 2,097.4 | 131.9 | 15.90× faster |
| squared distance | 3 elements | 1,464.9 | 91.0 | 16.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,900.0 | 3,840.0 | 16.12× faster |
| linalg.det | 3 × 3 | 2,968.9 | 183.9 | 16.14× faster |
| determinant | 3 × 3 | 2,987.6 | 184.3 | 16.21× faster |
| 3D vector distance | pre-existing rows | 2,177.9 | 133.3 | 16.34× faster |
| linalg.norm | 3 elements | 1,456.6 | 89.1 | 16.35× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,140.0 | 190.0 | 16.53× faster |
| 3D vector length (norm) | pre-existing rows | 1,475.6 | 88.9 | 16.60× faster |
| 3D vector squared distance | pre-existing rows | 1,443.8 | 86.6 | 16.67× faster |
| 2D vector length (norm) | pre-existing rows | 1,472.0 | 88.2 | 16.69× faster |
| roll | 1,024 elements | 8,692.0 | 519.5 | 16.73× faster |
| argwhere | 3 elements | 2,500.2 | 148.2 | 16.87× faster |
| 2D vector squared distance | pre-existing rows | 1,438.9 | 84.4 | 17.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| Output reuse: mean | 8 × 3, float64 | 4,745.0 | 270.0 | 17.57× faster |
| random.randint | 3 elements | 5,149.0 | 292.5 | 17.60× faster |
| Output reuse: std | 8 × 3, float64 | 11,285.0 | 640.0 | 17.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,610.0 | 990.0 | 17.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| Output reuse: var | 8 × 3, float64 | 10,870.0 | 590.0 | 18.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,975.0 | 270.0 | 18.43× faster |
| Output reuse: any | 512 × 3, float64 | 9,425.0 | 510.0 | 18.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,890.0 | 210.0 | 18.52× faster |
| nanmin | 3 elements, finite/NaN | 3,338.5 | 178.0 | 18.76× faster |
| nanmax | 3 elements, finite/NaN | 3,389.0 | 179.5 | 18.88× faster |
| normalize | 3 elements | 2,488.6 | 131.0 | 19.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,415.0 | 3,830.0 | 19.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 750.0 | 19.73× faster |
| unique: return counts | 8 elements | 10,900.0 | 550.0 | 19.82× faster |
| 2D vector normalization | pre-existing rows | 2,456.2 | 123.5 | 19.89× faster |
| roll | 3 elements | 7,476.5 | 373.0 | 20.04× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,825.0 | 240.0 | 20.10× faster |
| 3D vector normalization | pre-existing rows | 2,527.7 | 124.5 | 20.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,935.0 | 2,840.0 | 20.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,435.0 | 3,910.0 | 21.34× faster |
| linspace | 3 elements | 5,252.3 | 245.5 | 21.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,350.0 | 2,550.0 | 22.10× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,300.0 | 600.0 | 22.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,150.0 | 2,525.0 | 22.24× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,400.0 | 600.0 | 22.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,035.0 | 270.0 | 22.35× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,055.0 | 3,375.0 | 22.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,440.0 | 890.0 | 22.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,415.0 | 3,580.0 | 23.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,715.0 | 2,450.0 | 23.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,520.0 | 480.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,600.0 | 600.0 | 24.33× faster |
| Arguments: unique equal nan | 8 elements | 10,960.0 | 450.0 | 24.36× faster |
| Arguments: unique options | 8 elements | 20,020.0 | 810.0 | 24.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 500.0 | 24.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,125.0 | 480.0 | 25.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: var correction | 8 × 3, float64 | 11,355.0 | 440.0 | 25.81× faster |
| Arguments: std correction | 8 × 3, float64 | 12,005.0 | 460.0 | 26.10× faster |
| Array protocol: contains | 3 int64 elements | 1,807.3 | 68.4 | 26.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,965.0 | 420.0 | 28.49× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,070.0 | 410.0 | 29.44× faster |
| unique | 3 elements | 7,800.0 | 259.1 | 30.10× faster |
| isclose | 3 elements | 15,571.5 | 426.5 | 36.51× faster |
| std | 3 elements | 12,481.5 | 330.5 | 37.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,430.0 | 980.0 | 46.36× faster |
| unique: axis=0, return index | 8 × 2 | 35,965.0 | 650.0 | 55.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,520.0 | 930.0 | 57.55× faster |
| unique: axis=0, return counts | 8 × 2 | 41,760.0 | 660.0 | 63.27× faster |
| allclose | 3 elements | 17,670.5 | 265.0 | 66.68× faster |
| cross | 3 elements | 17,670.5 | 134.1 | 131.77× faster |
| 3D vector cross product | pre-existing rows | 17,548.0 | 130.7 | 134.26× faster |
| Array protocol: repr | 3 int64 elements | 22,472.0 | 108.8 | 206.54× faster |
| coplanar | 4 points | 24,417.5 | 71.0 | 343.91× faster |
| coplanar | 1,024 points | 1,544,789.0 | 2,141.0 | 721.53× faster |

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
