# nvarray full benchmark (amd64, windows)

**2026-12-16 04:10 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 8 × 3, float64 | 400.0 | 545.0 | 1.36× slower |
| Output reuse: sign **NumPy wins** | 8 × 3, float64 | 420.0 | 460.0 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 96.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 94.0 | 96.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 94.0 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 255.5 | 256.9 | 1.01× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 52.6 | 52.3 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.1 | 52.6 | 1.01× faster |
| Output reuse: tan | 512 × 3, float64 | 6,420.0 | 6,280.0 | 1.02× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 410.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 100.2 | 95.6 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,305.0 | 9,745.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,030.0 | 25,420.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,260.0 | 7,680.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,595.0 | 7,060.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,225.0 | 25,160.0 | 1.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,320.0 | 18,705.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,230.0 | 8,490.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,310.0 | 12,190.0 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,140.0 | 8,370.0 | 1.09× faster |
| sinh | 1,024 elements | 8,604.5 | 7,861.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,879.5 | 74,143.5 | 1.10× faster |
| log2 | 1,024 elements | 9,049.5 | 8,153.5 | 1.11× faster |
| expm1 | 1,024 elements | 6,343.0 | 5,702.0 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,515.0 | 11,240.0 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 760.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,702.0 | 5,969.0 | 1.12× faster |
| log10 | 1,024 elements | 6,012.5 | 5,350.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,950.0 | 63,047.0 | 1.13× faster |
| arcsinh | 1,024 elements | 18,494.0 | 16,373.5 | 1.13× faster |
| log | 1,024 elements | 5,663.5 | 5,011.0 | 1.13× faster |
| log1p | 1,024 elements | 7,770.5 | 6,835.5 | 1.14× faster |
| sin out | 512 elements | 2,950.0 | 2,580.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,965.0 | 6,960.0 | 1.14× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,920.0 | 8,655.0 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,000.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 339.1 | 293.4 | 1.16× faster |
| Array method: tolist | 3 elements | 143.2 | 123.1 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,154.5 | 14,705.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,705.0 | 2,309.1 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 206.5 | 175.5 | 1.18× faster |
| Output reuse: square | 8 × 3, float64 | 415.0 | 350.0 | 1.19× faster |
| Output reuse: log | 512 × 3, float64 | 8,590.0 | 7,180.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 52,255.5 | 43,620.5 | 1.20× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| exp | 1,024 elements | 5,802.0 | 4,803.0 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,350.0 | 54,777.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 700.0 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,635.0 | 3,780.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 248.5 | 201.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 218.4 | 177.0 | 1.23× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 340.0 | 1.24× faster |
| Array method: transpose | 3 elements | 246.0 | 198.5 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| arctan | 1,024 elements | 6,065.0 | 4,783.5 | 1.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 330.0 | 1.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 330.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,270.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,130.0 | 11,060.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,195.0 | 11,110.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 125.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,750.0 | 2,900.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 162.0 | 125.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,900.0 | 1.32× faster |
| trunc | 1,024 elements | 763.5 | 577.5 | 1.32× faster |
| fmax | 1,024 elements | 843.0 | 635.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 4,980.0 | 3,680.0 | 1.35× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,540.0 | 1,130.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 880.0 | 1.38× faster |
| maximum | 1,024 elements | 790.9 | 573.8 | 1.38× faster |
| Array method: reshape | 3 elements | 217.6 | 157.6 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| minimum | 1,024 elements | 797.3 | 572.7 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| float64 | scalar 3 | 131.5 | 93.5 | 1.41× faster |
| fmin | 1,024 elements | 898.5 | 636.0 | 1.41× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,305.0 | 1,630.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,368.6 | 2,372.1 | 1.42× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| float64 | scalar 1,024 | 131.5 | 92.5 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 720.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 3,100.0 | 1.44× faster |
| Output reuse: floor | 512 × 3, float64 | 1,040.0 | 720.0 | 1.44× faster |
| isnan | 1,024 elements | 637.5 | 439.5 | 1.45× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,210.0 | 2,885.0 | 1.46× faster |
| iterable | 1,024 elements | 126.5 | 86.5 | 1.46× faster |
| divide | 1,024 elements | 993.4 | 679.1 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,000.0 | 1.47× faster |
| logical not | 1,024 elements | 1,176.0 | 801.0 | 1.47× faster |
| iterable | 3 elements | 127.0 | 86.5 | 1.47× faster |
| add | 3 elements | 449.8 | 305.8 | 1.47× faster |
| pow | 3 elements | 460.7 | 312.4 | 1.47× faster |
| fmin.different | 1,024 elements | 863.0 | 583.5 | 1.48× faster |
| true divide | 1,024 elements | 995.8 | 672.4 | 1.48× faster |
| power | 3 elements | 459.7 | 310.4 | 1.48× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,770.0 | 1,865.0 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,700.0 | 1,140.0 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,465.0 | 18,190.0 | 1.51× faster |
| sign | 1,024 elements | 1,691.1 | 1,113.1 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 730.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,200.0 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 675.0 | 440.0 | 1.53× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 580.0 | 1.53× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,740.0 | 1,130.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,900.0 | 1.55× faster |
| sqrt | 1,024 elements | 1,500.6 | 963.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 803.3 | 515.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 275.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| subtract | 3 elements | 404.4 | 257.6 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,505.0 | 4,110.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| atleast 1d | 3 elements | 302.5 | 190.5 | 1.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,295.0 | 815.0 | 1.59× faster |
| multiply | 3 elements | 405.9 | 255.3 | 1.59× faster |
| atleast 1d | 1,024 elements | 303.0 | 190.5 | 1.59× faster |
| negative | 1,024 elements | 674.3 | 423.7 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,440.0 | 900.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,375.0 | 18,900.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.0 | 2,700.0 | 1.61× faster |
| frombuffer.writable | 3 elements | 253.5 | 156.5 | 1.62× faster |
| integer maximum | 1,024 elements, int64 | 833.8 | 514.3 | 1.62× faster |
| isfinite | 1,024 elements | 725.5 | 446.5 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 253.5 | 156.0 | 1.62× faster |
| Array method: ravel | 3 elements | 150.6 | 92.6 | 1.63× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| bitwise xor | 1,024 elements | 1,044.9 | 641.4 | 1.63× faster |
| logical xor | 1,024 elements | 2,074.0 | 1,273.1 | 1.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,600.0 | 1.64× faster |
| where(condition): 1d | 8 elements | 410.0 | 250.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,650.0 | 1.64× faster |
| bitwise and | 1,024 elements | 1,062.2 | 642.3 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| sqrt out | 512 elements | 830.0 | 500.0 | 1.66× faster |
| mod | 3 elements | 445.3 | 268.1 | 1.66× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 1,005.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 890.0 | 1.66× faster |
| Array method: ravel | 1,024 elements | 152.0 | 91.4 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,000.0 | 13,200.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| remainder | 3 elements | 443.6 | 266.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| round.decimals | 1,024 elements | 3,972.5 | 2,359.5 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,550.0 | 2,100.0 | 1.69× faster |
| ceil | 1,024 elements | 715.7 | 423.2 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| floor | 1,024 elements | 713.6 | 421.6 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 13,700.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,450.0 | 13,200.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,350.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 305.0 | 1.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,280.0 | 750.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| in-place power | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 1,033.9 | 601.7 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,139.9 | 661.5 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 13,100.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,750.0 | 13,700.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,324.9 | 2,493.1 | 1.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| rint | 1,024 elements | 793.0 | 456.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 2,700.0 | 1.74× faster |
| integer absolute | 1,024 elements, int64 | 1,067.3 | 612.3 | 1.74× faster |
| empty | 3 elements | 180.3 | 103.2 | 1.75× faster |
| frombuffer | 3 elements | 271.0 | 155.0 | 1.75× faster |
| around.decimals | 1,024 elements | 4,101.5 | 2,344.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| trunc | 3 elements | 405.0 | 231.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 3,300.0 | 1.76× faster |
| nvarray | 3 elements | 185.7 | 105.6 | 1.76× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 1,010.0 | 1.76× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 380.0 | 1.76× faster |
| frombuffer | 1,024 elements | 269.0 | 152.5 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 2,840.0 | 1,610.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,650.0 | 12,800.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| logical or | 1,024 elements | 1,508.0 | 849.6 | 1.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,063.3 | 598.3 | 1.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 450.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,935.0 | 7,235.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| true divide | 3 elements | 394.6 | 220.4 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,400.0 | 1.79× faster |
| zeros | 3 elements | 191.1 | 106.5 | 1.79× faster |
| divide | 3 elements | 399.4 | 222.5 | 1.80× faster |
| Output reuse: round | 512 × 3, float64 | 1,580.0 | 880.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 400.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| copysign | 3 elements | 440.0 | 244.0 | 1.80× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 465.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| flip | 3 elements | 502.0 | 277.0 | 1.81× faster |
| zeros | 1,024 elements | 332.2 | 183.1 | 1.81× faster |
| flip | 1,024 elements | 504.5 | 278.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,250.0 | 1.82× faster |
| 3D vector addition | pre-existing rows | 452.0 | 247.9 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 3,700.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,660.0 | 1,453.3 | 1.83× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| signbit | 1,024 elements | 659.0 | 358.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,100.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| floor divide | 3 elements | 446.2 | 242.5 | 1.84× faster |
| logical and | 1,024 elements | 1,623.6 | 882.1 | 1.84× faster |
| interp.periodic | 1,024 elements | 49,448.5 | 26,853.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 2,850.0 | 1.84× faster |
| fabs | 3 elements | 395.0 | 214.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,250.0 | 1.85× faster |
| ndim | 3 elements | 206.0 | 111.5 | 1.85× faster |
| ndim | 1,024 elements | 206.0 | 111.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| abs | 1,024 elements | 727.9 | 393.4 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,678.6 | 1,446.9 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,224.0 | 3,891.3 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 453.0 | 243.6 | 1.86× faster |
| fmax | 3 elements | 451.5 | 242.0 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 485.9 | 260.4 | 1.87× faster |
| fmin | 3 elements | 487.0 | 260.5 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,565.8 | 835.2 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,141.5 | 1,138.4 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,147.0 | 1,141.3 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.0 | 3,000.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 450.7 | 239.2 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,200.0 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 484.1 | 256.5 | 1.89× faster |
| size | 1,024 elements | 243.5 | 129.0 | 1.89× faster |
| empty like | 3 elements | 332.5 | 176.0 | 1.89× faster |
| operator.xor | 1,024 elements | 1,246.0 | 658.2 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,715.0 | 1,432.3 | 1.90× faster |
| size | 3 elements | 246.5 | 129.5 | 1.90× faster |
| not equal | 1,024 elements | 675.1 | 354.5 | 1.90× faster |
| absolute | 1,024 elements | 741.5 | 389.2 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,150.0 | 1.91× faster |
| var | 1,024 elements | 12,124.0 | 6,346.5 | 1.91× faster |
| add | 1,024 elements | 758.1 | 396.2 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.0 | 12,350.0 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 8,084.7 | 4,212.4 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 7,987.1 | 4,156.3 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,983.5 | 4,154.2 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,600.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 265.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 530.0 | 1.92× faster |
| Array method: min | 1,024 elements | 948.6 | 492.9 | 1.92× faster |
| diagonal | 32 × 32 | 709.0 | 368.0 | 1.93× faster |
| square | 3 elements | 392.5 | 203.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,850.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 11,600.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 465.0 | 240.0 | 1.94× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,720.0 | 7,080.0 | 1.94× faster |
| isscalar | 3 elements | 630.5 | 325.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,995.0 | 11,820.0 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,600.0 | 11,600.0 | 1.95× faster |
| Output reuse: rint | 512 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 12,100.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,650.0 | 11,600.0 | 1.95× faster |
| isscalar | 1,024 elements | 629.5 | 322.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.0 | 11,850.0 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,000.0 | 1.97× faster |
| diagonal | 1 × 3 | 710.5 | 360.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,440.0 | 1,235.0 | 1.98× faster |
| arctan2 | 3 elements | 437.8 | 221.2 | 1.98× faster |
| Array method: max | 1,024 elements | 925.4 | 467.2 | 1.98× faster |
| Array protocol: unpickle | 3 int64 elements | 3,815.1 | 1,924.2 | 1.98× faster |
| empty | 1,024 elements | 227.1 | 113.9 | 1.99× faster |
| remainder | 1,024 elements | 14,242.0 | 7,139.8 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,550.0 | 11,300.0 | 2.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 483.7 | 242.3 | 2.00× faster |
| left shift | 3 elements | 403.7 | 202.1 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| mod | 1,024 elements | 14,207.0 | 7,099.3 | 2.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,515.0 | 14,190.0 | 2.01× faster |
| nvarray | 1,024 elements | 321.9 | 160.1 | 2.01× faster |
| arcsinh | 3 elements | 468.5 | 233.0 | 2.01× faster |
| integer add | 3 elements, int64 | 419.0 | 208.1 | 2.01× faster |
| subtract | 1,024 elements | 763.8 | 378.7 | 2.02× faster |
| in-place mod | 1,024 elements | 9,100.0 | 4,500.0 | 2.02× faster |
| arcsin | 3 elements | 409.5 | 202.5 | 2.02× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| exp | 3 elements | 432.5 | 213.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,100.0 | 11,400.0 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 1,088.5 | 537.0 | 2.03× faster |
| arctan | 3 elements | 399.5 | 197.0 | 2.03× faster |
| rint | 3 elements | 412.5 | 203.0 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,550.0 | 2.03× faster |
| expm1 | 3 elements | 422.0 | 207.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| power | 1,024 elements | 16,827.0 | 8,240.2 | 2.04× faster |
| normalize | 1,024 elements | 3,175.1 | 1,551.0 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| fmin.different | 3 elements | 425.0 | 207.5 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 410.0 | 2.05× faster |
| bitwise or | 1,024 elements | 1,089.3 | 531.5 | 2.05× faster |
| pow | 1,024 elements | 16,883.5 | 8,237.3 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,795.0 | 14,515.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,268.7 | 1,103.6 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,610.0 | 2,720.0 | 2.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,930.0 | 1,420.0 | 2.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 805.0 | 390.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| sinh | 3 elements | 444.5 | 215.0 | 2.07× faster |
| log1p | 3 elements | 414.0 | 200.0 | 2.07× faster |
| less equal | 1,024 elements | 730.9 | 353.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 390.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 3,200.0 | 2.08× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 630.0 | 2.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,625.0 | 13,765.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| rad2deg | 3 elements | 412.9 | 197.6 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| arctan2 | 1,024 elements | 14,976.5 | 7,152.8 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| isinf | 1,024 elements | 707.5 | 337.5 | 2.10× faster |
| less | 1,024 elements | 691.8 | 329.9 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,425.0 | 2,580.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| Array method: copy | 3 elements | 278.2 | 132.2 | 2.10× faster |
| log2 | 3 elements | 421.0 | 200.0 | 2.10× faster |
| multiply | 1,024 elements | 781.0 | 370.9 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,510.0 | 715.0 | 2.11× faster |
| logical xor | 3 elements | 410.7 | 194.4 | 2.11× faster |
| square | 1,024 elements | 731.5 | 346.0 | 2.11× faster |
| greater | 1,024 elements | 687.8 | 324.8 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 850.0 | 2.12× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 910.0 | 2.12× faster |
| greater equal | 1,024 elements | 696.8 | 328.3 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| log10 | 3 elements | 425.0 | 200.0 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 441.5 | 207.5 | 2.13× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 380.0 | 2.13× faster |
| var | 3 elements | 10,645.0 | 4,993.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| array | 3 elements | 385.6 | 180.6 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| Array method: flatten | 3 elements | 285.9 | 133.7 | 2.14× faster |
| degrees | 3 elements | 374.1 | 174.6 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.0 | 9,000.0 | 2.15× faster |
| right shift | 3 elements | 404.7 | 188.2 | 2.15× faster |
| equal | 1,024 elements | 698.1 | 324.3 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 441.3 | 204.9 | 2.15× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 6,053.0 | 2,805.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 4,400.0 | 2.16× faster |
| fromiter | 3 elements | 622.0 | 288.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| log | 3 elements | 428.5 | 198.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 8,600.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,490.0 | 685.0 | 2.18× faster |
| integer subtract | 3 elements, int64 | 417.3 | 191.7 | 2.18× faster |
| integer multiply | 3 elements, int64 | 418.0 | 191.7 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.9 | 203.7 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,800.0 | 11,800.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,050.0 | 480.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,230.0 | 14,175.0 | 2.20× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,300.0 | 590.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,850.0 | 9,000.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 8,700.0 | 2.21× faster |
| deg2rad | 3 elements | 375.6 | 170.1 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,600.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 9,000.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,800.0 | 8,500.0 | 2.21× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 235.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| radians | 3 elements | 404.7 | 182.5 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,625.0 | 730.0 | 2.23× faster |
| integer less equal | 1,024 elements, int64 | 805.7 | 361.9 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,850.0 | 2.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,600.0 | 4,300.0 | 2.23× faster |
| 3D vector component-wise division | pre-existing rows | 447.6 | 200.3 | 2.23× faster |
| Arguments: index range | 512 × 3, float64 | 29,550.0 | 13,205.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,900.0 | 2.24× faster |
| integer less | 1,024 elements, int64 | 806.1 | 359.2 | 2.24× faster |
| atleast 2d | 3 elements | 622.0 | 277.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 12,100.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| atleast 2d | 1,024 elements | 625.5 | 278.0 | 2.25× faster |
| where(condition): 2d | 512 × 2 | 6,510.0 | 2,885.0 | 2.26× faster |
| logical or | 3 elements | 432.1 | 191.0 | 2.26× faster |
| signbit | 3 elements | 391.5 | 173.0 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 806.7 | 356.2 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,050.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 4,450.0 | 2.27× faster |
| integer mod | 3 elements, int64 | 432.9 | 190.2 | 2.28× faster |
| matmul | 1,024 elements | 1,045.0 | 458.9 | 2.28× faster |
| integer pow | 3 elements, int64 | 421.0 | 184.8 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,300.0 | 2.28× faster |
| integer power | 3 elements, int64 | 416.7 | 182.8 | 2.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,070.0 | 1,345.0 | 2.28× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 490.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 818.9 | 356.9 | 2.29× faster |
| cumprod | 1,024 elements | 5,052.0 | 2,199.8 | 2.30× faster |
| integer remainder | 3 elements, int64 | 438.0 | 190.7 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,500.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,650.0 | 8,500.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,150.0 | 2,225.0 | 2.31× faster |
| isfinite | 3 elements | 419.0 | 181.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| logical and | 3 elements | 423.1 | 182.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,200.0 | 11,300.0 | 2.32× faster |
| isnan | 3 elements | 395.5 | 170.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,550.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| argmax | 1,024 elements | 1,255.5 | 537.0 | 2.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,227.3 | 524.3 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,950.0 | 11,500.0 | 2.34× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| isinf | 3 elements | 388.0 | 165.0 | 2.35× faster |
| Output reuse: amax | 512 × 3, float64 | 15,695.0 | 6,670.0 | 2.35× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 480.0 | 2.35× faster |
| integer greater | 3 elements, int64 | 420.4 | 178.5 | 2.36× faster |
| nanmin | 1,024 elements, finite/NaN | 3,386.5 | 1,437.0 | 2.36× faster |
| integer less | 3 elements, int64 | 421.5 | 178.8 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,800.0 | 2.36× faster |
| integer not equal | 3 elements, int64 | 424.6 | 179.7 | 2.36× faster |
| bincount | 3 elements | 508.5 | 215.0 | 2.37× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| Output reuse: amin | 512 × 3, float64 | 15,925.0 | 6,730.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 424.2 | 179.1 | 2.37× faster |
| integer equal | 3 elements, int64 | 427.8 | 180.3 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| Array method: astype | 3 elements | 375.4 | 157.8 | 2.38× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,269.9 | 533.2 | 2.38× faster |
| bitwise xor | 3 elements | 405.4 | 170.1 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,750.0 | 730.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,078.4 | 448.1 | 2.41× faster |
| copy | 3 elements | 514.0 | 213.5 | 2.41× faster |
| floor | 3 elements | 378.8 | 157.3 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| floor divide | 1,024 elements | 14,668.0 | 6,077.6 | 2.41× faster |
| integer less equal | 3 elements, int64 | 432.2 | 179.0 | 2.41× faster |
| ceil | 3 elements | 381.6 | 157.9 | 2.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,765.0 | 730.0 | 2.42× faster |
| column stack | 1,024 elements | 3,517.5 | 1,454.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,650.0 | 2.42× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 400.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 11,000.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| bitwise or | 3 elements | 422.5 | 173.8 | 2.43× faster |
| nanmax | 1,024 elements, finite/NaN | 3,428.5 | 1,408.0 | 2.44× faster |
| hypot | 3 elements | 411.3 | 168.9 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: sign | 512 × 3, float64 | 1,440.0 | 590.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| dot | 1,024 elements | 863.9 | 353.2 | 2.45× faster |
| integer negative | 1,024 elements, int64 | 686.4 | 280.1 | 2.45× faster |
| not equal | 3 elements | 423.3 | 172.7 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,865.0 | 1,980.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,900.0 | 2,400.0 | 2.46× faster |
| round.decimals | 3 elements | 2,711.5 | 1,100.5 | 2.46× faster |
| greater | 3 elements | 425.0 | 172.3 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| less equal | 3 elements | 419.1 | 169.6 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,900.0 | 2.47× faster |
| equal | 3 elements | 421.9 | 170.3 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,700.0 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 270.0 | 2.48× faster |
| maximum | 3 elements | 427.6 | 172.0 | 2.49× faster |
| integer equal | 1,024 elements, int64 | 766.1 | 306.7 | 2.50× faster |
| around.decimals | 3 elements | 2,697.0 | 1,079.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 2,100.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 380.0 | 2.50× faster |
| minimum | 3 elements | 431.8 | 172.7 | 2.50× faster |
| greater equal | 3 elements | 428.4 | 171.3 | 2.50× faster |
| integer operator.greater | 1,024 elements, int64 | 885.5 | 353.6 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 463.5 | 185.0 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,300.0 | 4,500.0 | 2.51× faster |
| operator.matmul | 1,024 elements | 1,034.5 | 411.5 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 789.0 | 311.3 | 2.53× faster |
| concatenate | 3 elements | 767.5 | 302.5 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,850.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,750.0 | 2.54× faster |
| operator.divmod | 3 elements | 1,157.1 | 454.6 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| less | 3 elements | 434.8 | 170.7 | 2.55× faster |
| transpose | 1 × 3 | 421.0 | 165.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 4,350.0 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,675.0 | 1,440.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,900.0 | 2.55× faster |
| integer operator.less | 1,024 elements, int64 | 860.4 | 337.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 10,100.0 | 2.55× faster |
| reshape | 1,024 elements | 745.0 | 291.5 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,087.2 | 424.9 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Array method: flatten | 1,024 elements | 513.2 | 200.1 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,300.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,100.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| operator.floordiv | 3 elements | 491.2 | 190.1 | 2.58× faster |
| arccos | 3 elements | 403.8 | 156.0 | 2.59× faster |
| squeeze | 1 × 16 × 64 | 393.0 | 151.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| unravel index | 3 elements | 853.0 | 328.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,550.0 | 10,200.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,400.0 | 10,500.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.0 | 2.62× faster |
| operator.left shift | 3 elements | 473.5 | 181.0 | 2.62× faster |
| operator.right shift | 3 elements | 472.3 | 180.5 | 2.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 889.0 | 339.6 | 2.62× faster |
| count nonzero | 3 elements | 302.5 | 115.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 2,000.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 8,000.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 464.5 | 176.8 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 7,300.0 | 2.63× faster |
| Output reuse: equal | 512 × 3, float64 | 960.0 | 365.0 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,950.0 | 1,500.0 | 2.63× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 370.0 | 2.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 55,710.0 | 21,115.0 | 2.64× faster |
| Array method: copy | 1,024 elements | 525.6 | 199.2 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,350.0 | 9,600.0 | 2.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| result type | 3 elements | 206.8 | 78.2 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 902.5 | 340.6 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 404.5 | 152.5 | 2.65× faster |
| reshape | 3 elements | 727.0 | 274.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,600.0 | 2.66× faster |
| positive | 3 elements | 414.6 | 155.9 | 2.66× faster |
| bitwise invert | 3 elements | 367.1 | 138.0 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,450.0 | 4,300.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 385.7 | 144.7 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 472.6 | 177.2 | 2.67× faster |
| result type | 1,024 elements | 206.8 | 77.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,950.0 | 7,100.0 | 2.67× faster |
| indices | 32 × 32 | 4,106.0 | 1,537.5 | 2.67× faster |
| integer negative | 3 elements, int64 | 390.2 | 146.1 | 2.67× faster |
| sin | 3 elements | 425.2 | 159.2 | 2.67× faster |
| Arguments: interp period | 512 elements | 21,705.0 | 8,105.0 | 2.68× faster |
| tan | 3 elements | 429.9 | 160.3 | 2.68× faster |
| logical not | 3 elements | 380.7 | 141.9 | 2.68× faster |
| nonzero | 3 elements | 589.0 | 219.5 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| bitwise and | 3 elements | 455.5 | 169.6 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,850.0 | 1,800.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,030.0 | 1,490.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,450.0 | 7,550.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 478.7 | 176.3 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 9,600.0 | 2.72× faster |
| cos | 3 elements | 374.4 | 137.7 | 2.72× faster |
| invert | 3 elements | 375.1 | 137.7 | 2.72× faster |
| interp.unordered | 1,024 elements | 37,838.5 | 13,877.5 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| Arguments: searchsorted right | 512 elements | 1,200.0 | 440.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,100.0 | 10,300.0 | 2.73× faster |
| shape | 3 elements | 241.5 | 88.5 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| bitwise not | 3 elements | 378.1 | 138.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,750.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 400.0 | 2.75× faster |
| integer absolute | 3 elements, int64 | 382.0 | 138.8 | 2.75× faster |
| transpose | 16 × 64 | 436.5 | 158.5 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,480.0 | 900.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 6,600.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,550.0 | 7,800.0 | 2.76× faster |
| squared length | 1,024 elements | 933.6 | 337.7 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,500.0 | 2.77× faster |
| integer abs | 3 elements, int64 | 385.1 | 139.1 | 2.77× faster |
| integer operator.negative | 1,024 elements, int64 | 736.5 | 265.6 | 2.77× faster |
| frombuffer.offset | 3 elements | 560.5 | 202.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 6,850.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| integer maximum | 3 elements, int64 | 423.9 | 151.1 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| inner | 1,024 elements | 1,086.0 | 387.0 | 2.81× faster |
| invert | 1,024 elements | 997.4 | 355.0 | 2.81× faster |
| integer subtract | 1,024 elements, int64 | 1,059.9 | 377.2 | 2.81× faster |
| bitwise not | 1,024 elements | 1,001.3 | 356.1 | 2.81× faster |
| bitwise invert | 1,024 elements | 1,000.5 | 354.9 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 478.1 | 168.4 | 2.84× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 7,450.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,750.0 | 9,400.0 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,413.8 | 495.9 | 2.85× faster |
| operator.xor | 3 elements | 475.7 | 166.8 | 2.85× faster |
| shape | 1,024 elements | 242.5 | 85.0 | 2.85× faster |
| integer minimum | 3 elements, int64 | 431.1 | 151.0 | 2.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,800.0 | 980.0 | 2.86× faster |
| sqrt | 3 elements | 371.4 | 129.5 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 479.7 | 166.6 | 2.88× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 6,300.0 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 487.4 | 167.4 | 2.91× faster |
| integer operator.less | 3 elements, int64 | 470.3 | 161.5 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 469.4 | 160.5 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 470.7 | 160.9 | 2.93× faster |
| integer operator.less equal | 3 elements, int64 | 473.2 | 161.5 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 476.3 | 162.4 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 710.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 5,900.0 | 2.95× faster |
| integer operator.not equal | 1,024 elements, int64 | 858.5 | 291.0 | 2.95× faster |
| concatenate | 1,024 elements | 1,422.5 | 482.0 | 2.95× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 420.0 | 2.95× faster |
| take | 1,024 elements | 4,335.0 | 1,466.0 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| integer operator.greater equal | 3 elements, int64 | 472.7 | 159.6 | 2.96× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,350.0 | 5,850.0 | 2.97× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,400.0 | 6,200.0 | 2.97× faster |
| Output reuse: maximum | 8 × 3, float64 | 715.0 | 240.0 | 2.98× faster |
| integer operator.equal | 1,024 elements, int64 | 857.9 | 287.3 | 2.99× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,129.9 | 377.5 | 2.99× faster |
| random.rand | 1,024 elements | 6,708.5 | 2,239.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| empty like | 1,024 elements | 508.5 | 169.5 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,250.0 | 2,400.0 | 3.02× faster |
| squared distance | 1,024 elements | 1,988.5 | 658.1 | 3.02× faster |
| integer operator.invert | 1,024 elements, int64 | 1,079.7 | 357.2 | 3.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 396.4 | 129.1 | 3.07× faster |
| absolute | 3 elements | 411.0 | 133.8 | 3.07× faster |
| 2D vector unary plus | pre-existing rows | 401.2 | 129.9 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,600.0 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,940.0 | 950.0 | 3.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,810.0 | 2,200.0 | 3.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,150.0 | 2,300.0 | 3.11× faster |
| abs | 3 elements | 414.5 | 133.3 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| integer operator.positive | 3 elements, int64 | 412.0 | 131.7 | 3.13× faster |
| 3D vector absolute value | pre-existing rows | 398.7 | 127.4 | 3.13× faster |
| where | 1,024 elements | 2,199.3 | 702.6 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 360.0 | 3.14× faster |
| Array method: prod | 3 elements | 697.0 | 222.0 | 3.14× faster |
| integer operator.negative | 3 elements, int64 | 417.9 | 132.9 | 3.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,545.0 | 490.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 416.0 | 131.2 | 3.17× faster |
| 3D vector unary plus | pre-existing rows | 428.2 | 135.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,450.0 | 3.17× faster |
| operator.divmod | 1,024 elements | 9,213.0 | 2,901.0 | 3.18× faster |
| array equiv | 3 elements | 1,860.0 | 585.5 | 3.18× faster |
| argmin | 1,024 elements | 1,339.0 | 420.5 | 3.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,635.0 | 3,020.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 2,000.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 572.5 | 178.5 | 3.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| bool | scalar 1,024 | 282.0 | 87.5 | 3.22× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| bool | scalar 3 | 282.5 | 87.5 | 3.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 6,855.0 | 2,110.0 | 3.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,465.0 | 4,760.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,129.5 | 2,809.7 | 3.25× faster |
| copy | 1,024 elements | 885.5 | 272.5 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 998.0 | 307.0 | 3.25× faster |
| Array method: prod | 1,024 elements | 1,808.5 | 554.5 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| divmod | 1,024 elements | 13,531.5 | 4,123.6 | 3.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,070.0 | 2,150.0 | 3.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 725.0 | 220.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,850.0 | 3.30× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,550.0 | 470.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D vector negation | pre-existing rows | 396.3 | 120.0 | 3.30× faster |
| Output reuse: clip | 8 × 3, float64 | 2,115.0 | 640.0 | 3.30× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,520.0 | 760.0 | 3.32× faster |
| Array method: min | 3 elements | 690.1 | 207.6 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,580.0 | 1,075.0 | 3.33× faster |
| squeeze | 1 × 3 | 381.5 | 114.5 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Array method: all | 1,024 elements | 2,560.2 | 764.0 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 979.0 | 290.7 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,185.0 | 945.0 | 3.37× faster |
| sign | 3 elements | 527.5 | 156.4 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,200.0 | 650.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,370.0 | 700.0 | 3.39× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 360.0 | 3.39× faster |
| count nonzero | 1,024 elements | 1,027.0 | 302.5 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| integer operator.absolute | 3 elements, int64 | 415.2 | 122.1 | 3.40× faster |
| Output reuse: sum | 512 × 3, float64 | 7,235.0 | 2,125.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,050.0 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,460.0 | 720.0 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 979.8 | 286.5 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| eye | 32 × 32 | 1,644.0 | 478.5 | 3.44× faster |
| moveaxis | 1 × 3 | 2,403.5 | 699.5 | 3.44× faster |
| arange | 3 elements | 488.3 | 142.0 | 3.44× faster |
| unique: return counts | 512 elements | 14,395.0 | 4,180.0 | 3.44× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,600.0 | 1,045.0 | 3.44× faster |
| Array method: max | 3 elements | 697.8 | 202.1 | 3.45× faster |
| moveaxis | 16 × 64 | 2,423.0 | 701.5 | 3.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| vecdot | 1,024 elements | 1,008.5 | 291.0 | 3.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,035.0 | 2,020.0 | 3.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,065.0 | 880.0 | 3.48× faster |
| array equal | 3 elements | 1,518.5 | 435.5 | 3.49× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,111.0 | 9,487.6 | 3.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 7,993.7 | 2,282.5 | 3.50× faster |
| bincount | 1,024 elements | 1,680.0 | 479.0 | 3.51× faster |
| linspace: dtype=bool | 512 samples | 7,795.0 | 2,220.0 | 3.51× faster |
| column stack | 3 elements | 2,302.0 | 655.5 | 3.51× faster |
| isclose | 1,024 elements | 19,896.5 | 5,654.0 | 3.52× faster |
| Arguments: index range | 8 × 3, float64 | 2,470.0 | 700.0 | 3.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 425.0 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,030.0 | 291.8 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 994.0 | 281.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 973.1 | 275.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as left operand | 988.1 | 279.2 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,030.3 | 291.1 | 3.54× faster |
| diag | 32 elements | 1,686.5 | 475.5 | 3.55× faster |
| array equiv | 1,024 elements | 2,757.0 | 777.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,005.1 | 283.0 | 3.55× faster |
| Array method: sum | 1,024 elements | 980.3 | 275.8 | 3.55× faster |
| negative | 3 elements | 482.7 | 135.8 | 3.55× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,320.0 | 370.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| random.uniform | 1,024 elements | 8,689.5 | 2,433.0 | 3.57× faster |
| Arguments: fromiter count | 512 Python integers | 9,235.0 | 2,580.0 | 3.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 490.0 | 3.59× faster |
| integer add | 1,024 elements, int64 | 1,106.7 | 307.9 | 3.59× faster |
| linspace: dtype=int64 | 512 samples | 8,510.0 | 2,365.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| divmod | 3 elements | 1,096.4 | 304.5 | 3.60× faster |
| copysign | 1,024 elements | 2,847.5 | 790.5 | 3.60× faster |
| operator.floordiv | 1,024 elements | 8,173.8 | 2,268.1 | 3.60× faster |
| identity | 2 × 2 | 1,622.0 | 449.5 | 3.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,815.0 | 780.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,600.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 992.2 | 273.9 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,025.8 | 282.9 | 3.63× faster |
| Array protocol: iter | 1,024 int64 elements | 33,203.0 | 9,155.4 | 3.63× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 357.5 | 98.5 | 3.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,525.0 | 420.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,800.0 | 3.64× faster |
| linspace: retstep=True | 512 samples | 6,410.0 | 1,760.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,520.0 | 690.0 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,044.9 | 286.0 | 3.65× faster |
| cumsum | 1,024 elements | 3,752.5 | 1,026.5 | 3.66× faster |
| fliplr | 3 elements | 438.0 | 119.5 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| vstack | 3 elements | 2,560.5 | 698.0 | 3.67× faster |
| flatnonzero | 3 elements | 1,108.5 | 301.5 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,230.0 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,054.6 | 285.6 | 3.69× faster |
| vstack | 1,024 elements | 3,497.5 | 947.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 1,800.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector negation | pre-existing rows | 414.9 | 112.1 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,038.2 | 280.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,235.0 | 1,140.0 | 3.71× faster |
| fliplr | 1,024 elements | 444.0 | 119.5 | 3.72× faster |
| fromiter | 1,024 elements | 16,912.0 | 4,548.5 | 3.72× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| diag | 3 elements | 1,306.5 | 351.0 | 3.72× faster |
| intp | scalar 3 | 332.0 | 89.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 980.0 | 262.6 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,033.3 | 276.8 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,500.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 1,400.0 | 3.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,220.0 | 325.0 | 3.75× faster |
| random.rand | 3 elements | 639.0 | 170.0 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,460.0 | 920.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,400.0 | 3.76× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 260.0 | 3.77× faster |
| linspace: endpoint=False | 512 samples | 5,395.0 | 1,430.0 | 3.77× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| trace | 32 × 32 | 1,261.5 | 333.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| ix  | 1,024 elements | 2,134.3 | 561.4 | 3.80× faster |
| int64 | scalar 3 | 327.0 | 86.0 | 3.80× faster |
| ptp | 1,024 elements | 3,090.5 | 811.5 | 3.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,700.0 | 3.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,560.0 | 1,195.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,400.0 | 3.82× faster |
| diff | 3 elements | 2,157.5 | 564.5 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.0 | 945.0 | 3.83× faster |
| allclose | 1,024 elements | 22,112.5 | 5,753.5 | 3.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 200.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 1,400.0 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 813.3 | 210.8 | 3.86× faster |
| amin | 1,024 elements | 1,543.7 | 399.8 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,023.7 | 265.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| intp | scalar 1,024 | 338.5 | 87.5 | 3.87× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,800.0 | 3,800.0 | 3.89× faster |
| stack | 1,024 elements | 3,151.1 | 808.7 | 3.90× faster |
| ix  | 3 elements | 2,148.9 | 551.4 | 3.90× faster |
| eye | 2 × 2 | 1,434.0 | 367.5 | 3.90× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 320.0 | 3.91× faster |
| identity | 32 × 32 | 2,192.5 | 561.0 | 3.91× faster |
| int64 | scalar 1,024 | 327.0 | 83.5 | 3.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,050.0 | 1,800.0 | 3.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,900.0 | 740.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Array protocol: iter | 3 int64 elements | 616.1 | 156.8 | 3.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 5,900.0 | 3.93× faster |
| Array method: any | 3 elements | 1,421.0 | 361.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,400.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| distance | 1,024 elements | 2,800.5 | 709.7 | 3.95× faster |
| amax | 1,024 elements | 1,525.4 | 385.4 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 1,700.0 | 3.97× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 650.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,650.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 450.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| clip | 1,024 elements | 2,721.0 | 679.2 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 3,800.0 | 4.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,300.0 | 3,800.0 | 4.03× faster |
| broadcast arrays | 3 elements | 1,406.0 | 349.0 | 4.03× faster |
| integer operator.add | 1,024 elements, int64 | 1,192.1 | 295.5 | 4.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 5,300.0 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 866.1 | 214.5 | 4.04× faster |
| unique: return index | 512 elements | 16,600.0 | 4,110.0 | 4.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,100.0 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 3,800.0 | 4.05× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,825.0 | 450.0 | 4.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 180.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| positive | 1,024 elements | 923.7 | 227.3 | 4.06× faster |
| isneginf | 1,024 elements | 2,622.0 | 645.0 | 4.07× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 580.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 280.0 | 4.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,100.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,200.0 | 4.09× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,310.0 | 320.0 | 4.09× faster |
| searchsorted | 1,024 elements | 15,453.5 | 3,765.5 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 772.0 | 188.0 | 4.11× faster |
| ravel multi index | 3 elements | 1,098.0 | 267.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 779.5 | 189.4 | 4.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,100.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,650.0 | 5,000.0 | 4.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,680.0 | 890.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,700.0 | 410.0 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 1,600.0 | 4.16× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 320.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,250.0 | 300.0 | 4.17× faster |
| Output reuse: less | 8 × 3, float64 | 750.0 | 180.0 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 807.5 | 193.7 | 4.17× faster |
| arange | 1,024 elements | 877.8 | 210.3 | 4.17× faster |
| array equal | 1,024 elements | 2,537.5 | 607.5 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 772.4 | 184.9 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 779.6 | 186.5 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 768.7 | 183.0 | 4.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,450.0 | 5,100.0 | 4.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,150.0 | 3,600.0 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,150.0 | 5,500.0 | 4.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,050.0 | 3,100.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,650.0 | 3,000.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 1,150.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.8 | 191.6 | 4.22× faster |
| cross | 1,024 × 3 | 25,913.5 | 6,135.6 | 4.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 650.0 | 4.23× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| trace | 1 × 3 | 1,261.5 | 297.5 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 1,400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,760.0 | 1,120.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 815.6 | 191.9 | 4.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.0 | 3,300.0 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 774.0 | 181.5 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,490.0 | 3,160.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,800.0 | 655.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 3,300.0 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,900.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 772.1 | 179.2 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 814.8 | 188.7 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,100.0 | 4.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 310.0 | 4.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 3,400.0 | 4.32× faster |
| rollaxis | 16 × 64 | 799.0 | 184.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 800.5 | 183.6 | 4.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 3,600.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 810.5 | 185.5 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,800.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 786.4 | 179.5 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 800.1 | 182.6 | 4.38× faster |
| Arguments: take clip | 512 × 3, float64 | 6,290.0 | 1,435.0 | 4.38× faster |
| rollaxis | 1 × 3 | 812.0 | 185.0 | 4.39× faster |
| integer positive | 1,024 elements, int64 | 929.2 | 211.6 | 4.39× faster |
| broadcast arrays | 1,024 elements | 1,502.0 | 341.5 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,470.0 | 560.0 | 4.41× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,420.0 | 1,455.0 | 4.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 2,900.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: contains | 1,024 int64 elements | 2,425.5 | 547.6 | 4.43× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,750.0 | 2,200.0 | 4.43× faster |
| Output reuse: stack | 8 × 3, float64 | 2,925.0 | 660.0 | 4.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,225.0 | 1,630.0 | 4.43× faster |
| isposinf | 1,024 elements | 3,144.0 | 709.0 | 4.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,310.0 | 2,550.0 | 4.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| expand dims | 1,024 elements | 1,496.0 | 336.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| degrees | 1,024 elements | 1,952.1 | 438.2 | 4.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,000.0 | 4.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,200.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 1,800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| prod | 1,024 elements | 2,528.0 | 561.5 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,115.0 | 1,800.0 | 4.51× faster |
| Output reuse: left shift | 8 × 3, int64 | 815.0 | 180.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| integer true divide | 3 elements, int64 | 989.6 | 216.3 | 4.58× faster |
| vecdot | 3 elements | 851.0 | 186.0 | 4.58× faster |
| diff | 1,024 elements | 3,082.0 | 673.0 | 4.58× faster |
| integer divide | 3 elements, int64 | 987.4 | 214.8 | 4.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 3,300.0 | 4.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 2,800.0 | 4.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,890.0 | 410.0 | 4.61× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 410.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 1,700.0 | 4.65× faster |
| Output reuse: var | 512 × 3, float64 | 28,910.0 | 6,210.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| outer | 1,024 elements | 16,569.5 | 3,550.0 | 4.67× faster |
| full | 3 elements | 899.0 | 192.5 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,230.0 | 690.0 | 4.68× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,500.0 | 320.0 | 4.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 3,300.0 | 4.70× faster |
| all | 1,024 elements | 3,169.1 | 673.9 | 4.70× faster |
| full like | 3 elements | 1,193.0 | 253.5 | 4.71× faster |
| Output reuse: std | 512 × 3, float64 | 29,970.0 | 6,360.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.0 | 3,300.0 | 4.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,170.0 | 670.0 | 4.73× faster |
| meshgrid | two 32-element vectors | 14,174.0 | 2,991.0 | 4.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 3,200.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| rad2deg | 1,024 elements | 2,268.7 | 476.8 | 4.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| determinant | 32 × 32 | 11,181.0 | 2,335.3 | 4.79× faster |
| interp.unordered | 3 elements | 972.5 | 203.0 | 4.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,575.0 | 1,580.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 952.8 | 198.4 | 4.80× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,890.0 | 4,540.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,200.0 | 4.83× faster |
| interp | 3 elements | 1,040.0 | 215.0 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,340.0 | 690.0 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,500.0 | 4.84× faster |
| expand dims | 3 elements | 1,531.0 | 316.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 4,991.5 | 1,029.5 | 4.85× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,355.0 | 6,045.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,383.0 | 284.5 | 4.86× faster |
| nonzero | 1,024 elements | 4,532.5 | 932.0 | 4.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,500.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 400.0 | 4.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,145.0 | 5,970.0 | 4.88× faster |
| where | 3 elements | 961.8 | 196.9 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| matmul | 3 elements | 888.2 | 181.1 | 4.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,810.0 | 2,000.0 | 4.91× faster |
| broadcast shapes | 1,024 elements | 1,386.0 | 282.5 | 4.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 2,700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,975.0 | 400.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 1,800.0 | 4.94× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,400.0 | 2,100.0 | 4.95× faster |
| Arguments: var correction | 512 × 3, float64 | 29,095.0 | 5,860.0 | 4.97× faster |
| Arguments: std correction | 512 × 3, float64 | 30,060.0 | 6,040.0 | 4.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,335.0 | 670.0 | 4.98× faster |
| inner | 3 elements | 1,122.5 | 225.5 | 4.98× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,705.0 | 1,945.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,000.0 | 1,800.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,200.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 680.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,255.0 | 6,015.0 | 5.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,380.0 | 6,035.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,400.0 | 5.04× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,570.0 | 1,500.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,050.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| full | 1,024 elements | 1,202.0 | 236.0 | 5.09× faster |
| around | 1,024 elements | 1,686.0 | 331.0 | 5.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 2,600.0 | 5.10× faster |
| stack | 3 elements | 2,474.3 | 485.4 | 5.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 1,800.0 | 5.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,150.0 | 420.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| full like | 1,024 elements | 1,525.5 | 297.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,250.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,110.0 | 790.0 | 5.20× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,800.0 | 5.21× faster |
| Output reuse: mean | 512 × 3, float64 | 10,875.0 | 2,080.0 | 5.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,550.0 | 2,400.0 | 5.23× faster |
| broadcast to | 3 elements | 2,406.0 | 460.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.0 | 420.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,450.0 | 1,800.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 2,900.0 | 5.28× faster |
| broadcast to | 1,024 elements | 2,425.5 | 459.0 | 5.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,645.0 | 500.0 | 5.29× faster |
| argmax | 3 elements | 1,027.0 | 194.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 200.0 | 5.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,900.0 | 1,860.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,250.0 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 33,587.0 | 6,253.0 | 5.37× faster |
| round | 1,024 elements | 1,666.4 | 309.7 | 5.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,040.0 | 750.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,890.0 | 720.0 | 5.40× faster |
| integer operator.matmul | 3 elements, int64 | 898.7 | 166.1 | 5.41× faster |
| Output reuse: radians | 512 × 3, float64 | 2,760.0 | 510.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,650.0 | 4,000.0 | 5.41× faster |
| integer operator.true divide | 3 elements, int64 | 1,049.5 | 193.7 | 5.42× faster |
| Array method: mean | 1,024 elements | 2,813.5 | 519.0 | 5.42× faster |
| take | 3 elements | 1,680.5 | 308.5 | 5.45× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| hstack | 1,024 elements | 2,328.5 | 426.7 | 5.46× faster |
| Output reuse: stack | 512 × 3, float64 | 7,750.0 | 1,420.0 | 5.46× faster |
| searchsorted | 3 elements | 1,136.0 | 207.5 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 3,900.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,800.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,920.0 | 530.0 | 5.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,900.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 3,900.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,250.0 | 950.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,150.0 | 4,000.0 | 5.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 3,900.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 3,900.0 | 5.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,800.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| hypot | 1,024 elements | 5,284.6 | 945.1 | 5.59× faster |
| argsort | 3 elements, non-monotonic | 1,250.0 | 223.5 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| fabs | 1,024 elements | 2,589.0 | 460.5 | 5.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,335.0 | 770.0 | 5.63× faster |
| 2D vector cross product | pre-existing rows | 460.3 | 81.1 | 5.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 1,200.0 | 5.71× faster |
| right shift | 1,024 elements | 1,848.1 | 323.3 | 5.72× faster |
| repeat | 3 elements | 1,127.0 | 195.5 | 5.76× faster |
| sum | 1,024 elements | 1,638.5 | 283.7 | 5.78× faster |
| interp | 1,024 elements | 7,978.0 | 1,381.0 | 5.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: prod | 512 × 3, float64 | 6,500.0 | 1,115.0 | 5.83× faster |
| repeat | 1,024 elements | 6,839.5 | 1,168.5 | 5.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,800.0 | 5.86× faster |
| Arguments: unique equal nan | 512 elements | 14,710.0 | 2,500.0 | 5.88× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,085.0 | 3,070.0 | 5.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| left shift | 1,024 elements | 1,661.7 | 280.9 | 5.92× faster |
| Array method: sum | 3 elements | 662.0 | 111.7 | 5.93× faster |
| radians | 1,024 elements | 2,261.5 | 381.3 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,500.0 | 5.93× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,960.0 | 2,180.0 | 5.94× faster |
| random.randint | 1,024 elements | 11,745.0 | 1,962.5 | 5.98× faster |
| array split | 1,024 elements | 7,280.5 | 1,214.5 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,405.0 | 730.0 | 6.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,600.0 | 4,550.0 | 6.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,175.0 | 12,160.0 | 6.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,150.0 | 1,500.0 | 6.10× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 200.0 | 6.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 900.0 | 6.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,800.0 | 1,600.0 | 6.13× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,740.0 | 610.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,200.0 | 1,500.0 | 6.13× faster |
| split | 3 elements | 7,020.0 | 1,136.0 | 6.18× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 200.0 | 6.20× faster |
| around | 3 elements | 1,141.0 | 184.0 | 6.20× faster |
| argmin | 3 elements | 1,173.5 | 189.0 | 6.21× faster |
| split | 1,024 elements | 7,961.5 | 1,282.0 | 6.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,025.0 | 12,065.0 | 6.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,076.5 | 3,387.0 | 6.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 250.0 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| meshgrid | two 3-element vectors | 12,675.5 | 2,026.5 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 1,450.0 | 6.28× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,085.0 | 10,300.0 | 6.32× faster |
| array | 1,024 elements | 35,087.5 | 5,548.7 | 6.32× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,590.0 | 1,200.0 | 6.33× faster |
| array split | 3 elements | 6,337.5 | 1,000.0 | 6.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,367.0 | 3,982.5 | 6.37× faster |
| deg2rad | 1,024 elements | 1,940.9 | 304.5 | 6.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,900.0 | 6.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 2,800.0 | 6.39× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,455.0 | 3,025.0 | 6.43× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 220.0 | 6.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,490.0 | 10,735.0 | 6.47× faster |
| Output reuse: amin | 8 × 3, float64 | 2,140.0 | 330.0 | 6.48× faster |
| Array method: all | 3 elements | 1,329.2 | 204.9 | 6.49× faster |
| operator.left shift | 1,024 elements | 1,728.9 | 266.5 | 6.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,525.0 | 1,000.0 | 6.53× faster |
| sin | 1,024 elements | 4,035.6 | 618.3 | 6.53× faster |
| operator.right shift | 1,024 elements | 2,118.9 | 324.4 | 6.53× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,150.0 | 4,000.0 | 6.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,295.0 | 2,950.0 | 6.54× faster |
| std | 1,024 elements | 12,748.5 | 1,947.0 | 6.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,685.0 | 1,020.0 | 6.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,810.0 | 1,030.0 | 6.61× faster |
| ravel multi index | 1,024 elements | 6,164.0 | 930.5 | 6.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| Output reuse: amax | 8 × 3, float64 | 2,190.0 | 330.0 | 6.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,000.0 | 900.0 | 6.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,000.0 | 6.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,085.0 | 460.0 | 6.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,100.0 | 6.71× faster |
| operator.matmul | 3 elements | 941.5 | 140.0 | 6.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,420.0 | 505.0 | 6.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,120.0 | 460.0 | 6.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| argwhere | 1,024 elements | 7,254.2 | 1,058.9 | 6.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,485.0 | 5,020.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,150.0 | 600.0 | 6.92× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,600.0 | 6.92× faster |
| ones | 1,024 elements | 1,224.6 | 176.8 | 6.93× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,880.0 | 560.0 | 6.93× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,280.0 | 900.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Array method: mean | 3 elements | 2,421.0 | 344.5 | 7.03× faster |
| Array method: any | 1,024 elements | 2,592.0 | 368.0 | 7.04× faster |
| nansum | 1,024 elements, finite/NaN | 10,307.5 | 1,462.0 | 7.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,045.0 | 710.0 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 450.0 | 7.11× faster |
| ones like | 3 elements | 1,340.5 | 185.0 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,560.0 | 350.0 | 7.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,400.0 | 870.0 | 7.36× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,080.0 | 690.0 | 7.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,250.0 | 7.38× faster |
| prod | 3 elements | 1,396.0 | 188.0 | 7.43× faster |
| Arguments: unique options | 512 elements | 34,585.0 | 4,645.0 | 7.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,305.0 | 840.0 | 7.51× faster |
| linalg.det | 32 × 32 | 18,504.5 | 2,445.3 | 7.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,300.0 | 7.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,140.0 | 280.0 | 7.64× faster |
| round | 3 elements | 1,194.4 | 155.4 | 7.69× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,315.0 | 430.0 | 7.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,700.0 | 3,450.0 | 7.74× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,505.0 | 41,365.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,905.0 | 245.0 | 7.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,300.0 | 7.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,900.0 | 7.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,480.0 | 960.0 | 7.79× faster |
| Output reuse: sum | 8 × 3, float64 | 2,030.0 | 260.0 | 7.81× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,980.0 | 630.0 | 7.90× faster |
| zeros like | 1,024 elements | 1,445.3 | 182.8 | 7.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,345.0 | 420.0 | 7.96× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,970.0 | 620.0 | 8.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 220.0 | 8.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,830.0 | 600.0 | 8.05× faster |
| isneginf | 3 elements | 1,422.5 | 176.0 | 8.08× faster |
| ones like | 1,024 elements | 1,897.0 | 234.0 | 8.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,720.0 | 6,830.0 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 500.0 | 8.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,940.0 | 6,940.0 | 8.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,800.0 | 8.22× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 410.0 | 8.24× faster |
| ones | 3 elements | 952.5 | 115.5 | 8.25× faster |
| cumsum | 3 elements | 1,432.5 | 173.5 | 8.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,845.0 | 7,230.0 | 8.28× faster |
| Arguments: interp period | 8 elements | 11,185.0 | 1,350.0 | 8.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,670.0 | 7,400.0 | 8.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,925.0 | 230.0 | 8.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,155.0 | 2,860.0 | 8.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 250.0 | 8.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,720.0 | 200.0 | 8.60× faster |
| clip | 3 elements | 2,054.2 | 238.6 | 8.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,800.0 | 6,885.0 | 8.69× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,400.0 | 6,945.0 | 8.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,640.0 | 6,845.0 | 8.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,640.0 | 640.0 | 8.81× faster |
| mean | 1,024 elements | 3,490.0 | 395.5 | 8.82× faster |
| indices | 2 × 2 | 2,981.0 | 337.0 | 8.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,540.0 | 6,820.0 | 8.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,960.0 | 220.0 | 8.91× faster |
| any | 3 elements | 2,202.5 | 247.0 | 8.92× faster |
| Output reuse: take | 8 × 3, float64 | 1,880.0 | 210.0 | 8.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 500.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 400.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 190.0 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,595.0 | 620.0 | 9.02× faster |
| diagflat | 32 elements | 5,019.5 | 556.0 | 9.03× faster |
| 3D vector dot product | pre-existing rows | 729.6 | 80.1 | 9.11× faster |
| linspace | 1,024 elements | 6,409.4 | 702.8 | 9.12× faster |
| hstack | 3 elements | 1,695.8 | 185.9 | 9.12× faster |
| unique: return index | 8 elements | 5,840.0 | 640.0 | 9.12× faster |
| random.uniform | 3 elements | 1,952.0 | 213.0 | 9.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,470.0 | 160.0 | 9.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| zeros like | 3 elements | 1,151.5 | 125.0 | 9.21× faster |
| Output reuse: all | 8 × 3, float64 | 2,230.0 | 240.0 | 9.29× faster |
| 2D vector dot product | pre-existing rows | 737.6 | 78.8 | 9.36× faster |
| amax | 3 elements | 1,255.1 | 134.0 | 9.37× faster |
| outer | 3 elements | 2,202.0 | 234.5 | 9.39× faster |
| ptp | 3 elements | 2,427.5 | 258.0 | 9.41× faster |
| interp.periodic | 3 elements | 11,088.0 | 1,169.5 | 9.48× faster |
| dot | 3 elements | 740.4 | 77.8 | 9.52× faster |
| amin | 3 elements | 1,265.9 | 132.6 | 9.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: any | 8 × 3, float64 | 2,260.0 | 230.0 | 9.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 300.0 | 9.83× faster |
| linspace: dtype=int64 | 8 samples | 7,130.0 | 720.0 | 9.90× faster |
| Output reuse: take | 512 × 3, float64 | 6,210.0 | 625.0 | 9.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,990.0 | 200.0 | 9.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,600.0 | 10.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,730.0 | 570.0 | 10.05× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,350.0 | 2,500.0 | 10.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,720.0 | 560.0 | 10.21× faster |
| tile | 1,024 elements | 3,480.5 | 340.5 | 10.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| cumprod | 3 elements | 1,496.9 | 144.6 | 10.35× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,775.0 | 460.0 | 10.38× faster |
| tan | 1,024 elements | 6,881.2 | 660.9 | 10.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,095.0 | 1,980.0 | 10.65× faster |
| sum | 3 elements | 1,326.8 | 124.4 | 10.67× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,835.0 | 640.0 | 10.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,600.0 | 10.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,715.0 | 2,030.0 | 10.70× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,145.0 | 200.0 | 10.72× faster |
| arccos | 1,024 elements | 6,548.7 | 610.5 | 10.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,250.0 | 1,600.0 | 10.78× faster |
| isposinf | 3 elements | 1,862.0 | 172.5 | 10.79× faster |
| linspace: dtype=float64 | 8 samples | 6,270.0 | 580.0 | 10.81× faster |
| Output reuse: all | 512 × 3, float64 | 10,065.0 | 930.0 | 10.82× faster |
| unique: axis=0, return counts | 512 × 2 | 236,590.0 | 21,825.0 | 10.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,350.0 | 1,600.0 | 10.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,600.0 | 10.88× faster |
| diagflat | 3 elements | 4,650.0 | 426.5 | 10.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,290.0 | 210.0 | 10.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,750.0 | 2,500.0 | 11.10× faster |
| nansum | 3 elements, finite/NaN | 4,457.5 | 399.5 | 11.16× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,590.0 | 400.0 | 11.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,650.0 | 2,400.0 | 11.52× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,350.0 | 4,700.0 | 11.56× faster |
| unique: axis=0, return index | 512 × 2 | 253,365.0 | 21,905.0 | 11.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 500.0 | 11.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,870.0 | 160.0 | 11.69× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,600.0 | 4,400.0 | 11.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,360.0 | 2,330.0 | 11.74× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,620.0 | 390.0 | 11.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,100.0 | 1,525.0 | 11.87× faster |
| cos | 1,024 elements | 6,599.7 | 550.4 | 11.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| 3D vector squared length | pre-existing rows | 820.5 | 67.7 | 12.12× faster |
| 2D vector squared length | pre-existing rows | 809.8 | 66.6 | 12.16× faster |
| linspace: dtype=bool | 8 samples | 6,730.0 | 550.0 | 12.24× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,315.0 | 270.0 | 12.28× faster |
| squared length | 3 elements | 812.0 | 65.9 | 12.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,680.0 | 22,545.0 | 12.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,405.0 | 270.0 | 12.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,670.0 | 210.0 | 12.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,750.0 | 1,000.0 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,435.0 | 580.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| mean | 3 elements | 2,953.5 | 225.0 | 13.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,650.0 | 1,800.0 | 13.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| linspace: endpoint=False | 8 samples | 5,045.0 | 380.0 | 13.28× faster |
| any | 1,024 elements | 3,291.5 | 247.0 | 13.33× faster |
| linspace: retstep=True | 8 samples | 5,580.0 | 410.0 | 13.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,500.0 | 1,800.0 | 13.61× faster |
| unravel index | 1,024 elements | 15,432.5 | 1,119.0 | 13.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,015.0 | 4,350.0 | 13.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,130.0 | 4,340.0 | 13.85× faster |
| all | 3 elements | 1,948.6 | 139.7 | 13.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| random.seed | seed value | 1,314.5 | 93.0 | 14.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,600.0 | 1,100.0 | 14.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,710.0 | 4,245.0 | 14.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,090.0 | 4,235.0 | 14.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 900.0 | 14.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,785.0 | 260.0 | 14.56× faster |
| tile | 3 elements | 2,948.0 | 200.0 | 14.74× faster |
| 3D vector distance | pre-existing rows | 2,116.8 | 137.8 | 15.36× faster |
| distance | 3 elements | 2,077.7 | 134.7 | 15.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,450.0 | 1,000.0 | 15.45× faster |
| 2D vector distance | pre-existing rows | 2,117.2 | 135.6 | 15.61× faster |
| 3D vector length (norm) | pre-existing rows | 1,433.6 | 89.5 | 16.02× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,450.0 | 3,500.0 | 16.13× faster |
| argwhere | 3 elements | 2,402.7 | 148.7 | 16.16× faster |
| linalg.norm | 3 elements | 1,424.4 | 88.1 | 16.17× faster |
| 2D vector length (norm) | pre-existing rows | 1,443.7 | 88.9 | 16.24× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,090.0 | 190.0 | 16.26× faster |
| 3D vector squared distance | pre-existing rows | 1,400.6 | 85.3 | 16.42× faster |
| determinant | 3 × 3 | 2,959.9 | 179.5 | 16.49× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,835.0 | 1,020.0 | 16.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| squared distance | 3 elements | 1,394.7 | 83.2 | 16.76× faster |
| linalg.det | 3 × 3 | 3,023.0 | 180.3 | 16.77× faster |
| roll | 1,024 elements | 8,696.0 | 518.5 | 16.77× faster |
| 2D vector squared distance | pre-existing rows | 1,410.4 | 83.3 | 16.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 300.0 | 17.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| unique | 1,024 elements | 14,367.0 | 822.8 | 17.46× faster |
| random.randint | 3 elements | 4,912.5 | 277.0 | 17.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.0 | 800.0 | 17.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,815.0 | 210.0 | 18.17× faster |
| Output reuse: any | 512 × 3, float64 | 9,155.0 | 500.0 | 18.31× faster |
| Output reuse: mean | 8 × 3, float64 | 4,785.0 | 260.0 | 18.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 750.0 | 18.53× faster |
| nanmin | 3 elements, finite/NaN | 2,915.5 | 157.0 | 18.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,870.0 | 3,930.0 | 18.80× faster |
| roll | 3 elements | 8,480.0 | 449.0 | 18.89× faster |
| nanmax | 3 elements, finite/NaN | 2,899.5 | 152.0 | 19.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 800.0 | 19.12× faster |
| Output reuse: std | 8 × 3, float64 | 11,925.0 | 620.0 | 19.23× faster |
| Output reuse: var | 8 × 3, float64 | 11,295.0 | 580.0 | 19.47× faster |
| 3D vector normalization | pre-existing rows | 2,418.7 | 123.8 | 19.54× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,370.0 | 2,800.0 | 19.78× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,000.0 | 700.0 | 20.00× faster |
| normalize | 3 elements | 2,375.0 | 118.6 | 20.03× faster |
| unique: return counts | 8 elements | 10,830.0 | 540.0 | 20.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,800.0 | 2,770.0 | 20.14× faster |
| 2D vector normalization | pre-existing rows | 2,477.2 | 121.3 | 20.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,550.0 | 600.0 | 20.92× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,350.0 | 2,740.0 | 20.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,605.0 | 220.0 | 20.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,310.0 | 3,870.0 | 21.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,720.0 | 3,560.0 | 21.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 700.0 | 21.36× faster |
| linspace | 3 elements | 5,134.7 | 237.2 | 21.65× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,855.0 | 3,810.0 | 21.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,770.0 | 260.0 | 22.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 700.0 | 22.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,400.0 | 600.0 | 22.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,800.0 | 700.0 | 22.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,000.0 | 700.0 | 22.86× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,140.0 | 870.0 | 23.15× faster |
| Arguments: unique equal nan | 8 elements | 10,665.0 | 460.0 | 23.18× faster |
| Arguments: var correction | 8 × 3, float64 | 10,735.0 | 460.0 | 23.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,505.0 | 480.0 | 23.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 500.0 | 24.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,400.0 | 500.0 | 24.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,755.0 | 470.0 | 25.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 500.0 | 25.80× faster |
| Arguments: unique options | 8 elements | 20,150.0 | 780.0 | 25.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,180.0 | 430.0 | 26.00× faster |
| Array protocol: contains | 3 int64 elements | 1,773.1 | 67.2 | 26.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,865.0 | 420.0 | 28.25× faster |
| Arguments: std correction | 8 × 3, float64 | 11,880.0 | 420.0 | 28.29× faster |
| unique | 3 elements | 8,000.0 | 277.5 | 28.83× faster |
| std | 3 elements | 10,615.5 | 290.5 | 36.54× faster |
| isclose | 3 elements | 15,233.0 | 408.5 | 37.29× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,835.0 | 1,020.0 | 43.96× faster |
| unique: axis=0, return index | 8 × 2 | 35,265.0 | 640.0 | 55.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,405.0 | 910.0 | 58.69× faster |
| unique: axis=0, return counts | 8 × 2 | 41,700.0 | 660.0 | 63.18× faster |
| allclose | 3 elements | 17,274.0 | 259.0 | 66.69× faster |
| cross | 3 elements | 16,900.5 | 131.6 | 128.42× faster |
| 3D vector cross product | pre-existing rows | 17,471.0 | 134.3 | 130.09× faster |
| Array protocol: repr | 3 int64 elements | 22,309.0 | 105.6 | 211.26× faster |
| coplanar | 4 points | 22,864.0 | 64.5 | 354.48× faster |
| coplanar | 1,024 points | 1,430,720.5 | 1,988.0 | 719.68× faster |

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
