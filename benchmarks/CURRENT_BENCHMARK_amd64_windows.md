# nvarray full benchmark (amd64, windows)

**2026-12-16 04:44 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1994/1997**
Median nvarray vs NumPy: **3.38× faster** · Average nvarray vs NumPy: **5.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 97.5 | 104.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 97.5 | 103.5 | 1.06× slower |
| ascontiguousarray | 3 elements | 99.5 | 99.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 55.4 | 55.3 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 54.4 | 54.3 | 1.00× faster |
| Array method: tobytes | 3 elements | 96.0 | 93.5 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 7,620.0 | 7,200.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,760.0 | 8,240.0 | 1.06× faster |
| ascontiguousarray | 1,024 elements | 99.5 | 93.5 | 1.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,985.0 | 11,255.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,070.0 | 12,190.0 | 1.07× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,315.0 | 9,580.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,610.0 | 24,610.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,495.0 | 8,770.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,100.0 | 7,480.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 25,850.0 | 23,750.0 | 1.09× faster |
| Array method: tolist | 3 elements | 131.4 | 119.4 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 250.7 | 227.7 | 1.10× faster |
| log2 | 1,024 elements | 9,175.0 | 8,317.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,457.0 | 5,823.0 | 1.11× faster |
| sinh | 1,024 elements | 8,820.5 | 7,953.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,996.0 | 80,196.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,030.0 | 8,135.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,798.0 | 16,859.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: tolist | 1,024 elements | 17,185.0 | 15,367.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,905.5 | 68,466.0 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,175.0 | 5,495.0 | 1.12× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,420.0 | 17,250.0 | 1.13× faster |
| log | 1,024 elements | 5,805.0 | 5,114.5 | 1.14× faster |
| arcsin | 1,024 elements | 6,872.5 | 6,042.5 | 1.14× faster |
| log1p | 1,024 elements | 7,952.0 | 6,988.0 | 1.14× faster |
| log10 | 1,024 elements | 6,106.5 | 5,357.0 | 1.14× faster |
| exp | 1,024 elements | 5,641.5 | 4,931.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,890.0 | 6,790.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,668.1 | 2,294.4 | 1.16× faster |
| sin out | 512 elements | 3,175.0 | 2,730.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 343.5 | 293.6 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 201.0 | 171.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,872.0 | 59,330.5 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,437.5 | 46,703.5 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 211.1 | 171.3 | 1.23× faster |
| Array method: transpose | 3 elements | 266.0 | 215.0 | 1.24× faster |
| Output reuse: exp | 512 × 3, float64 | 8,540.0 | 6,890.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 266.0 | 214.0 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,085.0 | 11,300.0 | 1.25× faster |
| arctan | 1,024 elements | 6,093.0 | 4,878.5 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,540.0 | 3,600.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,270.0 | 11,270.0 | 1.27× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.0 | 645.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.0 | 120.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,630.0 | 1,250.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.5 | 133.0 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 4,800.0 | 3,630.0 | 1.32× faster |
| iterable | 1,024 elements | 134.5 | 101.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Array method: reshape | 3 elements | 209.6 | 153.6 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| fmin | 1,024 elements | 912.5 | 648.0 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 580.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,336.3 | 2,358.9 | 1.41× faster |
| fmax | 1,024 elements | 914.5 | 645.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,600.0 | 1.42× faster |
| float64 | scalar 1,024 | 132.0 | 92.5 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 132.5 | 92.5 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| divide | 1,024 elements | 1,043.0 | 724.4 | 1.44× faster |
| true divide | 1,024 elements | 1,034.3 | 713.4 | 1.45× faster |
| pow | 3 elements | 490.2 | 338.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,650.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 555.0 | 1.46× faster |
| power | 3 elements | 495.7 | 338.5 | 1.46× faster |
| logical not | 1,024 elements | 1,228.1 | 838.3 | 1.46× faster |
| minimum | 1,024 elements | 863.3 | 585.6 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,850.0 | 2,600.0 | 1.48× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,400.0 | 1,620.0 | 1.48× faster |
| isnan | 1,024 elements | 670.0 | 451.5 | 1.48× faster |
| maximum | 1,024 elements | 874.9 | 587.4 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,165.0 | 2,795.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,420.0 | 18,360.0 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: bincount weights | 512 elements | 1,155.0 | 770.0 | 1.50× faster |
| trunc | 1,024 elements | 790.5 | 525.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,025.0 | 4,005.0 | 1.50× faster |
| iterable | 3 elements | 134.0 | 89.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.0 | 2,400.0 | 1.52× faster |
| add | 3 elements | 443.3 | 290.3 | 1.53× faster |
| multiply | 3 elements | 443.0 | 289.5 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,200.0 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,830.0 | 1,840.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 810.0 | 1.54× faster |
| fmin.different | 1,024 elements | 944.5 | 605.5 | 1.56× faster |
| subtract | 3 elements | 442.1 | 283.4 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| sqrt | 1,024 elements | 1,189.2 | 757.7 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,845.0 | 19,415.0 | 1.59× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,100.0 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 868.7 | 545.1 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 420.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 890.8 | 557.8 | 1.60× faster |
| atleast 1d | 3 elements | 301.5 | 188.5 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| atleast 1d | 1,024 elements | 301.0 | 188.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 885.0 | 1.60× faster |
| empty like | 3 elements | 335.0 | 208.5 | 1.61× faster |
| ceil | 1,024 elements | 774.0 | 481.6 | 1.61× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| sqrt out | 512 elements | 890.0 | 550.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 145.6 | 89.7 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,740.0 | 1,055.0 | 1.65× faster |
| frombuffer.writable | 3 elements | 268.0 | 162.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 268.0 | 161.0 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,600.0 | 13,500.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,400.0 | 1.68× faster |
| Array method: ravel | 3 elements | 148.4 | 88.5 | 1.68× faster |
| remainder | 3 elements | 497.4 | 295.8 | 1.68× faster |
| mod | 3 elements | 500.7 | 297.5 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 390.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 980.0 | 1.69× faster |
| isfinite | 1,024 elements | 732.5 | 431.5 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 860.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| in-place floor divide | 1,024 elements | 2,250.0 | 1,300.0 | 1.73× faster |
| floor | 1,024 elements | 778.7 | 449.3 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 13,400.0 | 1.74× faster |
| logical or | 1,024 elements | 1,578.1 | 905.5 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,311.7 | 2,465.7 | 1.75× faster |
| round.decimals | 1,024 elements | 4,418.5 | 2,525.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| true divide | 3 elements | 429.9 | 245.4 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,050.0 | 13,700.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| divide | 3 elements | 431.0 | 245.0 | 1.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 710.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,885.0 | 7,305.0 | 1.76× faster |
| sign | 1,024 elements | 1,601.6 | 907.9 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,850.0 | 13,500.0 | 1.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,775.0 | 15,640.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 13,050.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,250.0 | 1.78× faster |
| around.decimals | 1,024 elements | 4,426.5 | 2,489.5 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,442.2 | 4,175.8 | 1.78× faster |
| fabs | 3 elements | 402.5 | 225.5 | 1.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 12,900.0 | 1.79× faster |
| trunc | 3 elements | 415.0 | 231.5 | 1.79× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| var | 1,024 elements | 11,804.5 | 6,565.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| zeros | 3 elements | 202.3 | 112.3 | 1.80× faster |
| nvarray | 3 elements | 202.0 | 111.9 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| flip | 1,024 elements | 512.5 | 283.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,200.0 | 1.81× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,710.0 | 940.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 2,825.0 | 1,550.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,400.0 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 468.9 | 256.5 | 1.83× faster |
| empty | 3 elements | 200.1 | 109.3 | 1.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,905.0 | 15,240.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 440.0 | 240.0 | 1.83× faster |
| size | 3 elements | 240.5 | 131.0 | 1.84× faster |
| interp.periodic | 1,024 elements | 51,434.5 | 28,011.5 | 1.84× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 440.0 | 1.84× faster |
| 3D vector addition | pre-existing rows | 467.8 | 254.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 469.5 | 254.9 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| ndim | 3 elements | 204.5 | 111.0 | 1.84× faster |
| ndim | 1,024 elements | 204.0 | 110.5 | 1.85× faster |
| negative | 1,024 elements | 738.8 | 400.1 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 3,400.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,698.5 | 1,452.9 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 12,700.0 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 2,701.4 | 1,453.1 | 1.86× faster |
| flip | 3 elements | 525.5 | 282.5 | 1.86× faster |
| fmin | 3 elements | 467.0 | 251.0 | 1.86× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.0 | 580.0 | 1.86× faster |
| signbit | 1,024 elements | 669.5 | 359.5 | 1.86× faster |
| 2D vector addition | pre-existing rows | 471.4 | 252.7 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,095.0 | 15,590.0 | 1.87× faster |
| fmax | 3 elements | 464.0 | 248.5 | 1.87× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,646.1 | 878.8 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| floor divide | 3 elements | 484.0 | 257.3 | 1.88× faster |
| logical and | 1,024 elements | 1,579.8 | 839.1 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,650.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| size | 1,024 elements | 248.5 | 131.5 | 1.89× faster |
| integer absolute | 1,024 elements, int64 | 1,103.5 | 582.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,000.0 | 5,800.0 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 476.9 | 251.4 | 1.90× faster |
| isscalar | 3 elements | 656.0 | 345.5 | 1.90× faster |
| diagonal | 32 × 32 | 702.5 | 369.5 | 1.90× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 415.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| square | 3 elements | 409.5 | 214.5 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 474.0 | 248.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,090.0 | 6,845.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,000.0 | 12,500.0 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 255.0 | 1.92× faster |
| integer abs | 1,024 elements, int64 | 1,121.5 | 582.8 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,705.0 | 14,355.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| equal | 1,024 elements | 719.5 | 372.3 | 1.93× faster |
| less | 1,024 elements | 717.6 | 370.5 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 3,300.0 | 1.94× faster |
| abs | 1,024 elements | 765.4 | 394.6 | 1.94× faster |
| absolute | 1,024 elements | 767.1 | 395.2 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 12,050.0 | 1.94× faster |
| fromiter | 3 elements | 687.5 | 354.0 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 525.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| arcsinh | 3 elements | 460.0 | 236.5 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| normalize | 1,024 elements | 3,437.8 | 1,764.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| isscalar | 1,024 elements | 638.0 | 326.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.0 | 5,300.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,813.2 | 1,429.0 | 1.97× faster |
| var | 3 elements | 9,922.5 | 5,028.0 | 1.97× faster |
| greater | 1,024 elements | 734.1 | 371.9 | 1.97× faster |
| diagonal | 1 × 3 | 730.0 | 369.0 | 1.98× faster |
| Array method: min | 1,024 elements | 922.6 | 466.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,700.0 | 10,950.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 11,950.0 | 1.98× faster |
| greater equal | 1,024 elements | 739.4 | 372.7 | 1.98× faster |
| Array protocol: unpickle | 3 int64 elements | 3,956.2 | 1,993.4 | 1.98× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,103.6 | 556.0 | 1.98× faster |
| Array method: max | 1,024 elements | 920.8 | 461.6 | 1.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 760.0 | 380.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| arcsin | 3 elements | 430.0 | 214.5 | 2.00× faster |
| mod | 1,024 elements | 15,004.0 | 7,483.9 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,650.0 | 3,800.0 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| expm1 | 3 elements | 439.0 | 216.5 | 2.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| empty | 1,024 elements | 247.5 | 121.8 | 2.03× faster |
| remainder | 1,024 elements | 14,985.5 | 7,362.4 | 2.04× faster |
| sinh | 3 elements | 438.5 | 215.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,650.0 | 11,100.0 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,430.0 | 2,660.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,350.0 | 3,600.0 | 2.04× faster |
| fmin.different | 3 elements | 433.5 | 212.0 | 2.04× faster |
| nvarray | 1,024 elements | 352.3 | 172.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 195.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| add | 1,024 elements | 825.3 | 402.0 | 2.05× faster |
| arctan | 3 elements | 406.5 | 198.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 350.0 | 2.06× faster |
| rint | 3 elements | 411.5 | 200.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| log1p | 3 elements | 412.5 | 200.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 11,000.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Array method: flatten | 3 elements | 269.1 | 130.2 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: abs | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,300.0 | 11,200.0 | 2.08× faster |
| pow | 1,024 elements | 17,886.5 | 8,591.9 | 2.08× faster |
| zeros | 1,024 elements | 384.3 | 184.6 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,270.0 | 2,530.0 | 2.08× faster |
| not equal | 1,024 elements | 718.2 | 344.4 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| subtract | 1,024 elements | 812.5 | 387.8 | 2.10× faster |
| log2 | 3 elements | 434.5 | 207.0 | 2.10× faster |
| power | 1,024 elements | 17,991.0 | 8,570.5 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,495.0 | 710.0 | 2.11× faster |
| integer add | 3 elements, int64 | 423.3 | 200.8 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,865.0 | 6,559.9 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 850.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 454.1 | 214.3 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| isinf | 1,024 elements | 732.5 | 344.5 | 2.13× faster |
| log10 | 3 elements | 426.5 | 200.5 | 2.13× faster |
| multiply | 1,024 elements | 843.6 | 396.3 | 2.13× faster |
| sin out | 8 elements | 490.0 | 230.0 | 2.13× faster |
| exp | 3 elements | 441.5 | 207.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 3,000.0 | 2.13× faster |
| less equal | 1,024 elements | 730.9 | 342.6 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,900.0 | 3,700.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| logical xor | 3 elements | 444.0 | 207.7 | 2.14× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,570.0 | 10,555.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 6,229.0 | 2,912.2 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Array method: copy | 3 elements | 279.3 | 130.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 9,000.0 | 2.16× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 443.8 | 205.1 | 2.16× faster |
| argmax | 1,024 elements | 1,270.5 | 587.0 | 2.16× faster |
| log | 3 elements | 431.0 | 199.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 3,600.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,500.0 | 9,000.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,450.0 | 1,130.0 | 2.17× faster |
| right shift | 3 elements | 440.1 | 202.5 | 2.17× faster |
| degrees | 3 elements | 405.9 | 186.6 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| rad2deg | 3 elements | 403.4 | 185.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| left shift | 3 elements | 440.5 | 201.1 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| array | 3 elements | 416.7 | 189.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| atleast 2d | 1,024 elements | 611.0 | 277.5 | 2.20× faster |
| logical or | 3 elements | 451.3 | 204.4 | 2.21× faster |
| Arguments: fromiter count | 8 Python integers | 795.0 | 360.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,570.0 | 710.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 467.2 | 211.1 | 2.21× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,330.0 | 600.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| atleast 2d | 3 elements | 614.5 | 276.5 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 466.3 | 209.7 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,300.0 | 11,800.0 | 2.23× faster |
| rint | 1,024 elements | 779.5 | 349.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| isfinite | 3 elements | 424.5 | 190.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,800.0 | 8,400.0 | 2.24× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,400.0 | 9,100.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,450.0 | 8,200.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| signbit | 3 elements | 398.5 | 177.0 | 2.25× faster |
| square | 1,024 elements | 758.5 | 336.5 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,050.0 | 12,000.0 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 465.4 | 206.4 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,850.0 | 2,150.0 | 2.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,485.0 | 13,505.0 | 2.26× faster |
| integer less | 1,024 elements, int64 | 807.8 | 357.8 | 2.26× faster |
| radians | 3 elements | 405.0 | 179.3 | 2.26× faster |
| matmul | 1,024 elements | 1,104.1 | 488.8 | 2.26× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,100.0 | 4,900.0 | 2.27× faster |
| deg2rad | 3 elements | 405.3 | 178.8 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,450.0 | 12,100.0 | 2.27× faster |
| integer remainder | 1,024 elements, int64 | 8,182.8 | 3,606.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 8,900.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| empty like | 1,024 elements | 385.0 | 168.5 | 2.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| integer mod | 1,024 elements, int64 | 8,135.8 | 3,558.8 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 11,500.0 | 2.29× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,556.8 | 3,301.9 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 822.4 | 359.1 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 15,250.0 | 6,650.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,500.0 | 11,550.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| arctan2 | 3 elements | 480.0 | 208.9 | 2.30× faster |
| isnan | 3 elements | 391.5 | 170.0 | 2.30× faster |
| copy | 3 elements | 508.5 | 220.5 | 2.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| integer subtract | 3 elements, int64 | 447.4 | 193.8 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,050.0 | 1,320.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 830.6 | 358.7 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| sqrt out | 8 elements | 440.0 | 190.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,800.0 | 12,000.0 | 2.32× faster |
| integer greater | 1,024 elements, int64 | 825.1 | 356.1 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,500.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,800.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 11,200.0 | 2.32× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 280.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,750.0 | 8,500.0 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,700.0 | 2.32× faster |
| isinf | 3 elements | 408.0 | 175.5 | 2.32× faster |
| frombuffer | 3 elements | 285.5 | 122.5 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,200.0 | 4,800.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 4,500.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| frombuffer | 1,024 elements | 286.5 | 122.5 | 2.34× faster |
| floor divide | 1,024 elements | 15,091.0 | 6,450.3 | 2.34× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 850.0 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 4,300.0 | 2.35× faster |
| bitwise and | 3 elements | 437.2 | 186.0 | 2.35× faster |
| in-place mod | 1,024 elements | 8,700.0 | 3,700.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,215.0 | 2,210.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,150.0 | 11,500.0 | 2.36× faster |
| cumprod | 1,024 elements | 5,138.5 | 2,175.8 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,650.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| bitwise xor | 3 elements | 442.3 | 185.9 | 2.38× faster |
| Output reuse: positive | 8 × 3, float64 | 405.0 | 170.0 | 2.38× faster |
| dot | 1,024 elements | 893.4 | 373.8 | 2.39× faster |
| round.decimals | 3 elements | 2,838.5 | 1,186.5 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,221.8 | 928.0 | 2.39× faster |
| Array method: astype | 1,024 elements | 1,031.2 | 430.6 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| Output reuse: amin | 512 × 3, float64 | 15,340.0 | 6,365.0 | 2.41× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 390.0 | 2.41× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 390.0 | 2.41× faster |
| integer power | 3 elements, int64 | 444.3 | 184.3 | 2.41× faster |
| integer equal | 3 elements, int64 | 443.5 | 183.9 | 2.41× faster |
| integer pow | 3 elements, int64 | 444.0 | 183.9 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| bincount | 3 elements | 526.0 | 216.5 | 2.43× faster |
| bitwise or | 3 elements | 452.4 | 186.2 | 2.43× faster |
| integer remainder | 3 elements, int64 | 466.2 | 191.8 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,255.0 | 927.6 | 2.43× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,095.0 | 450.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| integer negative | 1,024 elements, int64 | 708.6 | 291.0 | 2.44× faster |
| around.decimals | 3 elements | 2,809.0 | 1,152.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,390.0 | 570.0 | 2.44× faster |
| integer mod | 3 elements, int64 | 467.9 | 191.8 | 2.44× faster |
| Output reuse: negative | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 700.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| integer not equal | 3 elements, int64 | 452.6 | 184.3 | 2.46× faster |
| copysign | 3 elements | 451.0 | 183.5 | 2.46× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| hypot | 3 elements | 445.8 | 180.8 | 2.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,900.0 | 3,200.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,600.0 | 2.47× faster |
| integer less | 3 elements, int64 | 446.5 | 180.7 | 2.47× faster |
| not equal | 3 elements | 453.1 | 183.3 | 2.47× faster |
| column stack | 1,024 elements | 3,542.5 | 1,433.0 | 2.47× faster |
| reshape | 3 elements | 739.5 | 299.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| integer greater | 3 elements, int64 | 446.5 | 180.5 | 2.47× faster |
| integer less equal | 3 elements, int64 | 445.4 | 179.9 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 2,700.0 | 2.48× faster |
| floor | 3 elements | 415.6 | 167.3 | 2.48× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| integer greater equal | 3 elements, int64 | 450.7 | 181.2 | 2.49× faster |
| logical and | 3 elements | 448.0 | 179.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,250.0 | 500.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 900.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Array method: astype | 3 elements | 377.8 | 150.7 | 2.51× faster |
| ceil | 3 elements | 418.5 | 166.2 | 2.52× faster |
| equal | 3 elements | 457.0 | 181.0 | 2.52× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,700.0 | 2.53× faster |
| integer equal | 1,024 elements, int64 | 786.3 | 310.4 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,400.0 | 2.54× faster |
| less | 3 elements | 456.7 | 180.1 | 2.54× faster |
| greater equal | 3 elements | 460.9 | 181.6 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,450.0 | 10,800.0 | 2.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,975.0 | 1,170.0 | 2.54× faster |
| reshape | 1,024 elements | 728.0 | 285.5 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,235.7 | 875.1 | 2.55× faster |
| integer divmod | 3 elements, int64 | 1,101.0 | 430.9 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| greater | 3 elements | 462.5 | 180.9 | 2.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,125.0 | 440.0 | 2.56× faster |
| squeeze | 1 × 16 × 64 | 391.5 | 153.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| less equal | 3 elements | 465.9 | 181.6 | 2.57× faster |
| interp.unordered | 1,024 elements | 38,018.5 | 14,799.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.add | 3 elements, int64 | 480.7 | 186.8 | 2.57× faster |
| nonzero | 3 elements | 596.0 | 231.5 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 484.9 | 188.3 | 2.58× faster |
| operator.left shift | 3 elements | 488.5 | 189.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,350.0 | 10,600.0 | 2.58× faster |
| operator.matmul | 1,024 elements | 1,067.0 | 413.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,800.0 | 2.58× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,045.0 | 1,950.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| inner | 1,024 elements | 1,116.0 | 431.0 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 812.1 | 313.2 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,850.0 | 1,480.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,350.0 | 10,500.0 | 2.60× faster |
| nanmin | 1,024 elements, finite/NaN | 3,378.5 | 1,295.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,400.0 | 10,500.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 4,900.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.less | 1,024 elements, int64 | 843.9 | 321.8 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,800.0 | 8,300.0 | 2.63× faster |
| result type | 3 elements | 217.8 | 82.9 | 2.63× faster |
| shape | 3 elements | 238.0 | 90.5 | 2.63× faster |
| Array method: copy | 1,024 elements | 525.2 | 199.7 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 570.0 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 434.5 | 165.0 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| result type | 1,024 elements | 217.2 | 82.3 | 2.64× faster |
| nanmax | 1,024 elements, finite/NaN | 3,448.5 | 1,304.5 | 2.64× faster |
| arccos | 3 elements | 419.1 | 157.8 | 2.66× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 350.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,800.0 | 8,200.0 | 2.66× faster |
| operator.divmod | 3 elements | 1,195.0 | 448.5 | 2.66× faster |
| tan | 3 elements | 411.1 | 154.2 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 750.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Array method: flatten | 1,024 elements | 568.4 | 213.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 872.6 | 326.1 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 2,800.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,600.0 | 7,300.0 | 2.68× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 350.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Arguments: interp period | 512 elements | 21,100.0 | 7,850.0 | 2.69× faster |
| operator.right shift | 3 elements | 493.4 | 183.4 | 2.69× faster |
| integer operator.greater | 1,024 elements, int64 | 878.4 | 326.5 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,500.0 | 9,850.0 | 2.69× faster |
| concatenate | 3 elements | 798.0 | 296.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,600.0 | 2.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,025.0 | 380.0 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| transpose | 1 × 3 | 417.5 | 154.5 | 2.70× faster |
| count nonzero | 3 elements | 313.5 | 116.0 | 2.70× faster |
| where(condition): 2d | 512 × 2 | 6,595.0 | 2,440.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,950.0 | 9,600.0 | 2.70× faster |
| minimum | 3 elements | 457.8 | 169.3 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,250.0 | 9,700.0 | 2.71× faster |
| logical xor | 1,024 elements | 2,154.9 | 796.1 | 2.71× faster |
| cos | 3 elements | 410.3 | 151.5 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,550.0 | 9,800.0 | 2.71× faster |
| sin | 3 elements | 406.7 | 150.1 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,650.0 | 7,250.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 550.0 | 2.73× faster |
| maximum | 3 elements | 458.8 | 168.2 | 2.73× faster |
| logical not | 3 elements | 413.2 | 151.2 | 2.73× faster |
| operator.floordiv | 3 elements | 517.1 | 189.2 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| unravel index | 3 elements | 916.0 | 335.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 406.4 | 148.1 | 2.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 903.1 | 328.7 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| squared length | 1,024 elements | 966.7 | 350.9 | 2.75× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 410.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,950.0 | 7,600.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 7,400.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 1,700.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 405.1 | 146.5 | 2.77× faster |
| integer maximum | 3 elements, int64 | 454.8 | 164.4 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 3,000.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 1,950.0 | 2.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 390.0 | 2.77× faster |
| integer operator.negative | 1,024 elements, int64 | 727.6 | 262.4 | 2.77× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,550.0 | 2.77× faster |
| positive | 3 elements | 409.6 | 147.6 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.subtract | 3 elements, int64 | 499.3 | 178.7 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,050.0 | 6,800.0 | 2.80× faster |
| invert | 3 elements | 411.4 | 146.7 | 2.80× faster |
| bitwise not | 3 elements | 411.4 | 146.5 | 2.81× faster |
| sign | 3 elements | 416.5 | 148.2 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 6,400.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| bitwise invert | 3 elements | 412.1 | 145.8 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,230.0 | 1,490.0 | 2.84× faster |
| integer minimum | 3 elements, int64 | 456.3 | 160.6 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 465.1 | 163.1 | 2.85× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 430.0 | 2.86× faster |
| operator.xor | 3 elements | 491.9 | 171.8 | 2.86× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 220.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,496.7 | 522.1 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,450.0 | 1,900.0 | 2.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 1,900.0 | 2.87× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,755.0 | 960.0 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.remainder | 3 elements, int64 | 502.9 | 174.6 | 2.88× faster |
| bitwise invert | 1,024 elements | 1,066.6 | 370.3 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| integer subtract | 1,024 elements, int64 | 1,101.7 | 381.7 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| shape | 1,024 elements | 247.5 | 85.5 | 2.89× faster |
| bitwise not | 1,024 elements | 1,067.6 | 368.2 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 478.1 | 164.6 | 2.90× faster |
| Output reuse: argmin | 8 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer absolute | 3 elements, int64 | 405.9 | 139.1 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,500.0 | 2.92× faster |
| integer abs | 3 elements, int64 | 407.5 | 139.2 | 2.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| invert | 1,024 elements | 1,075.6 | 366.9 | 2.93× faster |
| integer operator.power | 3 elements, int64 | 473.7 | 161.4 | 2.93× faster |
| Output reuse: argmax | 8 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,450.0 | 1,850.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| squared distance | 1,024 elements | 1,963.1 | 664.6 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,500.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,750.0 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 471.8 | 158.1 | 2.98× faster |
| integer operator.less | 3 elements, int64 | 466.9 | 156.4 | 2.99× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 450.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,600.0 | 4,500.0 | 3.02× faster |
| transpose | 16 × 64 | 463.5 | 153.0 | 3.03× faster |
| integer operator.equal | 1,024 elements, int64 | 836.3 | 276.0 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,650.0 | 3.03× faster |
| integer operator.not equal | 3 elements, int64 | 472.4 | 155.8 | 3.03× faster |
| Array protocol: contains | 1,024 int64 elements | 2,440.8 | 803.4 | 3.04× faster |
| sqrt | 3 elements | 403.6 | 132.7 | 3.04× faster |
| integer operator.not equal | 1,024 elements, int64 | 849.4 | 278.6 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| concatenate | 1,024 elements | 1,432.0 | 468.5 | 3.06× faster |
| integer operator.greater equal | 3 elements, int64 | 474.2 | 155.0 | 3.06× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,450.0 | 800.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,500.0 | 4,400.0 | 3.07× faster |
| negative | 3 elements | 421.6 | 137.4 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 401.0 | 130.6 | 3.07× faster |
| integer operator.equal | 3 elements, int64 | 475.5 | 154.8 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,750.0 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 550.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,555.0 | 1,150.0 | 3.09× faster |
| where | 1,024 elements | 2,228.4 | 720.2 | 3.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,065.0 | 990.0 | 3.10× faster |
| Array method: prod | 3 elements | 683.5 | 220.5 | 3.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| abs | 3 elements | 427.9 | 138.0 | 3.10× faster |
| bool | scalar 3 | 281.0 | 90.5 | 3.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 715.0 | 230.0 | 3.11× faster |
| 3D vector absolute value | pre-existing rows | 409.0 | 131.4 | 3.11× faster |
| integer operator.less equal | 3 elements, int64 | 487.5 | 156.4 | 3.12× faster |
| copy | 1,024 elements | 892.5 | 286.0 | 3.12× faster |
| absolute | 3 elements | 425.6 | 136.3 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| random.rand | 1,024 elements | 7,614.0 | 2,418.5 | 3.15× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,560.0 | 2,080.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 2,060.0 | 650.0 | 3.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 350.0 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| argmin | 1,024 elements | 1,368.5 | 430.0 | 3.18× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| array equiv | 3 elements | 1,849.0 | 578.5 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,530.0 | 1,100.0 | 3.21× faster |
| operator.divmod | 1,024 elements | 9,319.8 | 2,903.9 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| integer operator.invert | 1,024 elements, int64 | 1,075.4 | 334.6 | 3.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,515.0 | 4,505.0 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,900.0 | 900.0 | 3.22× faster |
| integer operator.positive | 3 elements, int64 | 417.6 | 129.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| bool | scalar 1,024 | 289.0 | 89.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| take | 1,024 elements | 4,588.0 | 1,402.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| integer operator.negative | 3 elements, int64 | 447.5 | 136.6 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,425.0 | 2,865.0 | 3.29× faster |
| indices | 32 × 32 | 4,313.0 | 1,309.5 | 3.29× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,800.0 | 5,100.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: fromiter count | 512 Python integers | 8,770.0 | 2,660.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,500.0 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| integer divmod | 1,024 elements, int64 | 9,349.1 | 2,831.0 | 3.30× faster |
| 2D vector unary plus | pre-existing rows | 426.7 | 129.2 | 3.30× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,550.0 | 770.0 | 3.31× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 986.6 | 297.8 | 3.31× faster |
| integer operator.invert | 3 elements, int64 | 425.5 | 128.4 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 660.0 | 3.32× faster |
| squeeze | 1 × 3 | 367.0 | 110.5 | 3.32× faster |
| frombuffer.offset | 3 elements | 604.5 | 182.0 | 3.32× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 984.5 | 296.4 | 3.32× faster |
| sort | 3 elements, non-monotonic | 1,006.0 | 302.5 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,650.0 | 2,600.0 | 3.33× faster |
| bitwise xor | 1,024 elements | 1,134.6 | 340.8 | 3.33× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,224.0 | 367.6 | 3.33× faster |
| Arguments: index range | 512 × 3, float64 | 29,005.0 | 8,710.0 | 3.33× faster |
| Array method: all | 1,024 elements | 2,460.4 | 738.8 | 3.33× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,000.0 | 4,800.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| bincount | 1,024 elements | 1,602.0 | 480.0 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,100.0 | 5,100.0 | 3.35× faster |
| frombuffer.offset | 1,024 elements | 607.5 | 181.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,795.0 | 534.0 | 3.36× faster |
| divmod | 1,024 elements | 14,620.0 | 4,348.2 | 3.36× faster |
| fromiter | 1,024 elements | 18,045.5 | 5,362.0 | 3.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,022.0 | 303.1 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| isclose | 1,024 elements | 20,184.0 | 5,976.0 | 3.38× faster |
| bitwise and | 1,024 elements | 1,150.1 | 340.3 | 3.38× faster |
| unique: return counts | 512 elements | 14,665.0 | 4,325.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,600.0 | 4,600.0 | 3.39× faster |
| 3D vector unary plus | pre-existing rows | 435.7 | 128.4 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,005.0 | 296.1 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,415.0 | 710.0 | 3.40× faster |
| column stack | 3 elements | 2,241.0 | 656.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,300.0 | 380.0 | 3.42× faster |
| array equal | 3 elements | 1,488.5 | 435.0 | 3.42× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,540.0 | 450.0 | 3.42× faster |
| integer operator.absolute | 3 elements, int64 | 420.1 | 122.5 | 3.43× faster |
| integer add | 1,024 elements, int64 | 1,064.2 | 310.1 | 3.43× faster |
| array equiv | 1,024 elements | 2,827.5 | 823.0 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 998.7 | 290.3 | 3.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| eye | 32 × 32 | 1,639.0 | 475.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| count nonzero | 1,024 elements | 1,056.0 | 305.5 | 3.46× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,000.6 | 288.8 | 3.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 710.0 | 3.46× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,490.0 | 430.0 | 3.47× faster |
| Array method: min | 3 elements | 689.9 | 198.9 | 3.47× faster |
| integer multiply | 1,024 elements, int64 | 1,170.7 | 337.4 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,950.0 | 2,000.0 | 3.48× faster |
| linspace: dtype=float64 | 512 samples | 7,215.0 | 2,075.0 | 3.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,230.0 | 640.0 | 3.48× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,044.1 | 299.3 | 3.49× faster |
| bitwise or | 1,024 elements | 1,199.8 | 343.5 | 3.49× faster |
| Array method: max | 3 elements | 704.4 | 201.6 | 3.49× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 340.0 | 3.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| moveaxis | 1 × 3 | 2,453.5 | 699.5 | 3.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,200.4 | 2,337.2 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,038.4 | 295.6 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 996.2 | 283.5 | 3.51× faster |
| random.uniform | 1,024 elements | 9,380.5 | 2,665.5 | 3.52× faster |
| vstack | 1,024 elements | 3,455.0 | 980.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,005.0 | 285.0 | 3.53× faster |
| arange | 3 elements | 489.9 | 138.9 | 3.53× faster |
| diag | 3 elements | 1,300.0 | 367.5 | 3.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,490.0 | 420.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,001.6 | 282.1 | 3.55× faster |
| vecdot | 1,024 elements | 1,044.0 | 294.0 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.2 | 292.5 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 270.0 | 3.56× faster |
| diff | 3 elements | 2,177.5 | 611.0 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,255.7 | 2,315.7 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 398.5 | 111.5 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,035.2 | 289.2 | 3.58× faster |
| diag | 32 elements | 1,710.0 | 477.5 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,034.7 | 288.7 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,042.0 | 290.3 | 3.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,980.0 | 830.0 | 3.59× faster |
| operator.xor | 1,024 elements | 1,172.5 | 325.7 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| ptp | 1,024 elements | 2,979.5 | 827.5 | 3.60× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,565.0 | 2,100.0 | 3.60× faster |
| trace | 32 × 32 | 1,239.5 | 342.5 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,034.2 | 284.8 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| flatnonzero | 3 elements | 1,131.0 | 311.0 | 3.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,053.0 | 9,078.9 | 3.64× faster |
| linspace: dtype=bool | 512 samples | 8,150.0 | 2,235.0 | 3.65× faster |
| fliplr | 3 elements | 447.5 | 122.5 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,000.0 | 4,100.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 210.0 | 3.67× faster |
| moveaxis | 16 × 64 | 2,514.5 | 685.5 | 3.67× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,770.0 | 3,480.0 | 3.67× faster |
| Array method: sum | 1,024 elements | 984.4 | 267.9 | 3.67× faster |
| divmod | 3 elements | 1,163.6 | 316.5 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,700.0 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,100.0 | 570.0 | 3.68× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| cumsum | 1,024 elements | 3,903.0 | 1,057.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| fliplr | 1,024 elements | 452.0 | 122.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| random.rand | 3 elements | 717.5 | 193.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,600.0 | 3.72× faster |
| Output reuse: copysign | 8 × 3, float64 | 745.0 | 200.0 | 3.73× faster |
| ix  | 1,024 elements | 2,263.7 | 607.5 | 3.73× faster |
| ix  | 3 elements | 2,268.8 | 607.8 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,720.0 | 460.0 | 3.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,050.0 | 815.0 | 3.74× faster |
| amin | 1,024 elements | 1,586.5 | 423.8 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: sum | 512 × 3, float64 | 7,040.0 | 1,875.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,500.0 | 3.77× faster |
| 2D vector negation | pre-existing rows | 437.0 | 116.0 | 3.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,700.0 | 3,900.0 | 3.77× faster |
| 3D vector negation | pre-existing rows | 440.7 | 116.9 | 3.77× faster |
| Array protocol: iter | 1,024 int64 elements | 32,915.0 | 8,723.7 | 3.77× faster |
| linspace: dtype=int64 | 512 samples | 8,910.0 | 2,360.0 | 3.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,190.0 | 315.0 | 3.78× faster |
| Arguments: index range | 8 × 3, float64 | 2,380.0 | 630.0 | 3.78× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as right operand | 778.9 | 204.9 | 3.80× faster |
| linspace: retstep=True | 512 samples | 6,730.0 | 1,770.0 | 3.80× faster |
| intp | scalar 3 | 327.0 | 86.0 | 3.80× faster |
| allclose | 1,024 elements | 22,506.5 | 5,917.5 | 3.80× faster |
| vstack | 3 elements | 2,517.5 | 661.5 | 3.81× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 210.0 | 3.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| Array method: any | 3 elements | 1,515.5 | 397.5 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,350.0 | 3,500.0 | 3.81× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,490.0 | 390.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 777.9 | 203.4 | 3.82× faster |
| intp | scalar 1,024 | 327.0 | 85.5 | 3.82× faster |
| Arguments: take clip | 8 × 3, float64 | 1,190.0 | 310.0 | 3.84× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,500.0 | 390.0 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 795.4 | 206.8 | 3.85× faster |
| determinant | 32 × 32 | 10,175.0 | 2,645.0 | 3.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,620.0 | 1,200.0 | 3.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,650.0 | 3,800.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.0 | 940.0 | 3.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,800.0 | 725.0 | 3.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,820.0 | 730.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| take | 3 elements | 1,092.0 | 281.5 | 3.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,600.0 | 670.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| eye | 2 × 2 | 1,423.0 | 366.5 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,500.0 | 2,700.0 | 3.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 3,700.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,450.0 | 1,400.0 | 3.89× faster |
| copysign | 1,024 elements | 2,872.0 | 737.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| int64 | scalar 3 | 335.0 | 86.0 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 786.2 | 201.8 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 1,500.0 | 3.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 1,210.0 | 3.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,720.0 | 440.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,400.0 | 3.91× faster |
| int64 | scalar 1,024 | 332.5 | 85.0 | 3.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,830.0 | 1,740.0 | 3.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,220.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector addition | existing row, tuple as right operand | 817.4 | 207.6 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 779.0 | 197.7 | 3.94× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 1,900.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| clip | 1,024 elements | 3,033.0 | 767.3 | 3.95× faster |
| amax | 1,024 elements | 1,625.0 | 411.0 | 3.95× faster |
| integer operator.add | 1,024 elements, int64 | 1,188.4 | 300.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,950.0 | 1,500.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 3,900.0 | 3.97× faster |
| unique: return index | 512 elements | 17,030.0 | 4,270.0 | 3.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,750.0 | 940.0 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as left operand | 786.1 | 196.7 | 4.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,242.2 | 310.6 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 350.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 450.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| stack | 1,024 elements | 3,258.9 | 814.5 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 822.9 | 205.6 | 4.00× faster |
| Array protocol: iter | 3 int64 elements | 620.0 | 154.9 | 4.00× faster |
| diff | 1,024 elements | 2,824.0 | 705.5 | 4.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,248.9 | 311.6 | 4.01× faster |
| arange | 1,024 elements | 836.7 | 208.7 | 4.01× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,251.6 | 311.7 | 4.02× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 773.3 | 192.5 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,610.0 | 2,390.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,700.0 | 3,900.0 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 780.1 | 193.1 | 4.04× faster |
| linalg.det | 32 × 32 | 11,712.0 | 2,896.9 | 4.04× faster |
| distance | 1,024 elements | 3,041.7 | 751.0 | 4.05× faster |
| 2D vector addition | existing row, tuple as left operand | 798.2 | 197.0 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 1,900.0 | 4.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,500.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,200.0 | 4.06× faster |
| positive | 1,024 elements | 884.9 | 217.7 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 817.7 | 200.7 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 825.2 | 202.4 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 3,800.0 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,700.0 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 3,400.0 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 2,950.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,350.0 | 1,300.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| expand dims | 1,024 elements | 1,505.0 | 365.0 | 4.12× faster |
| array equal | 1,024 elements | 2,596.0 | 628.5 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| linspace: endpoint=False | 512 samples | 5,915.0 | 1,430.0 | 4.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 914.7 | 220.9 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 813.1 | 196.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| identity | 2 × 2 | 1,686.5 | 405.5 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 832.5 | 199.5 | 4.17× faster |
| trace | 1 × 3 | 1,248.5 | 299.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: searchsorted right | 8 elements | 1,130.0 | 270.0 | 4.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,675.0 | 400.0 | 4.19× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,550.0 | 370.0 | 4.19× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,450.0 | 3,200.0 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 185.0 | 4.22× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,250.0 | 770.0 | 4.22× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,200.0 | 4.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 836.5 | 197.6 | 4.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,150.0 | 3,100.0 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,830.0 | 1,135.0 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,320.0 | 310.0 | 4.26× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 300.0 | 4.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 560.0 | 4.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 3,700.0 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,450.0 | 4.28× faster |
| identity | 32 × 32 | 2,208.5 | 516.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,500.0 | 1,750.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 3,100.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,170.0 | 970.0 | 4.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 3,300.0 | 4.30× faster |
| rollaxis | 1 × 3 | 810.5 | 188.0 | 4.31× faster |
| ravel multi index | 3 elements | 1,144.5 | 265.0 | 4.32× faster |
| Output reuse: round | 512 × 3, float64 | 1,645.0 | 380.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,650.0 | 1,300.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,700.0 | 390.0 | 4.36× faster |
| broadcast arrays | 3 elements | 1,504.5 | 345.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 3,300.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,500.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| cross | 1,024 × 3 | 27,705.0 | 6,309.3 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,750.0 | 2,900.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,700.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 310.0 | 4.42× faster |
| meshgrid | two 32-element vectors | 14,746.0 | 3,331.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| degrees | 1,024 elements | 2,085.1 | 470.0 | 4.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| rad2deg | 1,024 elements | 2,078.5 | 467.4 | 4.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,050.0 | 4,700.0 | 4.48× faster |
| integer positive | 1,024 elements, int64 | 949.2 | 211.9 | 4.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,065.0 | 460.0 | 4.49× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 405.0 | 4.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,050.0 | 5,350.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 3,400.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,070.0 | 460.0 | 4.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 180.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.0 | 5,300.0 | 4.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,700.0 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,800.0 | 4.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 3,400.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,450.0 | 1,200.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,200.0 | 4.55× faster |
| vecdot | 3 elements | 866.5 | 190.5 | 4.55× faster |
| searchsorted | 1,024 elements | 15,698.5 | 3,448.5 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,295.0 | 1,600.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| isneginf | 1,024 elements | 2,743.5 | 597.5 | 4.59× faster |
| Output reuse: stack | 8 × 3, float64 | 2,850.0 | 620.0 | 4.60× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,480.0 | 2,060.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,150.0 | 900.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| prod | 1,024 elements | 2,590.5 | 559.5 | 4.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,690.0 | 365.0 | 4.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,050.0 | 3,250.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 950.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,650.0 | 1,000.0 | 4.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,600.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,750.0 | 4.65× faster |
| expand dims | 3 elements | 1,533.5 | 329.5 | 4.65× faster |
| broadcast arrays | 1,024 elements | 1,539.0 | 330.5 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 900.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| full like | 3 elements | 1,183.0 | 253.5 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,850.0 | 4,450.0 | 4.69× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,390.0 | 510.0 | 4.69× faster |
| full | 3 elements | 893.5 | 190.5 | 4.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,880.0 | 400.0 | 4.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 2,700.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 4,600.0 | 4.72× faster |
| broadcast shapes | 1,024 elements | 1,388.0 | 293.5 | 4.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,925.0 | 1,460.0 | 4.74× faster |
| all | 1,024 elements | 3,422.8 | 720.8 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,600.0 | 1,800.0 | 4.78× faster |
| rollaxis | 16 × 64 | 875.0 | 182.5 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,400.0 | 4.80× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,770.0 | 4,330.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 750.0 | 4.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 600.0 | 4.80× faster |
| nonzero | 1,024 elements | 4,546.5 | 947.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,910.0 | 1,640.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 2,600.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| interp | 3 elements | 1,073.5 | 221.0 | 4.86× faster |
| integer true divide | 3 elements, int64 | 1,058.4 | 217.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,510.0 | 310.0 | 4.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| integer operator.positive | 1,024 elements, int64 | 946.3 | 193.4 | 4.89× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,100.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| interp.unordered | 3 elements | 989.0 | 200.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,500.0 | 4.93× faster |
| broadcast shapes | 3 elements | 1,376.5 | 279.0 | 4.93× faster |
| matmul | 3 elements | 951.9 | 192.9 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.0 | 1,700.0 | 4.94× faster |
| flatnonzero | 1,024 elements | 5,048.5 | 1,021.0 | 4.94× faster |
| isposinf | 1,024 elements | 3,203.5 | 647.5 | 4.95× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,980.0 | 400.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,450.0 | 1,500.0 | 4.97× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,550.0 | 2,120.0 | 4.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,400.0 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,290.0 | 660.0 | 4.98× faster |
| full like | 1,024 elements | 1,496.5 | 300.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 4,200.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| right shift | 1,024 elements | 1,962.7 | 391.8 | 5.01× faster |
| full | 1,024 elements | 1,203.0 | 240.0 | 5.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,200.0 | 5.02× faster |
| integer divide | 3 elements, int64 | 1,099.6 | 218.7 | 5.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,510.0 | 300.0 | 5.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,150.0 | 4,200.0 | 5.04× faster |
| stack | 3 elements | 2,500.7 | 496.3 | 5.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 1,100.0 | 5.05× faster |
| broadcast to | 3 elements | 2,434.5 | 482.5 | 5.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 4,300.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,200.0 | 5.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,570.0 | 700.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| around | 1,024 elements | 1,785.5 | 349.0 | 5.12× faster |
| broadcast to | 1,024 elements | 2,517.5 | 491.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,000.0 | 1,750.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: std | 512 × 3, float64 | 28,600.0 | 5,520.0 | 5.18× faster |
| outer | 1,024 elements | 17,051.5 | 3,288.5 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| hstack | 1,024 elements | 2,479.3 | 475.9 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| Arguments: var correction | 512 × 3, float64 | 27,700.0 | 5,310.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: unique equal nan | 512 elements | 14,310.0 | 2,730.0 | 5.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| in-place bitwise xor | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,565.0 | 5,615.0 | 5.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.0 | 660.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 911.3 | 172.3 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: std correction | 512 × 3, float64 | 28,955.0 | 5,450.0 | 5.31× faster |
| where | 3 elements | 993.9 | 186.4 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,800.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| fabs | 1,024 elements | 2,544.0 | 476.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,400.0 | 5.36× faster |
| searchsorted | 3 elements | 1,100.0 | 205.0 | 5.37× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 490.0 | 5.37× faster |
| Output reuse: mean | 512 × 3, float64 | 10,130.0 | 1,880.0 | 5.39× faster |
| Array protocol: repr | 1,024 int64 elements | 33,823.5 | 6,273.8 | 5.39× faster |
| Output reuse: var | 512 × 3, float64 | 28,240.0 | 5,235.0 | 5.39× faster |
| operator.right shift | 1,024 elements | 2,015.6 | 373.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| hypot | 1,024 elements | 5,377.4 | 995.6 | 5.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,585.0 | 660.0 | 5.43× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 2,300.0 | 5.43× faster |
| Output reuse: stack | 512 × 3, float64 | 7,460.0 | 1,370.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,485.0 | 820.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,400.0 | 1,900.0 | 5.47× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.0 | 190.0 | 5.47× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,670.0 | 5,230.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Array method: mean | 1,024 elements | 2,989.0 | 542.0 | 5.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,465.0 | 5,160.0 | 5.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,700.0 | 5.52× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,540.0 | 460.0 | 5.52× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,275.0 | 5,470.0 | 5.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 3,300.0 | 5.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,275.0 | 1,125.0 | 5.58× faster |
| integer operator.true divide | 3 elements, int64 | 1,083.2 | 194.1 | 5.58× faster |
| argmax | 3 elements | 1,040.0 | 186.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| repeat | 3 elements | 1,135.0 | 201.5 | 5.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,070.0 | 1,255.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,570.0 | 810.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 1,300.0 | 5.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,750.0 | 5.67× faster |
| argmin | 3 elements | 1,096.0 | 193.0 | 5.68× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,950.0 | 2,800.0 | 5.70× faster |
| Arguments: take clip | 512 × 3, float64 | 6,225.0 | 1,085.0 | 5.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,160.0 | 550.0 | 5.75× faster |
| argsort | 3 elements, non-monotonic | 1,257.5 | 218.5 | 5.76× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,630.0 | 630.0 | 5.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,800.0 | 5.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,095.0 | 2,090.0 | 5.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 770.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 2,800.0 | 5.80× faster |
| interp | 1,024 elements | 8,158.0 | 1,402.5 | 5.82× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,395.0 | 1,615.0 | 5.82× faster |
| 2D vector cross product | pre-existing rows | 475.6 | 81.6 | 5.83× faster |
| sum | 1,024 elements | 1,709.4 | 293.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,750.0 | 2,700.0 | 5.83× faster |
| std | 1,024 elements | 12,510.0 | 2,143.5 | 5.84× faster |
| repeat | 1,024 elements | 7,065.0 | 1,210.0 | 5.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,225.0 | 2,930.0 | 5.88× faster |
| round | 1,024 elements | 1,752.4 | 297.6 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,600.0 | 1,800.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| left shift | 1,024 elements | 1,659.7 | 278.2 | 5.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,150.0 | 1,700.0 | 5.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| meshgrid | two 3-element vectors | 12,710.0 | 2,115.5 | 6.01× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,395.0 | 12,300.0 | 6.05× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,260.0 | 1,200.0 | 6.05× faster |
| around | 3 elements | 1,210.0 | 199.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: amin | 8 × 3, float64 | 2,140.0 | 350.0 | 6.11× faster |
| random.randint | 1,024 elements | 12,826.0 | 2,096.5 | 6.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,700.0 | 6.15× faster |
| split | 1,024 elements | 8,114.5 | 1,316.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,402.0 | 3,464.0 | 6.18× faster |
| Array method: all | 3 elements | 1,245.4 | 201.4 | 6.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,960.0 | 3,060.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: amax | 8 × 3, float64 | 2,170.0 | 350.0 | 6.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,831.5 | 4,159.5 | 6.21× faster |
| ravel multi index | 1,024 elements | 6,265.5 | 1,008.5 | 6.21× faster |
| split | 3 elements | 7,119.0 | 1,145.5 | 6.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| array split | 1,024 elements | 7,417.5 | 1,192.0 | 6.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,580.0 | 11,165.0 | 6.23× faster |
| Array method: sum | 3 elements | 676.9 | 108.6 | 6.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,500.0 | 12,090.0 | 6.24× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,500.0 | 240.0 | 6.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,580.0 | 725.0 | 6.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| array | 1,024 elements | 36,994.5 | 5,824.1 | 6.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,450.0 | 700.0 | 6.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,760.0 | 590.0 | 6.37× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,685.0 | 10,460.0 | 6.38× faster |
| Output reuse: round | 8 × 3, float64 | 1,085.0 | 170.0 | 6.38× faster |
| radians | 1,024 elements | 2,088.0 | 326.3 | 6.40× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,300.0 | 1,600.0 | 6.44× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 230.0 | 6.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,230.0 | 960.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 200.0 | 6.50× faster |
| operator.matmul | 3 elements | 947.0 | 144.5 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,500.0 | 1,600.0 | 6.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,400.0 | 2,800.0 | 6.57× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,700.0 | 6.59× faster |
| Output reuse: prod | 512 × 3, float64 | 6,400.0 | 970.0 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,500.0 | 6.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,750.0 | 2,830.0 | 6.63× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| operator.left shift | 1,024 elements | 1,783.3 | 268.2 | 6.65× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,650.0 | 2,800.0 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,940.0 | 1,040.0 | 6.67× faster |
| deg2rad | 1,024 elements | 2,102.6 | 315.0 | 6.67× faster |
| zeros like: dtype=float | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,080.0 | 460.0 | 6.70× faster |
| array split | 3 elements | 6,618.0 | 983.0 | 6.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,450.0 | 1,700.0 | 6.74× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| argwhere | 1,024 elements | 7,530.2 | 1,112.4 | 6.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,370.0 | 940.0 | 6.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,100.0 | 3,850.0 | 6.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 3,000.0 | 6.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,140.0 | 460.0 | 6.83× faster |
| nansum | 1,024 elements, finite/NaN | 10,220.0 | 1,488.0 | 6.87× faster |
| Array method: mean | 3 elements | 2,550.5 | 370.5 | 6.88× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,580.0 | 520.0 | 6.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,930.0 | 280.0 | 6.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,490.0 | 360.0 | 6.92× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,600.0 | 6.92× faster |
| Array method: any | 1,024 elements | 2,745.0 | 396.0 | 6.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,500.0 | 2,800.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,060.0 | 860.0 | 7.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,200.0 | 3,000.0 | 7.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 1,400.0 | 7.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,230.0 | 590.0 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: unique options | 512 elements | 33,115.0 | 4,565.0 | 7.25× faster |
| ones | 1,024 elements | 1,383.4 | 190.5 | 7.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,870.0 | 4,800.0 | 7.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,895.0 | 810.0 | 7.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,200.0 | 850.0 | 7.29× faster |
| prod | 3 elements | 1,400.0 | 190.0 | 7.37× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,750.0 | 3,900.0 | 7.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| cos | 1,024 elements | 4,333.3 | 587.2 | 7.38× faster |
| ones like | 1,024 elements | 1,737.5 | 234.0 | 7.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,135.0 | 690.0 | 7.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,300.0 | 7.45× faster |
| Output reuse: prod | 8 × 3, float64 | 1,940.0 | 260.0 | 7.46× faster |
| sin | 1,024 elements | 4,349.3 | 581.7 | 7.48× faster |
| ones like | 3 elements | 1,396.0 | 186.5 | 7.49× faster |
| inner | 3 elements | 1,014.5 | 135.0 | 7.51× faster |
| zeros like | 1,024 elements | 1,443.3 | 192.0 | 7.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,230.0 | 690.0 | 7.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,165.0 | 800.0 | 7.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,750.0 | 3,200.0 | 7.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,190.0 | 410.0 | 7.78× faster |
| round | 3 elements | 1,165.3 | 149.6 | 7.79× faster |
| cumsum | 3 elements | 1,536.0 | 194.0 | 7.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,830.0 | 230.0 | 7.96× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,270.0 | 410.0 | 7.98× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 1,600.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,080.0 | 260.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,200.0 | 8.03× faster |
| isneginf | 3 elements | 1,484.0 | 184.5 | 8.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,245.0 | 400.0 | 8.11× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,835.0 | 960.0 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,050.0 | 3,300.0 | 8.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,050.0 | 250.0 | 8.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,600.0 | 560.0 | 8.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,890.0 | 230.0 | 8.22× faster |
| Output reuse: all | 8 × 3, float64 | 2,145.0 | 260.0 | 8.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,285.0 | 640.0 | 8.26× faster |
| Arguments: interp period | 8 elements | 10,935.0 | 1,320.0 | 8.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 600.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 347,135.0 | 41,460.0 | 8.37× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,180.0 | 610.0 | 8.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| ones | 3 elements | 1,057.3 | 123.0 | 8.60× faster |
| mean | 1,024 elements | 3,360.0 | 390.5 | 8.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,700.0 | 8.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 190.0 | 8.74× faster |
| random.uniform | 3 elements | 2,106.5 | 241.0 | 8.74× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 200.0 | 8.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,995.0 | 2,730.0 | 8.79× faster |
| any | 3 elements | 2,157.0 | 245.0 | 8.80× faster |
| indices | 2 × 2 | 3,010.0 | 341.5 | 8.81× faster |
| clip | 3 elements | 2,235.3 | 251.5 | 8.89× faster |
| ptp | 3 elements | 2,420.5 | 269.5 | 8.98× faster |
| hstack | 3 elements | 1,807.9 | 200.9 | 9.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 160.0 | 9.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,540.0 | 610.0 | 9.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| zeros like | 3 elements | 1,169.8 | 127.6 | 9.17× faster |
| Output reuse: any | 8 × 3, float64 | 2,230.0 | 240.0 | 9.29× faster |
| dot | 3 elements | 783.1 | 83.8 | 9.34× faster |
| linspace | 1,024 elements | 6,864.3 | 734.3 | 9.35× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.0 | 200.0 | 9.35× faster |
| amax | 3 elements | 1,351.6 | 143.4 | 9.43× faster |
| amin | 3 elements | 1,346.4 | 142.4 | 9.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,600.0 | 9.50× faster |
| diagflat | 32 elements | 5,182.5 | 545.5 | 9.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,610.0 | 590.0 | 9.51× faster |
| Output reuse: take | 512 × 3, float64 | 5,900.0 | 620.0 | 9.52× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,920.0 | 200.0 | 9.60× faster |
| interp.periodic | 3 elements | 11,415.0 | 1,188.0 | 9.61× faster |
| 3D vector dot product | pre-existing rows | 766.0 | 79.7 | 9.61× faster |
| outer | 3 elements | 2,242.0 | 231.5 | 9.68× faster |
| 2D vector dot product | pre-existing rows | 764.3 | 78.9 | 9.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,405.0 | 450.0 | 9.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| tile | 1,024 elements | 3,605.0 | 366.0 | 9.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,510.0 | 550.0 | 10.02× faster |
| unique: return index | 8 elements | 6,290.0 | 620.0 | 10.15× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,550.0 | 10.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,700.0 | 10.24× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,655.0 | 650.0 | 10.24× faster |
| cumprod | 3 elements | 1,535.6 | 148.5 | 10.34× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,200.0 | 400.0 | 10.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,850.0 | 1,700.0 | 10.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| diagflat | 3 elements | 4,660.5 | 443.0 | 10.52× faster |
| tan | 1,024 elements | 6,432.1 | 611.0 | 10.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,600.0 | 10.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,220.0 | 210.0 | 10.57× faster |
| arccos | 1,024 elements | 6,698.4 | 628.4 | 10.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,600.0 | 10.69× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,685.0 | 530.0 | 10.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 400.0 | 10.75× faster |
| linspace: dtype=int64 | 8 samples | 7,210.0 | 670.0 | 10.76× faster |
| sum | 3 elements | 1,393.7 | 129.4 | 10.77× faster |
| Output reuse: all | 512 × 3, float64 | 9,600.0 | 890.0 | 10.79× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,325.0 | 5,250.0 | 10.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,955.0 | 2,000.0 | 10.98× faster |
| isposinf | 3 elements | 1,901.5 | 173.0 | 10.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,815.0 | 5,420.0 | 11.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,285.0 | 5,190.0 | 11.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,575.0 | 2,030.0 | 11.12× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,800.0 | 2,400.0 | 11.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,595.0 | 5,510.0 | 11.18× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,245.0 | 200.0 | 11.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,005.0 | 1,960.0 | 11.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,815.0 | 160.0 | 11.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 4,800.0 | 11.38× faster |
| linspace: dtype=float64 | 8 samples | 6,285.0 | 550.0 | 11.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,990.0 | 5,335.0 | 11.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,800.0 | 5,300.0 | 11.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,340.0 | 290.0 | 11.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,810.0 | 5,170.0 | 11.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,265.0 | 280.0 | 11.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,100.0 | 2,400.0 | 11.71× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,735.0 | 5,180.0 | 11.72× faster |
| squared length | 3 elements | 836.8 | 71.2 | 11.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 4,700.0 | 11.77× faster |
| nansum | 3 elements, finite/NaN | 4,409.0 | 366.5 | 12.03× faster |
| 2D vector squared length | pre-existing rows | 835.5 | 69.4 | 12.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,840.0 | 400.0 | 12.10× faster |
| 3D vector squared length | pre-existing rows | 851.8 | 70.2 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,830.0 | 230.0 | 12.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,690.0 | 380.0 | 12.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,665.0 | 1,500.0 | 12.44× faster |
| linspace: dtype=bool | 8 samples | 6,870.0 | 540.0 | 12.72× faster |
| unique: axis=0, return counts | 512 × 2 | 264,085.0 | 20,575.0 | 12.84× faster |
| mean | 3 elements | 2,888.0 | 222.5 | 12.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 1,000.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 1,800.0 | 13.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,490.0 | 560.0 | 13.38× faster |
| random.seed | seed value | 1,432.5 | 106.0 | 13.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| all | 3 elements | 2,122.0 | 149.8 | 14.17× faster |
| linspace: endpoint=False | 8 samples | 5,390.0 | 380.0 | 14.18× faster |
| unravel index | 1,024 elements | 15,585.5 | 1,097.0 | 14.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| any | 1,024 elements | 3,498.5 | 245.0 | 14.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,750.0 | 1,100.0 | 14.32× faster |
| linspace: retstep=True | 8 samples | 5,730.0 | 400.0 | 14.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 1,000.0 | 14.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 25,900.0 | 1,800.0 | 14.39× faster |
| unique: axis=0, return index | 512 × 2 | 293,820.0 | 20,380.0 | 14.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,905.0 | 4,080.0 | 14.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 312,980.0 | 21,035.0 | 14.88× faster |
| tile | 3 elements | 3,051.5 | 205.0 | 14.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,765.0 | 250.0 | 15.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,450.0 | 1,000.0 | 15.45× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,990.0 | 3,890.0 | 15.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,120.0 | 3,830.0 | 15.70× faster |
| 2D vector distance | pre-existing rows | 2,116.9 | 134.5 | 15.74× faster |
| distance | 3 elements | 2,265.3 | 143.4 | 15.80× faster |
| 3D vector distance | pre-existing rows | 2,150.8 | 135.8 | 15.84× faster |
| Output reuse: mean | 8 × 3, float64 | 4,595.0 | 290.0 | 15.84× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,580.0 | 3,790.0 | 15.98× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| 3D vector length (norm) | pre-existing rows | 1,469.4 | 91.0 | 16.15× faster |
| squared distance | 3 elements | 1,476.1 | 90.8 | 16.26× faster |
| roll | 1,024 elements | 8,249.0 | 503.0 | 16.40× faster |
| 2D vector length (norm) | pre-existing rows | 1,456.9 | 88.4 | 16.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,140.0 | 190.0 | 16.53× faster |
| argwhere | 3 elements | 2,573.4 | 154.2 | 16.69× faster |
| 3D vector squared distance | pre-existing rows | 1,448.0 | 86.5 | 16.74× faster |
| linalg.norm | 3 elements | 1,558.6 | 92.6 | 16.83× faster |
| random.randint | 3 elements | 5,048.0 | 298.5 | 16.91× faster |
| Output reuse: any | 512 × 3, float64 | 8,885.0 | 525.0 | 16.92× faster |
| 2D vector squared distance | pre-existing rows | 1,433.1 | 84.6 | 16.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| unique | 1,024 elements | 14,076.0 | 812.6 | 17.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,505.0 | 1,000.0 | 17.50× faster |
| determinant | 3 × 3 | 3,203.2 | 182.5 | 17.55× faster |
| linalg.det | 3 × 3 | 3,247.8 | 182.5 | 17.80× faster |
| Output reuse: var | 8 × 3, float64 | 10,930.0 | 610.0 | 17.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| nanmax | 3 elements, finite/NaN | 2,888.5 | 154.5 | 18.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| normalize | 3 elements | 2,488.2 | 131.8 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 800.0 | 19.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 300.0 | 19.00× faster |
| nanmin | 3 elements, finite/NaN | 3,069.5 | 160.0 | 19.18× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,070.0 | 210.0 | 19.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,800.0 | 700.0 | 19.71× faster |
| 3D vector normalization | pre-existing rows | 2,471.1 | 125.3 | 19.72× faster |
| Output reuse: std | 8 × 3, float64 | 11,570.0 | 575.0 | 20.12× faster |
| 2D vector normalization | pre-existing rows | 2,483.4 | 123.4 | 20.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,150.0 | 600.0 | 20.25× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,550.0 | 2,840.0 | 20.26× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,685.0 | 3,590.0 | 20.53× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,095.0 | 3,675.0 | 20.71× faster |
| unique: return counts | 8 elements | 11,320.0 | 540.0 | 20.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,850.0 | 700.0 | 21.21× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,730.0 | 270.0 | 21.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,540.0 | 210.0 | 21.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,200.0 | 700.0 | 21.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,810.0 | 2,570.0 | 21.72× faster |
| roll | 3 elements | 8,436.0 | 388.0 | 21.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,725.0 | 3,710.0 | 22.03× faster |
| linspace | 3 elements | 5,586.4 | 249.5 | 22.39× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,500.0 | 600.0 | 22.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,560.0 | 2,500.0 | 22.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,130.0 | 2,520.0 | 23.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,845.0 | 895.0 | 23.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,250.0 | 650.0 | 23.46× faster |
| Arguments: unique equal nan | 8 elements | 10,340.0 | 440.0 | 23.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,035.0 | 450.0 | 24.52× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,820.0 | 3,440.0 | 24.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Arguments: unique options | 8 elements | 19,120.0 | 760.0 | 25.16× faster |
| Arguments: var correction | 8 × 3, float64 | 10,845.0 | 420.0 | 25.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,885.0 | 460.0 | 25.84× faster |
| Array protocol: contains | 3 int64 elements | 1,865.9 | 72.1 | 25.88× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,100.0 | 420.0 | 26.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,300.0 | 500.0 | 26.60× faster |
| Arguments: std correction | 8 × 3, float64 | 11,430.0 | 410.0 | 27.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,535.0 | 410.0 | 28.13× faster |
| unique | 3 elements | 8,100.0 | 267.4 | 30.29× faster |
| std | 3 elements | 10,748.0 | 318.5 | 33.75× faster |
| isclose | 3 elements | 15,673.5 | 431.5 | 36.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,605.0 | 940.0 | 47.45× faster |
| unique: axis=0, return index | 8 × 2 | 35,650.0 | 650.0 | 54.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,625.0 | 900.0 | 59.58× faster |
| unique: axis=0, return counts | 8 × 2 | 42,645.0 | 660.0 | 64.61× faster |
| allclose | 3 elements | 17,802.0 | 268.0 | 66.43× faster |
| cross | 3 elements | 17,885.0 | 141.2 | 126.66× faster |
| 3D vector cross product | pre-existing rows | 17,535.0 | 133.7 | 131.15× faster |
| Array protocol: repr | 3 int64 elements | 22,678.0 | 105.8 | 214.35× faster |
| coplanar | 4 points | 26,452.0 | 66.0 | 400.79× faster |
| coplanar | 1,024 points | 1,584,926.5 | 2,123.5 | 746.37× faster |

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
