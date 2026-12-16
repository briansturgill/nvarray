# nvarray full benchmark (amd64, windows)

**2026-12-16 04:37 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.31× faster** · Average nvarray vs NumPy: **5.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 93.0 | 97.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 95.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 95.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,250.0 | 7,260.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 50.8 | 50.7 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.7 | 51.4 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,895.0 | 9,820.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,415.0 | 18,890.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 26,265.0 | 25,420.0 | 1.03× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,235.0 | 25,300.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 271.2 | 260.6 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 12,720.0 | 12,200.0 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,280.0 | 8,900.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 100.2 | 94.9 | 1.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,960.0 | 11,265.0 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,220.0 | 7,700.0 | 1.07× faster |
| arcsin | 1,024 elements | 6,840.5 | 6,310.5 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,030.0 | 8,325.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,300.0 | 8,460.0 | 1.10× faster |
| Array method: tolist | 3 elements | 136.0 | 123.6 | 1.10× faster |
| log2 | 1,024 elements | 9,059.0 | 8,212.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,306.0 | 5,711.5 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 6,260.0 | 5,635.0 | 1.11× faster |
| sinh | 1,024 elements | 8,618.0 | 7,751.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,850.0 | 7,010.0 | 1.12× faster |
| arcsinh | 1,024 elements | 18,930.0 | 16,850.5 | 1.12× faster |
| Output reuse: log | 512 × 3, float64 | 8,180.0 | 7,275.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,267.5 | 79,250.0 | 1.13× faster |
| log1p | 1,024 elements | 7,862.0 | 6,977.0 | 1.13× faster |
| log | 1,024 elements | 5,763.5 | 5,108.5 | 1.13× faster |
| log10 | 1,024 elements | 6,051.5 | 5,352.0 | 1.13× faster |
| Output reuse: cos | 512 × 3, float64 | 4,300.0 | 3,780.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 326.2 | 285.4 | 1.14× faster |
| sin out | 512 elements | 2,950.0 | 2,580.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,448.5 | 67,727.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,102.0 | 14,553.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,645.5 | 58,327.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,738.1 | 2,311.1 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,330.0 | 22,055.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.5 | 180.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,673.5 | 46,447.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| arctan | 1,024 elements | 6,055.0 | 4,968.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 247.5 | 203.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: transpose | 3 elements | 247.5 | 202.5 | 1.22× faster |
| exp | 1,024 elements | 5,878.5 | 4,792.5 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,230.0 | 10,785.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 220.3 | 179.1 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,465.0 | 10,895.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 820.0 | 650.0 | 1.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,800.0 | 1.26× faster |
| Output reuse: sin | 512 × 3, float64 | 4,755.0 | 3,715.0 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,450.0 | 1.30× faster |
| fmax | 1,024 elements | 882.0 | 675.5 | 1.31× faster |
| integer operator.invert | 1,024 elements, int64 | 1,082.1 | 819.9 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.0 | 129.0 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,800.0 | 1.36× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,700.0 | 1,250.0 | 1.36× faster |
| Array method: reshape | 3 elements | 215.5 | 158.3 | 1.36× faster |
| fmin | 1,024 elements | 871.0 | 635.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,600.0 | 1.38× faster |
| floor | 1,024 elements | 716.7 | 516.9 | 1.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,300.0 | 3,100.0 | 1.39× faster |
| float64 | scalar 1,024 | 128.0 | 92.0 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 560.0 | 1.39× faster |
| ceil | 1,024 elements | 717.8 | 514.3 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: floor | 512 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,990.0 | 18,390.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,900.0 | 1.41× faster |
| maximum | 1,024 elements | 833.5 | 589.3 | 1.41× faster |
| fmin.different | 1,024 elements | 836.0 | 590.5 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| divide | 1,024 elements | 1,017.0 | 715.5 | 1.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,180.0 | 2,940.0 | 1.42× faster |
| isnan | 1,024 elements | 719.5 | 504.0 | 1.43× faster |
| float64 | scalar 3 | 128.5 | 90.0 | 1.43× faster |
| minimum | 1,024 elements | 837.4 | 586.3 | 1.43× faster |
| true divide | 1,024 elements | 1,018.3 | 711.7 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,393.8 | 2,367.9 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 820.0 | 570.0 | 1.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,500.0 | 1.46× faster |
| logical not | 1,024 elements | 1,181.7 | 807.3 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,290.0 | 1,560.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,450.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 2,700.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,350.0 | 1.49× faster |
| power | 3 elements | 482.2 | 323.2 | 1.49× faster |
| pow | 3 elements | 484.8 | 324.2 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| in-place floor divide | 1,024 elements | 2,650.0 | 1,750.0 | 1.51× faster |
| sqrt | 1,024 elements | 1,172.3 | 768.9 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 770.0 | 1.53× faster |
| atleast 1d | 3 elements | 302.0 | 197.0 | 1.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 800.0 | 1.54× faster |
| atleast 1d | 1,024 elements | 302.0 | 196.0 | 1.54× faster |
| add | 3 elements | 434.5 | 281.6 | 1.54× faster |
| multiply | 3 elements | 432.2 | 279.7 | 1.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,175.0 | 18,780.0 | 1.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 800.0 | 1.56× faster |
| iterable | 1,024 elements | 134.0 | 85.5 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.0 | 890.0 | 1.57× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| trunc | 1,024 elements | 789.0 | 500.5 | 1.58× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,760.0 | 1,750.0 | 1.58× faster |
| iterable | 3 elements | 136.5 | 86.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,850.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 395.0 | 250.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 835.9 | 524.7 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| subtract | 3 elements | 432.2 | 271.0 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: clip | 512 × 3, float64 | 2,840.0 | 1,770.0 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,800.0 | 1.61× faster |
| logical xor | 1,024 elements | 2,147.3 | 1,336.2 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 868.0 | 539.2 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 148.6 | 92.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 267.5 | 165.5 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 267.5 | 165.5 | 1.62× faster |
| ndim | 1,024 elements | 320.5 | 197.5 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,630.0 | 1,000.0 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| negative | 1,024 elements | 687.0 | 418.3 | 1.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,070.0 | 3,690.0 | 1.64× faster |
| copy | 3 elements | 538.0 | 327.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,450.0 | 3,300.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 875.0 | 1.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 2,200.0 | 1.66× faster |
| Array method: ravel | 3 elements | 145.1 | 87.4 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| mod | 3 elements | 470.4 | 281.7 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 3,800.0 | 1.67× faster |
| remainder | 3 elements | 471.8 | 281.4 | 1.68× faster |
| isfinite | 1,024 elements | 768.5 | 455.5 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| round.decimals | 1,024 elements | 3,907.0 | 2,306.5 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,600.0 | 940.0 | 1.70× faster |
| abs | 1,024 elements | 708.8 | 416.2 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,900.0 | 15,200.0 | 1.70× faster |
| ndim | 3 elements | 210.5 | 123.5 | 1.70× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| sign | 1,024 elements | 1,567.1 | 914.3 | 1.71× faster |
| absolute | 1,024 elements | 709.1 | 413.7 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,900.0 | 15,100.0 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 790.0 | 460.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,595.0 | 7,230.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,550.0 | 15,200.0 | 1.75× faster |
| nvarray | 3 elements | 191.3 | 109.5 | 1.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,230.0 | 14,995.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| empty | 3 elements | 188.6 | 107.5 | 1.75× faster |
| zeros | 3 elements | 182.6 | 103.9 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,055.0 | 15,370.0 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,035.0 | 7,405.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,148.3 | 2,355.3 | 1.76× faster |
| logical or | 1,024 elements | 1,583.9 | 898.9 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,150.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,628.4 | 1,484.2 | 1.77× faster |
| integer true divide | 1,024 elements, int64 | 2,632.9 | 1,485.4 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| around.decimals | 1,024 elements | 4,266.5 | 2,403.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,100.0 | 14,700.0 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 461.3 | 259.8 | 1.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 3,200.0 | 1.78× faster |
| fabs | 3 elements | 426.5 | 238.5 | 1.79× faster |
| Output reuse: isfinite | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| zeros | 1,024 elements | 318.3 | 177.5 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,766.6 | 3,742.2 | 1.81× faster |
| linalg.norm | 1,024 elements | 1,589.8 | 878.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,350.0 | 2,400.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 49,150.0 | 27,100.0 | 1.81× faster |
| trunc | 3 elements | 418.0 | 230.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 400.0 | 220.0 | 1.82× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| arctan | 3 elements | 412.0 | 225.5 | 1.83× faster |
| interp.periodic | 1,024 elements | 51,637.5 | 28,251.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,089.0 | 595.1 | 1.83× faster |
| divide | 3 elements | 416.1 | 227.1 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,600.0 | 3,600.0 | 1.83× faster |
| signbit | 1,024 elements | 733.5 | 399.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,100.0 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 460.8 | 250.6 | 1.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,688.0 | 1,461.6 | 1.84× faster |
| logical and | 1,024 elements | 1,578.7 | 858.4 | 1.84× faster |
| true divide | 3 elements | 417.9 | 227.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| size | 1,024 elements | 241.0 | 130.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 540.0 | 1.85× faster |
| floor divide | 3 elements | 471.6 | 254.5 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,250.0 | 14,150.0 | 1.86× faster |
| var | 1,024 elements | 12,068.5 | 6,502.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| flip | 3 elements | 521.0 | 280.5 | 1.86× faster |
| flip | 1,024 elements | 521.0 | 280.5 | 1.86× faster |
| fmax | 3 elements | 459.0 | 247.0 | 1.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 461.0 | 248.0 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 370.0 | 1.86× faster |
| 3D vector addition | pre-existing rows | 459.1 | 246.1 | 1.87× faster |
| Array method: min | 1,024 elements | 890.6 | 477.2 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 455.0 | 243.4 | 1.87× faster |
| empty like | 3 elements | 332.5 | 177.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| integer abs | 1,024 elements, int64 | 1,092.8 | 581.9 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,300.0 | 1.88× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 580.0 | 1.88× faster |
| square | 3 elements | 428.5 | 228.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| integer absolute | 1,024 elements, int64 | 1,093.4 | 579.9 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| mod | 1,024 elements | 14,780.0 | 7,822.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,850.0 | 1.89× faster |
| Output reuse: isinf | 512 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| remainder | 1,024 elements | 14,928.0 | 7,880.5 | 1.89× faster |
| size | 3 elements | 248.5 | 131.0 | 1.90× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,075.0 | 11,620.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,500.0 | 5,000.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,750.0 | 5,100.0 | 1.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,050.0 | 2,640.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,630.5 | 1,892.2 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,450.0 | 12,200.0 | 1.92× faster |
| sinh | 3 elements | 431.0 | 224.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,203.2 | 1,144.3 | 1.93× faster |
| integer remainder | 1,024 elements, int64 | 8,177.8 | 4,244.9 | 1.93× faster |
| integer mod | 1,024 elements, int64 | 8,183.7 | 4,247.6 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| diagonal | 32 × 32 | 730.5 | 378.5 | 1.93× faster |
| isscalar | 3 elements | 659.0 | 341.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,900.0 | 13,400.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,212.8 | 1,144.2 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,196.7 | 4,238.2 | 1.93× faster |
| fmin | 3 elements | 479.0 | 247.5 | 1.94× faster |
| isscalar | 1,024 elements | 645.0 | 333.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| less equal | 1,024 elements | 725.7 | 372.6 | 1.95× faster |
| nvarray | 1,024 elements | 338.1 | 173.4 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| diagonal | 1 × 3 | 704.5 | 360.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,440.0 | 2,780.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,650.0 | 13,100.0 | 1.96× faster |
| not equal | 1,024 elements | 739.8 | 374.2 | 1.98× faster |
| multiply | 1,024 elements | 789.2 | 399.1 | 1.98× faster |
| Output reuse: add | 512 × 3, float64 | 1,020.0 | 515.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,000.0 | 11,600.0 | 1.98× faster |
| add | 1,024 elements | 797.2 | 401.5 | 1.99× faster |
| empty | 1,024 elements | 237.0 | 119.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,300.0 | 13,200.0 | 1.99× faster |
| Array method: max | 1,024 elements | 900.6 | 450.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| var | 3 elements | 9,955.0 | 4,974.0 | 2.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,605.0 | 800.0 | 2.01× faster |
| arcsinh | 3 elements | 478.5 | 238.0 | 2.01× faster |
| integer add | 3 elements, int64 | 425.4 | 211.5 | 2.01× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 3,200.0 | 2.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,250.0 | 14,500.0 | 2.02× faster |
| integer operator.power | 1,024 elements, int64 | 2,291.1 | 1,132.9 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,900.0 | 12,800.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,650.0 | 12,650.0 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,365.0 | 1,165.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 3,050.0 | 2.03× faster |
| subtract | 1,024 elements | 796.4 | 391.4 | 2.03× faster |
| integer multiply | 3 elements, int64 | 427.6 | 209.6 | 2.04× faster |
| expm1 | 3 elements | 432.5 | 212.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 230.0 | 2.04× faster |
| greater | 1,024 elements | 733.7 | 358.8 | 2.04× faster |
| rint | 3 elements | 413.5 | 202.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| fmin.different | 3 elements | 426.5 | 207.5 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,450.0 | 14,280.0 | 2.06× faster |
| logical xor | 3 elements | 429.1 | 208.0 | 2.06× faster |
| pow | 1,024 elements | 17,899.5 | 8,670.7 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| power | 1,024 elements | 17,905.0 | 8,662.1 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,035.0 | 500.0 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,555.0 | 2,680.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 37,250.0 | 17,950.0 | 2.08× faster |
| Output reuse: less equal | 512 × 3, float64 | 935.0 | 450.0 | 2.08× faster |
| log10 | 3 elements | 421.0 | 202.5 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,290.0 | 620.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.6 | 211.1 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 360.0 | 2.08× faster |
| degrees | 3 elements | 375.8 | 180.3 | 2.08× faster |
| less | 1,024 elements | 711.2 | 340.9 | 2.09× faster |
| square | 1,024 elements | 798.5 | 382.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| arcsin | 3 elements | 437.0 | 209.0 | 2.09× faster |
| rad2deg | 3 elements | 373.3 | 178.5 | 2.09× faster |
| array | 3 elements | 400.7 | 191.6 | 2.09× faster |
| Array method: flatten | 3 elements | 282.4 | 134.9 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,900.0 | 2.10× faster |
| interp.unordered | 1,024 elements | 37,637.0 | 17,857.5 | 2.11× faster |
| exp | 3 elements | 436.5 | 207.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,891.0 | 6,582.9 | 2.11× faster |
| log2 | 3 elements | 439.0 | 208.0 | 2.11× faster |
| left shift | 3 elements | 424.7 | 201.2 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| radians | 3 elements | 379.2 | 179.6 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| Array method: copy | 3 elements | 270.2 | 127.7 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| logical or | 3 elements | 436.1 | 205.7 | 2.12× faster |
| equal | 1,024 elements | 719.5 | 339.2 | 2.12× faster |
| right shift | 3 elements | 424.9 | 200.2 | 2.12× faster |
| normalize | 1,024 elements | 3,490.9 | 1,643.7 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,660.0 | 14,400.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 443.4 | 208.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,250.0 | 3,400.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 419.1 | 196.2 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| greater equal | 1,024 elements | 749.7 | 350.6 | 2.14× faster |
| in-place mod | 1,024 elements | 9,900.0 | 4,600.0 | 2.15× faster |
| log | 3 elements | 422.0 | 196.0 | 2.15× faster |
| log1p | 3 elements | 440.5 | 204.5 | 2.15× faster |
| deg2rad | 3 elements | 374.4 | 173.7 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| argmax | 1,024 elements | 1,340.5 | 621.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,470.0 | 680.0 | 2.16× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| isinf | 1,024 elements | 763.5 | 352.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,700.0 | 10,000.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| fromiter | 3 elements | 701.0 | 322.0 | 2.18× faster |
| atleast 2d | 3 elements | 611.5 | 280.5 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 1,900.0 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 5,917.9 | 2,708.9 | 2.18× faster |
| atleast 2d | 1,024 elements | 613.5 | 280.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 420.0 | 2.19× faster |
| arctan2 | 3 elements | 464.2 | 211.2 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,850.0 | 840.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,700.0 | 10,300.0 | 2.20× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,720.0 | 780.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 4,300.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,250.0 | 9,550.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,200.0 | 2.23× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| bitwise and | 3 elements | 421.7 | 188.6 | 2.24× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,950.0 | 8,900.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,300.0 | 9,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,900.0 | 2.24× faster |
| isnan | 3 elements | 439.0 | 195.5 | 2.25× faster |
| isfinite | 3 elements | 442.5 | 197.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,260.0 | 560.0 | 2.25× faster |
| integer power | 3 elements, int64 | 419.4 | 186.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,900.0 | 8,800.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 985.9 | 435.3 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 806.2 | 355.8 | 2.27× faster |
| integer pow | 3 elements, int64 | 421.6 | 186.0 | 2.27× faster |
| integer less | 1,024 elements, int64 | 804.6 | 354.7 | 2.27× faster |
| integer mod | 3 elements, int64 | 437.0 | 192.6 | 2.27× faster |
| signbit | 3 elements | 430.0 | 189.5 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,900.0 | 2,600.0 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,475.0 | 650.0 | 2.27× faster |
| bitwise xor | 3 elements | 423.3 | 186.4 | 2.27× faster |
| frombuffer | 1,024 elements | 282.0 | 124.0 | 2.27× faster |
| cumprod | 1,024 elements | 4,964.1 | 2,180.6 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,800.0 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| empty like | 1,024 elements | 385.0 | 169.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,300.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| frombuffer | 3 elements | 282.0 | 123.5 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 15,680.0 | 6,830.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 442.8 | 192.6 | 2.30× faster |
| Output reuse: amin | 512 × 3, float64 | 15,570.0 | 6,765.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,100.0 | 9,600.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,900.0 | 13,400.0 | 2.31× faster |
| integer less equal | 1,024 elements, int64 | 821.2 | 356.1 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,600.0 | 12,800.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 1,900.0 | 2.32× faster |
| matmul | 1,024 elements | 1,093.4 | 471.9 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 823.5 | 355.4 | 2.32× faster |
| integer equal | 3 elements, int64 | 427.0 | 184.0 | 2.32× faster |
| rint | 1,024 elements | 794.5 | 342.0 | 2.32× faster |
| hypot | 3 elements | 430.5 | 185.3 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,000.0 | 12,900.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,050.0 | 12,900.0 | 2.33× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,025.0 | 440.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| isinf | 3 elements | 440.0 | 188.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,850.0 | 13,600.0 | 2.34× faster |
| bitwise or | 3 elements | 436.9 | 185.8 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| floor | 3 elements | 383.5 | 162.9 | 2.35× faster |
| integer not equal | 3 elements, int64 | 428.2 | 181.8 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,950.0 | 2,100.0 | 2.36× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,830.0 | 1,200.0 | 2.36× faster |
| Array method: astype | 3 elements | 362.6 | 153.6 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 432.1 | 182.7 | 2.37× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| ceil | 3 elements | 383.4 | 161.8 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| integer greater | 3 elements, int64 | 430.2 | 180.5 | 2.38× faster |
| integer less | 3 elements, int64 | 428.8 | 179.9 | 2.38× faster |
| integer less equal | 3 elements, int64 | 431.2 | 180.8 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| floor divide | 1,024 elements | 15,015.0 | 6,285.1 | 2.39× faster |
| less equal | 3 elements | 442.7 | 185.2 | 2.39× faster |
| less | 3 elements | 440.9 | 184.4 | 2.39× faster |
| copysign | 3 elements | 440.0 | 184.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| dot | 1,024 elements | 881.9 | 365.8 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,050.0 | 850.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| not equal | 3 elements | 442.1 | 183.3 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| logical and | 3 elements | 432.7 | 178.7 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 462.9 | 190.8 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer negative | 1,024 elements, int64 | 693.0 | 285.2 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,850.0 | 2.43× faster |
| equal | 3 elements | 443.6 | 182.3 | 2.43× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: less | 512 × 3, float64 | 915.0 | 375.0 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,150.0 | 1,290.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| greater | 3 elements | 445.1 | 181.2 | 2.46× faster |
| bincount | 3 elements | 531.0 | 216.0 | 2.46× faster |
| 2D vector subtraction | pre-existing rows | 630.6 | 256.2 | 2.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,700.0 | 690.0 | 2.46× faster |
| column stack | 1,024 elements | 3,569.5 | 1,446.0 | 2.47× faster |
| greater equal | 3 elements | 445.9 | 180.5 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 762.3 | 308.4 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 472.4 | 190.8 | 2.48× faster |
| operator.matmul | 1,024 elements | 1,163.5 | 466.5 | 2.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,070.0 | 1,630.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,850.0 | 10,350.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 600.0 | 2.50× faster |
| round.decimals | 3 elements | 2,574.5 | 1,026.0 | 2.51× faster |
| reshape | 1,024 elements | 720.5 | 286.5 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,800.0 | 2,700.0 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,710.0 | 1,870.0 | 2.52× faster |
| Output reuse: invert | 512 × 3, int64 | 1,160.0 | 460.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 2,000.0 | 2.52× faster |
| concatenate | 1,024 elements | 1,301.5 | 515.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 785.3 | 310.1 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 260.0 | 2.54× faster |
| indices | 32 × 32 | 3,992.0 | 1,570.0 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 550.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,000.0 | 2,750.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 6,215.0 | 2,440.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,800.0 | 2.56× faster |
| tan | 3 elements | 398.4 | 155.7 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| transpose | 16 × 64 | 419.0 | 163.5 | 2.56× faster |
| integer operator.less | 1,024 elements, int64 | 859.3 | 335.2 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,090.6 | 424.9 | 2.57× faster |
| arccos | 3 elements | 391.0 | 152.3 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,700.0 | 8,450.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,300.0 | 7,900.0 | 2.57× faster |
| integer operator.greater | 1,024 elements, int64 | 898.6 | 349.6 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| sin | 3 elements | 392.3 | 152.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,500.0 | 11,850.0 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 501.3 | 194.6 | 2.58× faster |
| around.decimals | 3 elements | 2,676.5 | 1,038.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| transpose | 1 × 3 | 427.5 | 165.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 930.0 | 360.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,900.0 | 7,700.0 | 2.58× faster |
| squeeze | 1 × 16 × 64 | 367.5 | 142.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 10,350.0 | 2.59× faster |
| maximum | 3 elements | 442.3 | 170.8 | 2.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 390.0 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,000.0 | 2,700.0 | 2.59× faster |
| Output reuse: equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 990.0 | 380.0 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 474.1 | 181.9 | 2.61× faster |
| operator.divmod | 3 elements | 1,139.3 | 437.0 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| integer operator.negative | 1,024 elements, int64 | 724.7 | 277.6 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| operator.left shift | 3 elements | 459.6 | 175.3 | 2.62× faster |
| operator.floordiv | 3 elements | 477.0 | 181.8 | 2.62× faster |
| invert | 3 elements | 376.1 | 143.3 | 2.62× faster |
| bitwise invert | 1,024 elements | 1,022.3 | 389.5 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,250.0 | 2,000.0 | 2.62× faster |
| nonzero | 3 elements | 589.5 | 224.5 | 2.63× faster |
| bitwise not | 3 elements | 376.0 | 143.1 | 2.63× faster |
| bitwise not | 1,024 elements | 1,015.6 | 386.5 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,100.0 | 4,600.0 | 2.63× faster |
| concatenate | 3 elements | 784.0 | 298.0 | 2.63× faster |
| invert | 1,024 elements | 1,012.3 | 384.4 | 2.63× faster |
| minimum | 3 elements | 446.1 | 169.2 | 2.64× faster |
| cos | 3 elements | 378.5 | 143.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| bitwise invert | 3 elements | 376.6 | 142.6 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,300.0 | 9,200.0 | 2.64× faster |
| operator.right shift | 3 elements | 458.7 | 173.6 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,750.0 | 11,600.0 | 2.65× faster |
| Arguments: interp period | 512 elements | 20,725.0 | 7,815.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 4,600.0 | 2.65× faster |
| count nonzero | 3 elements | 314.5 | 118.5 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 433.0 | 163.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 1,900.0 | 2.66× faster |
| reshape | 3 elements | 721.0 | 271.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,600.0 | 11,100.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 150.0 | 2.67× faster |
| integer positive | 3 elements, int64 | 389.7 | 146.1 | 2.67× faster |
| integer negative | 3 elements, int64 | 396.7 | 148.6 | 2.67× faster |
| Array method: copy | 1,024 elements | 518.1 | 193.9 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 900.0 | 336.7 | 2.67× faster |
| Array method: flatten | 1,024 elements | 542.2 | 202.6 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,200.0 | 8,650.0 | 2.68× faster |
| integer maximum | 3 elements, int64 | 433.2 | 161.5 | 2.68× faster |
| integer minimum | 3 elements, int64 | 433.0 | 161.3 | 2.68× faster |
| result type | 3 elements | 217.2 | 80.9 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| sign | 3 elements | 398.9 | 148.3 | 2.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 907.4 | 337.3 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,600.0 | 11,000.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,900.0 | 11,100.0 | 2.69× faster |
| positive | 3 elements | 381.2 | 141.4 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| shape | 3 elements | 238.0 | 88.0 | 2.70× faster |
| unravel index | 3 elements | 891.0 | 329.0 | 2.71× faster |
| logical not | 3 elements | 399.7 | 147.2 | 2.72× faster |
| integer operator.remainder | 3 elements, int64 | 482.1 | 177.4 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,900.0 | 11,000.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,650.0 | 8,700.0 | 2.72× faster |
| result type | 1,024 elements | 218.5 | 80.3 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D vector component-wise division | pre-existing rows | 508.4 | 186.7 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,413.0 | 1,251.5 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 2,200.0 | 2.73× faster |
| nanmax | 1,024 elements, finite/NaN | 3,438.5 | 1,259.5 | 2.73× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 410.0 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| shape | 1,024 elements | 238.5 | 87.0 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,750.0 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,925.0 | 1,430.0 | 2.74× faster |
| integer operator.bitwise and | 3 elements, int64 | 471.0 | 171.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| integer operator.bitwise or | 3 elements, int64 | 480.8 | 174.1 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,100.0 | 2.76× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 390.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,550.0 | 2,000.0 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,100.0 | 7,600.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| integer abs | 3 elements, int64 | 388.5 | 139.8 | 2.78× faster |
| integer absolute | 3 elements, int64 | 388.7 | 139.7 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| inner | 1,024 elements | 1,150.0 | 410.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,390.0 | 850.0 | 2.81× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,600.0 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,200.0 | 2.82× faster |
| operator.xor | 3 elements | 458.8 | 162.7 | 2.82× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,423.6 | 503.8 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,050.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 470.3 | 165.7 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.power | 3 elements, int64 | 489.6 | 171.9 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 469.3 | 163.7 | 2.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,890.0 | 2,400.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,150.0 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,650.0 | 1,600.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 481.3 | 165.5 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 475.5 | 162.9 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| argmin | 1,024 elements | 1,330.5 | 453.5 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 478.7 | 163.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| squared length | 1,024 elements | 1,021.9 | 346.1 | 2.95× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 885.4 | 298.3 | 2.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| integer subtract | 1,024 elements, int64 | 1,138.6 | 382.2 | 2.98× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,520.0 | 510.0 | 2.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,950.0 | 7,700.0 | 2.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,660.0 | 890.0 | 2.99× faster |
| 2D vector absolute value | pre-existing rows | 390.0 | 130.4 | 2.99× faster |
| integer operator.less equal | 3 elements, int64 | 487.2 | 162.6 | 3.00× faster |
| sqrt | 3 elements | 386.9 | 129.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 350.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| where | 1,024 elements | 2,106.5 | 700.5 | 3.01× faster |
| 3D vector absolute value | pre-existing rows | 392.7 | 130.5 | 3.01× faster |
| 2D vector unary plus | pre-existing rows | 409.3 | 136.0 | 3.01× faster |
| absolute | 3 elements | 390.1 | 129.6 | 3.01× faster |
| integer operator.equal | 1,024 elements, int64 | 871.2 | 289.1 | 3.01× faster |
| squared distance | 1,024 elements | 2,135.1 | 708.4 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 45,100.0 | 14,950.0 | 3.02× faster |
| Output reuse: fmin | 8 × 3, float64 | 695.0 | 230.0 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 411.2 | 136.0 | 3.02× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,330.0 | 770.0 | 3.03× faster |
| random.rand | 1,024 elements | 7,221.0 | 2,385.0 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 1,800.0 | 3.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 350.0 | 3.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,700.0 | 3.03× faster |
| broadcast arrays | 3 elements | 1,543.5 | 507.5 | 3.04× faster |
| Array method: prod | 3 elements | 716.0 | 235.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| negative | 3 elements | 392.0 | 128.3 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| sort | 3 elements, non-monotonic | 979.5 | 319.5 | 3.07× faster |
| abs | 3 elements | 397.7 | 129.6 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,290.0 | 420.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 550.0 | 3.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| integer operator.invert | 3 elements, int64 | 414.5 | 134.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 210.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,300.0 | 5,900.0 | 3.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,460.0 | 470.0 | 3.11× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 5,850.0 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 450.0 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 450.0 | 3.11× faster |
| integer operator.positive | 3 elements, int64 | 416.9 | 134.0 | 3.11× faster |
| Array method: prod | 1,024 elements | 1,874.0 | 602.0 | 3.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,725.0 | 2,160.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,405.0 | 2,050.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 424.8 | 135.4 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,950.0 | 2,200.0 | 3.16× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 5,500.0 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,530.0 | 1,110.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 2,200.0 | 3.18× faster |
| bitwise xor | 1,024 elements | 1,094.2 | 343.6 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,850.0 | 3.19× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,580.0 | 4,555.0 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,050.0 | 2,200.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,900.0 | 2,150.0 | 3.21× faster |
| unique: return counts | 512 elements | 13,430.0 | 4,170.0 | 3.22× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,400.0 | 3.22× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,160.0 | 360.0 | 3.22× faster |
| integer multiply | 1,024 elements, int64 | 1,058.0 | 327.1 | 3.23× faster |
| operator.divmod | 1,024 elements | 8,939.4 | 2,763.0 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,234.6 | 2,849.4 | 3.24× faster |
| Array method: min | 3 elements | 664.1 | 204.9 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,565.0 | 2,950.0 | 3.24× faster |
| bool | scalar 3 | 279.0 | 86.0 | 3.24× faster |
| copy | 1,024 elements | 907.0 | 279.5 | 3.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,240.0 | 690.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,550.0 | 1,400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| take | 1,024 elements | 4,552.5 | 1,395.5 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 6,810.0 | 2,080.0 | 3.27× faster |
| integer operator.absolute | 3 elements, int64 | 420.2 | 128.3 | 3.28× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,915.0 | 890.0 | 3.28× faster |
| Arguments: index range | 512 × 3, float64 | 28,795.0 | 8,785.0 | 3.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,165.0 | 660.0 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,195.6 | 364.2 | 3.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,400.0 | 730.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,550.0 | 3.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| divmod | 1,024 elements | 14,540.5 | 4,404.5 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 616.5 | 186.5 | 3.31× faster |
| bitwise or | 1,024 elements | 1,123.9 | 339.9 | 3.31× faster |
| frombuffer.offset | 3 elements | 611.0 | 184.5 | 3.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,480.0 | 1,050.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,460.0 | 440.0 | 3.32× faster |
| bool | scalar 1,024 | 280.5 | 84.5 | 3.32× faster |
| Array method: all | 1,024 elements | 2,479.1 | 745.1 | 3.33× faster |
| squeeze | 1 × 3 | 356.5 | 107.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| vstack | 1,024 elements | 3,290.5 | 985.0 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 2,280.0 | 680.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| eye | 32 × 32 | 1,645.5 | 486.5 | 3.38× faster |
| array equal | 3 elements | 1,575.0 | 465.5 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| column stack | 3 elements | 2,293.5 | 677.5 | 3.39× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,090.0 | 910.0 | 3.40× faster |
| arange | 3 elements | 480.9 | 141.6 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,373.0 | 9,223.4 | 3.40× faster |
| bitwise and | 1,024 elements | 1,160.3 | 341.1 | 3.40× faster |
| Arguments: fromiter count | 512 Python integers | 8,650.0 | 2,540.0 | 3.41× faster |
| count nonzero | 1,024 elements | 1,053.0 | 308.0 | 3.42× faster |
| vecdot | 1,024 elements | 989.0 | 289.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,365.0 | 690.0 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 2,100.0 | 3.43× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: clip | 8 × 3, float64 | 2,070.0 | 600.0 | 3.45× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,485.0 | 430.0 | 3.45× faster |
| bincount | 1,024 elements | 1,733.0 | 501.5 | 3.46× faster |
| Array method: max | 3 elements | 686.7 | 197.9 | 3.47× faster |
| random.uniform | 1,024 elements | 9,320.0 | 2,684.5 | 3.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,300.0 | 2,100.0 | 3.48× faster |
| array equiv | 3 elements | 1,981.0 | 569.5 | 3.48× faster |
| linspace: dtype=bool | 512 samples | 7,670.0 | 2,200.0 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 967.5 | 277.4 | 3.49× faster |
| integer floor divide | 1,024 elements, int64 | 8,157.5 | 2,332.3 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,375.0 | 1,250.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: round | 512 × 3, float64 | 1,540.0 | 440.0 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 31,427.0 | 8,970.2 | 3.50× faster |
| linspace: endpoint=False | 512 samples | 5,440.0 | 1,550.0 | 3.51× faster |
| flatnonzero | 3 elements | 1,149.5 | 327.5 | 3.51× faster |
| diag | 3 elements | 1,283.0 | 365.0 | 3.52× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,670.0 | 475.0 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 270.0 | 3.52× faster |
| diag | 32 elements | 1,725.0 | 489.5 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 8,340.0 | 2,360.0 | 3.53× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| divmod | 3 elements | 1,139.6 | 320.9 | 3.55× faster |
| 2D vector addition | indexed row, tuple as right operand | 971.2 | 273.4 | 3.55× faster |
| linspace: retstep=True | 512 samples | 6,295.0 | 1,770.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 386.5 | 108.0 | 3.58× faster |
| random.rand | 3 elements | 673.0 | 188.0 | 3.58× faster |
| operator.floordiv | 1,024 elements | 7,940.9 | 2,215.9 | 3.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,153.6 | 320.4 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 975.8 | 271.0 | 3.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 685.0 | 190.0 | 3.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,750.0 | 760.0 | 3.62× faster |
| cumsum | 1,024 elements | 4,282.5 | 1,183.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 3D vector negation | pre-existing rows | 424.0 | 116.8 | 3.63× faster |
| copysign | 1,024 elements | 2,813.5 | 775.0 | 3.63× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,011.2 | 278.4 | 3.63× faster |
| fromiter | 1,024 elements | 18,227.5 | 5,014.5 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,750.0 | 2,400.0 | 3.65× faster |
| Array method: sum | 1,024 elements | 1,034.6 | 283.4 | 3.65× faster |
| ptp | 1,024 elements | 2,985.5 | 817.5 | 3.65× faster |
| 2D vector negation | pre-existing rows | 423.8 | 115.9 | 3.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,500.0 | 410.0 | 3.66× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,018.8 | 277.3 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 975.0 | 264.6 | 3.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,580.0 | 700.0 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,011.4 | 274.3 | 3.69× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,180.0 | 320.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,500.0 | 4,200.0 | 3.69× faster |
| isclose | 1,024 elements | 21,401.5 | 5,798.0 | 3.69× faster |
| fliplr | 1,024 elements | 447.0 | 121.0 | 3.69× faster |
| integer add | 1,024 elements, int64 | 1,141.7 | 309.0 | 3.69× faster |
| ix  | 1,024 elements | 2,206.0 | 596.8 | 3.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,290.0 | 890.0 | 3.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 986.4 | 266.2 | 3.71× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 310.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,525.0 | 410.0 | 3.72× faster |
| Output reuse: sum | 512 × 3, float64 | 6,845.0 | 1,840.0 | 3.72× faster |
| amin | 1,024 elements | 1,584.1 | 424.8 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,720.0 | 460.0 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 996.2 | 266.4 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,865.0 | 3,440.0 | 3.74× faster |
| moveaxis | 16 × 64 | 2,484.0 | 664.0 | 3.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 1,600.0 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 750.0 | 200.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,022.9 | 272.3 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,013.6 | 269.2 | 3.77× faster |
| moveaxis | 1 × 3 | 2,456.0 | 651.5 | 3.77× faster |
| operator.xor | 1,024 elements | 1,173.3 | 310.8 | 3.78× faster |
| fliplr | 3 elements | 455.0 | 120.5 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,535.0 | 1,200.0 | 3.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 1,400.0 | 3.79× faster |
| vstack | 3 elements | 2,574.0 | 678.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,019.4 | 268.5 | 3.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 750.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 1,600.0 | 3.81× faster |
| trace | 32 × 32 | 1,281.5 | 336.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,500.0 | 3,800.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 967.5 | 253.5 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,900.0 | 3,900.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,400.0 | 3.82× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,060.0 | 800.0 | 3.82× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,145.0 | 560.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,760.0 | 720.0 | 3.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,700.0 | 3.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 1,600.0 | 3.84× faster |
| ix  | 3 elements | 2,226.5 | 579.0 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 993.7 | 258.3 | 3.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 997.1 | 259.1 | 3.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 695.0 | 180.0 | 3.86× faster |
| Array method: any | 3 elements | 1,397.0 | 361.5 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.0 | 3,400.0 | 3.87× faster |
| unique: return index | 512 elements | 16,190.0 | 4,185.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,300.0 | 4,200.0 | 3.88× faster |
| intp | scalar 1,024 | 330.0 | 85.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,575.0 | 920.0 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 1,070.0 | 275.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,027.0 | 263.3 | 3.90× faster |
| diff | 3 elements | 2,178.0 | 557.0 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,185.0 | 1,070.0 | 3.91× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,400.0 | 2,400.0 | 3.92× faster |
| intp | scalar 3 | 329.5 | 84.0 | 3.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,266.2 | 322.4 | 3.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,500.0 | 4,200.0 | 3.93× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| Array protocol: iter | 3 int64 elements | 593.8 | 150.8 | 3.94× faster |
| clip | 1,024 elements | 2,836.9 | 719.6 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| int64 | scalar 1,024 | 333.5 | 84.5 | 3.95× faster |
| array equiv | 1,024 elements | 2,998.0 | 759.5 | 3.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 750.0 | 190.0 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,310.0 | 1,090.0 | 3.95× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,222.3 | 309.1 | 3.95× faster |
| eye | 2 × 2 | 1,453.5 | 367.5 | 3.96× faster |
| array equal | 1,024 elements | 2,590.0 | 654.5 | 3.96× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 2,650.0 | 3.96× faster |
| arange | 1,024 elements | 825.5 | 208.3 | 3.96× faster |
| trace | 1 × 3 | 1,227.0 | 309.5 | 3.96× faster |
| int64 | scalar 3 | 335.0 | 84.5 | 3.96× faster |
| positive | 1,024 elements | 820.6 | 206.4 | 3.98× faster |
| stack | 1,024 elements | 3,344.8 | 839.8 | 3.98× faster |
| allclose | 1,024 elements | 24,046.5 | 6,020.0 | 3.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 768.1 | 191.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 873.1 | 217.1 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| distance | 1,024 elements | 3,015.5 | 746.9 | 4.04× faster |
| integer operator.add | 1,024 elements, int64 | 1,183.5 | 292.7 | 4.04× faster |
| take | 3 elements | 1,058.5 | 261.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.0 | 650.0 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 3,800.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 1,700.0 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 766.4 | 187.2 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,900.0 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 3,500.0 | 4.11× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,215.0 | 780.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| identity | 2 × 2 | 1,673.0 | 405.0 | 4.13× faster |
| determinant | 32 × 32 | 10,994.0 | 2,655.5 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,900.0 | 4.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 53,650.0 | 12,900.0 | 4.16× faster |
| 2D vector subtraction | existing row, tuple as right operand | 763.0 | 183.2 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 180.0 | 4.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,600.0 | 3,500.0 | 4.17× faster |
| amax | 1,024 elements | 1,666.7 | 399.4 | 4.17× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,670.0 | 400.0 | 4.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,450.0 | 3,700.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.0 | 340.0 | 4.18× faster |
| degrees | 1,024 elements | 1,993.2 | 477.1 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 758.4 | 180.5 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 757.6 | 180.3 | 4.20× faster |
| linalg.det | 32 × 32 | 11,246.5 | 2,671.4 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 799.8 | 189.8 | 4.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,350.0 | 4,100.0 | 4.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,270.0 | 300.0 | 4.23× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 797.3 | 187.4 | 4.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,450.0 | 4,100.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,700.0 | 3,450.0 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,310.0 | 540.0 | 4.28× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| rollaxis | 1 × 3 | 818.0 | 191.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 310.0 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 762.3 | 177.5 | 4.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,825.0 | 890.0 | 4.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,450.0 | 1,500.0 | 4.30× faster |
| identity | 32 × 32 | 2,260.0 | 525.5 | 4.30× faster |
| cross | 1,024 × 3 | 27,789.0 | 6,460.3 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as right operand | 802.9 | 186.6 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 796.1 | 184.8 | 4.31× faster |
| ravel multi index | 3 elements | 1,145.5 | 265.5 | 4.31× faster |
| rad2deg | 1,024 elements | 2,006.4 | 464.3 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 753.7 | 173.6 | 4.34× faster |
| full | 3 elements | 905.5 | 208.5 | 4.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,450.0 | 4.34× faster |
| prod | 1,024 elements | 2,549.0 | 586.0 | 4.35× faster |
| Array protocol: contains | 1,024 int64 elements | 2,289.5 | 526.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 798.4 | 183.2 | 4.36× faster |
| broadcast arrays | 1,024 elements | 1,465.0 | 336.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| isneginf | 1,024 elements | 2,758.0 | 630.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 776.7 | 177.2 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 1,800.0 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 795.8 | 181.3 | 4.39× faster |
| expand dims | 1,024 elements | 1,579.0 | 359.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,550.0 | 3,300.0 | 4.41× faster |
| integer positive | 1,024 elements, int64 | 925.7 | 209.7 | 4.41× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,020.0 | 1,590.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| all | 1,024 elements | 3,341.8 | 754.0 | 4.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 530.0 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 790.7 | 178.2 | 4.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,650.0 | 3,750.0 | 4.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 180.0 | 4.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,900.0 | 3,800.0 | 4.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,600.0 | 5,300.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,100.0 | 4.45× faster |
| 3D vector addition | existing row, tuple as left operand | 802.2 | 179.9 | 4.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,205.0 | 1,390.0 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,800.0 | 6,000.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| Arguments: take clip | 512 × 3, float64 | 6,175.0 | 1,380.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,650.0 | 1,700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,850.0 | 3,300.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,525.0 | 1,670.0 | 4.51× faster |
| integer true divide | 3 elements, int64 | 992.7 | 219.0 | 4.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,800.0 | 3,700.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,900.0 | 4,600.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,900.0 | 4,600.0 | 4.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,400.0 | 3,600.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| integer divide | 3 elements, int64 | 1,003.6 | 219.2 | 4.58× faster |
| Output reuse: stack | 8 × 3, float64 | 2,840.0 | 620.0 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 29,135.0 | 6,350.0 | 4.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,600.0 | 3,400.0 | 4.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,100.0 | 4.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 23,900.0 | 5,200.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| rollaxis | 16 × 64 | 851.0 | 185.0 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 4,450.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,100.0 | 455.0 | 4.62× faster |
| meshgrid | two 32-element vectors | 15,019.5 | 3,247.5 | 4.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,810.0 | 390.0 | 4.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,500.0 | 4,200.0 | 4.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,860.0 | 400.0 | 4.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| interp.unordered | 3 elements | 971.0 | 207.5 | 4.68× faster |
| full like | 3 elements | 1,216.5 | 259.5 | 4.69× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,430.0 | 305.0 | 4.69× faster |
| diff | 1,024 elements | 3,112.5 | 663.0 | 4.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,600.0 | 4,800.0 | 4.71× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,300.0 | 2,400.0 | 4.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 4,200.0 | 4.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 600.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,300.0 | 4.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,500.0 | 3,700.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,750.0 | 3,750.0 | 4.73× faster |
| expand dims | 3 elements | 1,577.0 | 333.0 | 4.74× faster |
| interp | 3 elements | 1,047.0 | 221.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,300.0 | 5,100.0 | 4.76× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,165.0 | 4,440.0 | 4.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,600.0 | 4.77× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,405.0 | 1,550.0 | 4.78× faster |
| matmul | 3 elements | 922.1 | 192.5 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,120.0 | 440.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,300.0 | 4,200.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,300.0 | 4.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,940.0 | 400.0 | 4.85× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 2,700.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,500.0 | 3,600.0 | 4.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,210.0 | 660.0 | 4.86× faster |
| vecdot | 3 elements | 871.0 | 179.0 | 4.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,600.0 | 3,000.0 | 4.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,550.0 | 3,600.0 | 4.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 800.0 | 4.88× faster |
| integer operator.positive | 1,024 elements, int64 | 966.0 | 198.1 | 4.88× faster |
| stack | 3 elements | 2,583.0 | 527.9 | 4.89× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,415.0 | 1,920.0 | 4.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,730.0 | 760.0 | 4.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,750.0 | 3,000.0 | 4.92× faster |
| Output reuse: var | 512 × 3, float64 | 28,375.0 | 5,760.0 | 4.93× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 3,100.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,600.0 | 4.94× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,800.0 | 3,200.0 | 4.94× faster |
| round | 1,024 elements | 1,585.6 | 321.0 | 4.94× faster |
| Output reuse: radians | 512 × 3, float64 | 2,570.0 | 520.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 1,550.0 | 4.97× faster |
| flatnonzero | 1,024 elements | 5,106.5 | 1,026.5 | 4.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,400.0 | 4,100.0 | 4.98× faster |
| searchsorted | 1,024 elements | 16,065.0 | 3,228.0 | 4.98× faster |
| around | 1,024 elements | 1,749.5 | 351.5 | 4.98× faster |
| nonzero | 1,024 elements | 4,638.5 | 931.5 | 4.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,290.0 | 660.0 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 7,560.0 | 1,515.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 3,100.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| full like | 1,024 elements | 1,529.0 | 303.5 | 5.04× faster |
| right shift | 1,024 elements | 1,945.8 | 384.8 | 5.06× faster |
| broadcast shapes | 1,024 elements | 1,413.0 | 279.0 | 5.06× faster |
| broadcast to | 1,024 elements | 2,419.0 | 477.5 | 5.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,300.0 | 4,000.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 24,900.0 | 4,900.0 | 5.08× faster |
| isposinf | 1,024 elements | 3,384.5 | 664.5 | 5.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,250.0 | 1,815.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| broadcast to | 3 elements | 2,398.0 | 466.5 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,200.0 | 4,900.0 | 5.14× faster |
| outer | 1,024 elements | 17,348.5 | 3,373.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,150.0 | 4,500.0 | 5.14× faster |
| where | 3 elements | 915.9 | 178.0 | 5.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,350.0 | 650.0 | 5.15× faster |
| full | 1,024 elements | 1,223.5 | 237.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 850.0 | 5.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,050.0 | 3,100.0 | 5.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,290.0 | 1,400.0 | 5.21× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 3,000.0 | 5.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,085.0 | 2,120.0 | 5.23× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,840.0 | 1,880.0 | 5.23× faster |
| Array protocol: repr | 1,024 int64 elements | 32,064.0 | 6,104.2 | 5.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,580.0 | 5,620.0 | 5.26× faster |
| broadcast shapes | 3 elements | 1,470.0 | 279.0 | 5.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 3,100.0 | 5.29× faster |
| Output reuse: prod | 512 × 3, float64 | 6,190.0 | 1,170.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| fabs | 1,024 elements | 2,714.0 | 509.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 3,100.0 | 5.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 3,050.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,058.2 | 196.6 | 5.38× faster |
| Output reuse: mean | 512 × 3, float64 | 10,340.0 | 1,920.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,700.0 | 4,200.0 | 5.40× faster |
| hypot | 1,024 elements | 5,350.5 | 988.9 | 5.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,700.0 | 5.41× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,515.0 | 5,450.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: std correction | 512 × 3, float64 | 29,500.0 | 5,415.0 | 5.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,155.0 | 760.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,700.0 | 5.47× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,900.0 | 530.0 | 5.47× faster |
| Array method: mean | 1,024 elements | 2,895.0 | 529.0 | 5.47× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.0 | 190.0 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,125.0 | 2,205.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,550.0 | 645.0 | 5.50× faster |
| searchsorted | 3 elements | 1,178.5 | 213.5 | 5.52× faster |
| argmin | 3 elements | 1,101.5 | 199.0 | 5.54× faster |
| integer operator.matmul | 3 elements, int64 | 943.2 | 170.1 | 5.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 740.0 | 5.57× faster |
| hstack | 1,024 elements | 2,495.4 | 447.7 | 5.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,650.0 | 5.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,475.0 | 5,100.0 | 5.58× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,775.0 | 5,140.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,950.0 | 3,200.0 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,233.0 | 219.5 | 5.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,805.0 | 3,340.0 | 5.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| argmax | 3 elements | 1,103.0 | 194.5 | 5.67× faster |
| Arguments: unique equal nan | 512 elements | 14,255.0 | 2,510.0 | 5.68× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,565.0 | 450.0 | 5.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,850.0 | 1,900.0 | 5.71× faster |
| repeat | 3 elements | 1,152.0 | 201.5 | 5.72× faster |
| operator.right shift | 1,024 elements | 2,041.4 | 355.3 | 5.75× faster |
| operator.matmul | 3 elements | 982.5 | 171.0 | 5.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,350.0 | 1,100.0 | 5.77× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 3,100.0 | 5.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 900.0 | 5.78× faster |
| random.randint | 1,024 elements | 12,857.5 | 2,216.0 | 5.80× faster |
| zeros like: dtype=int | 8 elements | 1,220.0 | 210.0 | 5.81× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,236.0 | 4,343.5 | 5.81× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,200.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| sum | 1,024 elements | 1,719.8 | 295.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| interp | 1,024 elements | 8,042.0 | 1,378.0 | 5.84× faster |
| Arguments: var correction | 512 × 3, float64 | 28,460.0 | 4,875.0 | 5.84× faster |
| left shift | 1,024 elements | 1,624.2 | 277.8 | 5.85× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 3,100.0 | 5.87× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,645.0 | 620.0 | 5.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,175.0 | 710.0 | 5.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,995.0 | 3,230.0 | 5.88× faster |
| repeat | 1,024 elements | 6,960.0 | 1,181.0 | 5.89× faster |
| Array method: sum | 3 elements | 671.7 | 113.8 | 5.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| zeros like: dtype=float | 512 elements | 1,360.0 | 230.0 | 5.91× faster |
| std | 1,024 elements | 12,550.0 | 2,122.0 | 5.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 3,000.0 | 5.93× faster |
| meshgrid | two 3-element vectors | 13,365.0 | 2,251.5 | 5.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,220.0 | 710.0 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,950.0 | 1,500.0 | 5.97× faster |
| radians | 1,024 elements | 2,023.3 | 338.4 | 5.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 3,400.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 350.0 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,140.0 | 12,330.0 | 6.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,650.0 | 1,100.0 | 6.05× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,280.0 | 1,200.0 | 6.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,670.0 | 2,910.0 | 6.07× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,195.0 | 12,350.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| around | 3 elements | 1,232.0 | 202.0 | 6.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 950.0 | 6.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,400.0 | 3,500.0 | 6.11× faster |
| deg2rad | 1,024 elements | 1,982.3 | 324.0 | 6.12× faster |
| ravel multi index | 1,024 elements | 6,210.5 | 1,015.0 | 6.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 3,000.0 | 6.17× faster |
| array | 1,024 elements | 36,737.5 | 5,939.0 | 6.19× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,475.0 | 3,466.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| array split | 1,024 elements | 7,280.0 | 1,173.5 | 6.20× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,050.0 | 970.0 | 6.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,485.0 | 10,630.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,650.0 | 4,400.0 | 6.28× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.0 | 340.0 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,450.0 | 1,500.0 | 6.30× faster |
| zeros like: dtype=bool | 512 elements | 1,260.0 | 200.0 | 6.30× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Output reuse: amin | 8 × 3, float64 | 2,180.0 | 340.0 | 6.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 700.0 | 6.43× faster |
| Array method: all | 3 elements | 1,325.4 | 205.8 | 6.44× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,810.0 | 900.0 | 6.46× faster |
| 2D vector cross product | pre-existing rows | 521.6 | 80.6 | 6.47× faster |
| operator.left shift | 1,024 elements | 1,655.6 | 255.7 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,875.0 | 10,780.0 | 6.48× faster |
| split | 3 elements | 7,163.0 | 1,103.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| split | 1,024 elements | 8,130.0 | 1,241.0 | 6.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,250.0 | 800.0 | 6.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,350.0 | 800.0 | 6.69× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,360.0 | 500.0 | 6.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,260.0 | 930.0 | 6.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,100.0 | 1,500.0 | 6.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,140.0 | 910.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| array split | 3 elements | 6,470.0 | 958.5 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| argwhere | 1,024 elements | 7,651.9 | 1,115.2 | 6.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 800.0 | 6.88× faster |
| Array method: mean | 3 elements | 2,397.0 | 348.5 | 6.88× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,030.0 | 440.0 | 6.89× faster |
| nansum | 1,024 elements, finite/NaN | 10,266.0 | 1,489.5 | 6.89× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,045.0 | 440.0 | 6.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,515.0 | 4,680.0 | 6.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,960.0 | 1,000.0 | 6.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,550.0 | 3,800.0 | 6.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,500.0 | 500.0 | 7.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,010.0 | 430.0 | 7.00× faster |
| ones | 1,024 elements | 1,285.0 | 183.0 | 7.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,600.0 | 7.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,300.0 | 3,600.0 | 7.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,500.0 | 7.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,895.0 | 550.0 | 7.08× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,480.0 | 350.0 | 7.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,680.0 | 660.0 | 7.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 350.0 | 7.14× faster |
| prod | 3 elements | 1,374.0 | 192.0 | 7.16× faster |
| ones like | 3 elements | 1,354.0 | 187.0 | 7.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Array method: any | 1,024 elements | 2,738.5 | 377.0 | 7.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 303,240.0 | 41,515.0 | 7.30× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,145.0 | 840.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| zeros like: dtype=int | 512 elements | 1,540.0 | 210.0 | 7.33× faster |
| ones like | 1,024 elements | 1,726.0 | 235.0 | 7.34× faster |
| cos | 1,024 elements | 4,150.1 | 564.3 | 7.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,600.0 | 3,600.0 | 7.39× faster |
| sin | 1,024 elements | 4,335.4 | 584.4 | 7.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,090.0 | 820.0 | 7.43× faster |
| Arguments: unique options | 512 elements | 33,380.0 | 4,490.0 | 7.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,710.0 | 230.0 | 7.43× faster |
| round | 3 elements | 1,099.6 | 146.6 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| zeros like | 1,024 elements | 1,358.2 | 179.2 | 7.58× faster |
| Output reuse: sum | 8 × 3, float64 | 2,020.0 | 265.0 | 7.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,910.0 | 250.0 | 7.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,900.0 | 1,800.0 | 7.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,790.0 | 620.0 | 7.73× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,180.0 | 410.0 | 7.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,650.0 | 590.0 | 7.88× faster |
| cumsum | 3 elements | 1,615.0 | 203.5 | 7.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,260.0 | 410.0 | 7.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,085.0 | 260.0 | 8.02× faster |
| inner | 3 elements | 1,033.5 | 128.0 | 8.07× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,790.0 | 220.0 | 8.14× faster |
| ones | 3 elements | 982.1 | 119.8 | 8.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,970.0 | 240.0 | 8.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| isneginf | 3 elements | 1,522.5 | 184.5 | 8.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Arguments: interp period | 8 elements | 10,920.0 | 1,310.0 | 8.34× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,780.0 | 570.0 | 8.39× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,410.0 | 2,790.0 | 8.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 2,000.0 | 8.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 190.0 | 8.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 190.0 | 8.63× faster |
| mean | 1,024 elements | 3,379.0 | 390.5 | 8.65× faster |
| hstack | 3 elements | 1,724.6 | 199.3 | 8.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: all | 8 × 3, float64 | 2,090.0 | 240.0 | 8.71× faster |
| indices | 2 × 2 | 2,736.0 | 312.5 | 8.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,740.0 | 880.0 | 8.80× faster |
| zeros like | 3 elements | 1,078.0 | 122.2 | 8.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,955.0 | 560.0 | 8.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,550.0 | 400.0 | 8.88× faster |
| clip | 3 elements | 2,168.3 | 244.1 | 8.88× faster |
| Output reuse: take | 512 × 3, float64 | 5,960.0 | 670.0 | 8.90× faster |
| random.uniform | 3 elements | 2,109.5 | 236.5 | 8.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,575.0 | 620.0 | 8.99× faster |
| any | 3 elements | 2,172.0 | 241.5 | 8.99× faster |
| outer | 3 elements | 2,343.0 | 260.0 | 9.01× faster |
| unique: return index | 8 elements | 5,600.0 | 620.0 | 9.03× faster |
| diagflat | 32 elements | 5,170.0 | 568.5 | 9.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| Output reuse: any | 8 × 3, float64 | 2,105.0 | 230.0 | 9.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,715.0 | 6,175.0 | 9.18× faster |
| linspace | 1,024 elements | 6,725.3 | 731.8 | 9.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.0 | 205.0 | 9.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,635.0 | 605.0 | 9.31× faster |
| amin | 3 elements | 1,310.9 | 140.3 | 9.34× faster |
| dot | 3 elements | 774.4 | 82.6 | 9.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,170.0 | 6,095.0 | 9.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 150.0 | 9.40× faster |
| tile | 1,024 elements | 3,501.5 | 372.5 | 9.40× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,480.0 | 475.0 | 9.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| linspace: dtype=int64 | 8 samples | 6,560.0 | 690.0 | 9.51× faster |
| amax | 3 elements | 1,363.4 | 143.1 | 9.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,560.0 | 6,430.0 | 9.57× faster |
| ptp | 3 elements | 2,470.0 | 256.5 | 9.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,400.0 | 5,870.0 | 9.78× faster |
| interp.periodic | 3 elements | 12,011.0 | 1,210.0 | 9.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,375.0 | 6,165.0 | 9.96× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,215.0 | 6,135.0 | 9.98× faster |
| tan | 1,024 elements | 6,289.3 | 627.5 | 10.02× faster |
| diagflat | 3 elements | 4,581.0 | 457.0 | 10.02× faster |
| cumprod | 3 elements | 1,435.6 | 142.8 | 10.05× faster |
| 3D vector dot product | pre-existing rows | 791.3 | 78.3 | 10.11× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,695.0 | 5,695.0 | 10.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,760.0 | 5,860.0 | 10.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,155.0 | 210.0 | 10.26× faster |
| 2D vector dot product | pre-existing rows | 806.2 | 78.5 | 10.27× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 2,700.0 | 10.30× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,900.0 | 2,700.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 9,305.0 | 900.0 | 10.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,400.0 | 10.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,975.0 | 570.0 | 10.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,960.0 | 1,900.0 | 10.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,245.0 | 1,920.0 | 10.54× faster |
| sum | 3 elements | 1,378.0 | 130.6 | 10.55× faster |
| arccos | 1,024 elements | 6,389.1 | 604.0 | 10.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,630.0 | 1,940.0 | 10.63× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,315.0 | 590.0 | 10.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,150.0 | 5,100.0 | 10.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 300.0 | 10.83× faster |
| isposinf | 3 elements | 1,996.0 | 183.5 | 10.88× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,790.0 | 530.0 | 10.92× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,000.0 | 5,100.0 | 10.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,400.0 | 400.0 | 11.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,315.0 | 210.0 | 11.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,470.0 | 1,570.0 | 11.13× faster |
| unique: axis=0, return counts | 512 × 2 | 226,875.0 | 20,120.0 | 11.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,300.0 | 2,500.0 | 11.32× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,190.0 | 280.0 | 11.39× faster |
| linspace: dtype=float64 | 8 samples | 6,080.0 | 530.0 | 11.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,800.0 | 2,300.0 | 11.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,470.0 | 380.0 | 11.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,590.0 | 220.0 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,220.0 | 270.0 | 11.93× faster |
| 3D vector squared length | pre-existing rows | 824.2 | 68.2 | 12.09× faster |
| 2D vector squared length | pre-existing rows | 822.5 | 68.0 | 12.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,825.0 | 150.0 | 12.17× faster |
| linspace: dtype=bool | 8 samples | 6,330.0 | 520.0 | 12.17× faster |
| squared length | 3 elements | 886.1 | 71.8 | 12.34× faster |
| unique: axis=0, return index | 512 × 2 | 248,895.0 | 20,125.0 | 12.37× faster |
| nansum | 3 elements, finite/NaN | 4,430.0 | 358.0 | 12.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 1,300.0 | 12.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 1,300.0 | 12.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,500.0 | 2,000.0 | 12.75× faster |
| mean | 3 elements | 2,856.0 | 221.5 | 12.89× faster |
| linspace: endpoint=False | 8 samples | 4,840.0 | 370.0 | 13.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 400.0 | 13.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,860.0 | 370.0 | 13.14× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,300.0 | 2,000.0 | 13.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,120.0 | 20,285.0 | 13.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,435.0 | 560.0 | 13.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,950.0 | 1,200.0 | 13.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 1,100.0 | 13.36× faster |
| linspace: retstep=True | 8 samples | 5,385.0 | 400.0 | 13.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,300.0 | 1,200.0 | 13.58× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 53,360.0 | 3,910.0 | 13.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 900.0 | 13.67× faster |
| unravel index | 1,024 elements | 15,385.0 | 1,120.5 | 13.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,450.0 | 900.0 | 13.83× faster |
| distance | 3 elements | 2,184.1 | 155.4 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,500.0 | 1,100.0 | 14.09× faster |
| all | 3 elements | 2,077.0 | 146.7 | 14.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,115.0 | 4,020.0 | 14.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,250.0 | 1,200.0 | 14.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,300.0 | 14.38× faster |
| tile | 3 elements | 2,925.5 | 201.5 | 14.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,650.0 | 250.0 | 14.60× faster |
| any | 1,024 elements | 3,559.5 | 243.0 | 14.65× faster |
| random.seed | seed value | 1,415.0 | 92.5 | 15.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,150.0 | 1,100.0 | 15.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,020.0 | 3,910.0 | 15.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,865.0 | 3,890.0 | 15.65× faster |
| linalg.norm | 3 elements | 1,486.1 | 93.8 | 15.84× faster |
| 2D vector length (norm) | pre-existing rows | 1,407.7 | 88.3 | 15.94× faster |
| random.randint | 3 elements | 5,009.0 | 312.5 | 16.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,650.0 | 1,100.0 | 16.05× faster |
| 3D vector length (norm) | pre-existing rows | 1,443.2 | 89.7 | 16.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| 2D vector distance | pre-existing rows | 2,334.7 | 142.6 | 16.37× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,960.0 | 180.0 | 16.44× faster |
| roll | 1,024 elements | 9,612.0 | 580.5 | 16.56× faster |
| 3D vector squared distance | pre-existing rows | 1,412.6 | 85.1 | 16.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 300.0 | 16.67× faster |
| determinant | 3 × 3 | 3,000.5 | 180.0 | 16.67× faster |
| squared distance | 3 elements | 1,480.4 | 88.8 | 16.67× faster |
| Output reuse: mean | 8 × 3, float64 | 4,510.0 | 270.0 | 16.70× faster |
| linalg.det | 3 × 3 | 3,069.8 | 180.7 | 16.99× faster |
| 3D vector distance | pre-existing rows | 2,310.0 | 135.7 | 17.02× faster |
| 2D vector squared distance | pre-existing rows | 1,411.3 | 82.8 | 17.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,480.0 | 960.0 | 17.17× faster |
| argwhere | 3 elements | 2,636.0 | 152.4 | 17.30× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,635.0 | 210.0 | 17.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 300.0 | 17.33× faster |
| Output reuse: any | 512 × 3, float64 | 8,650.0 | 490.0 | 17.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 300.0 | 17.67× faster |
| unique | 1,024 elements | 13,569.0 | 766.5 | 17.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,500.0 | 900.0 | 18.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,600.0 | 900.0 | 18.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,600.0 | 900.0 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,750.0 | 900.0 | 18.61× faster |
| normalize | 3 elements | 2,464.6 | 131.1 | 18.80× faster |
| roll | 3 elements | 8,459.0 | 447.0 | 18.92× faster |
| Output reuse: var | 8 × 3, float64 | 10,900.0 | 570.0 | 19.12× faster |
| unique: return counts | 8 elements | 10,210.0 | 530.0 | 19.26× faster |
| Output reuse: std | 8 × 3, float64 | 11,300.0 | 585.0 | 19.32× faster |
| nanmin | 3 elements, finite/NaN | 2,988.0 | 154.5 | 19.34× faster |
| nanmax | 3 elements, finite/NaN | 3,006.5 | 154.5 | 19.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,600.0 | 900.0 | 19.56× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,450.0 | 2,870.0 | 19.67× faster |
| 2D vector normalization | pre-existing rows | 2,435.5 | 121.4 | 20.06× faster |
| 3D vector normalization | pre-existing rows | 2,483.8 | 123.8 | 20.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,100.0 | 700.0 | 20.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 75,645.0 | 3,730.0 | 20.28× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,045.0 | 3,630.0 | 20.40× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,535.0 | 220.0 | 20.61× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,500.0 | 600.0 | 20.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,710.0 | 270.0 | 21.15× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,200.0 | 895.0 | 21.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,720.0 | 2,590.0 | 21.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,300.0 | 800.0 | 21.62× faster |
| linspace | 3 elements | 5,395.5 | 249.1 | 21.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,410.0 | 2,600.0 | 21.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,600.0 | 800.0 | 22.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,320.0 | 3,400.0 | 22.45× faster |
| Arguments: unique equal nan | 8 elements | 9,980.0 | 440.0 | 22.68× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,100.0 | 700.0 | 23.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,425.0 | 3,555.0 | 23.19× faster |
| Arguments: unique options | 8 elements | 18,920.0 | 800.0 | 23.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,400.0 | 600.0 | 24.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,625.0 | 2,440.0 | 24.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,500.0 | 600.0 | 24.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,500.0 | 600.0 | 24.17× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,930.0 | 450.0 | 24.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,505.0 | 450.0 | 25.57× faster |
| Arguments: var correction | 8 × 3, float64 | 11,100.0 | 430.0 | 25.81× faster |
| Array protocol: contains | 3 int64 elements | 1,730.9 | 66.6 | 25.99× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,775.0 | 410.0 | 26.28× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,800.0 | 600.0 | 26.33× faster |
| Arguments: std correction | 8 × 3, float64 | 11,190.0 | 420.0 | 26.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,480.0 | 400.0 | 28.70× faster |
| unique | 3 elements | 7,900.0 | 260.9 | 30.28× faster |
| std | 3 elements | 10,902.0 | 297.5 | 36.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 33,300.0 | 900.0 | 37.00× faster |
| isclose | 3 elements | 15,789.0 | 415.5 | 38.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,745.0 | 940.0 | 46.54× faster |
| unique: axis=0, return index | 8 × 2 | 33,305.0 | 630.0 | 52.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,350.0 | 900.0 | 55.94× faster |
| unique: axis=0, return counts | 8 × 2 | 39,690.0 | 630.0 | 63.00× faster |
| allclose | 3 elements | 17,693.0 | 273.5 | 64.69× faster |
| cross | 3 elements | 17,993.5 | 139.7 | 128.80× faster |
| 3D vector cross product | pre-existing rows | 20,116.5 | 137.6 | 146.20× faster |
| Array protocol: repr | 3 int64 elements | 21,315.5 | 100.6 | 211.88× faster |
| coplanar | 4 points | 24,048.0 | 69.5 | 346.01× faster |
| coplanar | 1,024 points | 1,550,866.5 | 2,125.5 | 729.65× faster |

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
