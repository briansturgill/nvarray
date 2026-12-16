# nvarray full benchmark (amd64, windows)

**2026-12-16 05:27 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.38× faster** · Average nvarray vs NumPy: **5.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 92.5 | 96.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 97.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 95.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 94.0 | 1.03× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 248.5 | 249.7 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.9 | 53.7 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 54.1 | 53.5 | 1.01× faster |
| Array method: tobytes | 3 elements | 100.5 | 98.9 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 27,475.0 | 26,340.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,935.0 | 18,890.0 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,540.0 | 9,965.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,300.0 | 12,470.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 338.9 | 317.1 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,485.0 | 8,760.0 | 1.08× faster |
| sin out | 512 elements | 2,870.0 | 2,650.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,510.0 | 11,550.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,880.0 | 25,720.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,990.0 | 7,360.0 | 1.09× faster |
| Array method: tolist | 3 elements | 138.3 | 127.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,960.0 | 7,240.0 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,960.0 | 9,050.0 | 1.10× faster |
| log10 | 1,024 elements | 5,693.0 | 5,130.5 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,908.5 | 77,338.5 | 1.11× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,790.0 | 7,850.0 | 1.12× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,455.0 | 8,440.0 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,410.0 | 5,710.0 | 1.12× faster |
| arcsinh | 1,024 elements | 18,060.0 | 16,077.5 | 1.12× faster |
| arcsin | 1,024 elements | 6,520.5 | 5,798.5 | 1.12× faster |
| log2 | 1,024 elements | 8,895.5 | 7,860.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 213.7 | 188.8 | 1.13× faster |
| log1p | 1,024 elements | 7,562.0 | 6,665.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,281.0 | 5,511.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,650.4 | 2,316.9 | 1.14× faster |
| sinh | 1,024 elements | 8,472.5 | 7,392.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,165.5 | 64,691.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| log | 1,024 elements | 5,553.0 | 4,781.0 | 1.16× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,130.0 | 6,975.0 | 1.17× faster |
| Array method: transpose | 3 elements | 229.5 | 194.5 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,174.0 | 56,822.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 200.0 | 168.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,881.0 | 45,122.0 | 1.19× faster |
| Array method: reshape | 3 elements | 244.6 | 204.3 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| exp | 1,024 elements | 5,516.0 | 4,581.0 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,065.0 | 11,550.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 229.5 | 188.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 3,000.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,750.0 | 3,845.0 | 1.24× faster |
| Array method: tolist | 1,024 elements | 19,852.0 | 16,022.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| arctan | 1,024 elements | 5,822.5 | 4,650.5 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,145.0 | 11,250.0 | 1.26× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,700.0 | 1,300.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 640.0 | 1.31× faster |
| fmax | 1,024 elements | 852.0 | 642.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,800.0 | 1.36× faster |
| sign | 1,024 elements | 1,577.1 | 1,155.4 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 169.0 | 123.5 | 1.37× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| Output reuse: sin | 512 × 3, float64 | 5,065.0 | 3,665.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 610.0 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| fmin | 1,024 elements | 869.5 | 620.0 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,346.2 | 2,377.3 | 1.41× faster |
| fmin.different | 1,024 elements | 810.0 | 573.0 | 1.41× faster |
| minimum | 1,024 elements | 832.9 | 586.6 | 1.42× faster |
| float64 | scalar 3 | 128.0 | 90.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| iterable | 1,024 elements | 125.0 | 87.5 | 1.43× faster |
| divide | 1,024 elements | 1,018.7 | 708.9 | 1.44× faster |
| maximum | 1,024 elements | 854.7 | 594.0 | 1.44× faster |
| float64 | scalar 1,024 | 131.0 | 91.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,700.0 | 1.44× faster |
| iterable | 3 elements | 125.5 | 86.5 | 1.45× faster |
| Array method: ravel | 1,024 elements | 152.8 | 105.3 | 1.45× faster |
| true divide | 1,024 elements | 978.1 | 673.9 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,950.0 | 1.46× faster |
| logical not | 1,024 elements | 1,230.9 | 838.7 | 1.47× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,400.0 | 1,630.0 | 1.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,635.0 | 18,730.0 | 1.48× faster |
| pow | 3 elements | 484.1 | 328.1 | 1.48× faster |
| isnan | 1,024 elements | 738.5 | 498.5 | 1.48× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 816.9 | 536.9 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 1,250.0 | 820.0 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,870.0 | 1,880.0 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 3,100.0 | 1.53× faster |
| sqrt | 1,024 elements | 1,184.4 | 767.9 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 829.7 | 535.0 | 1.55× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 440.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,300.0 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,565.0 | 19,380.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 380.0 | 1.58× faster |
| trunc | 1,024 elements | 771.0 | 486.5 | 1.58× faster |
| add | 3 elements | 427.5 | 269.4 | 1.59× faster |
| isscalar | 3 elements | 635.0 | 400.0 | 1.59× faster |
| multiply | 3 elements | 425.5 | 267.4 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,480.0 | 930.0 | 1.59× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 355.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,690.0 | 1,050.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| sqrt out | 512 elements | 840.0 | 520.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,810.0 | 1,110.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 14,100.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| frombuffer.writable | 3 elements | 270.0 | 164.5 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| ndim | 3 elements | 202.0 | 122.5 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 264.0 | 160.0 | 1.65× faster |
| Array method: ravel | 3 elements | 152.8 | 92.4 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| subtract | 3 elements | 408.7 | 247.1 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| integer divide | 1,024 elements, int64 | 2,780.3 | 1,668.8 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 13,700.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| floor | 1,024 elements | 751.1 | 447.1 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| Arguments: transpose axes | 512 × 3, float64 | 515.0 | 305.0 | 1.69× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,590.0 | 3,895.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 910.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,050.0 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| remainder | 3 elements | 456.5 | 267.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 1,100.0 | 643.3 | 1.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,300.0 | 760.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,850.0 | 14,500.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,150.0 | 13,500.0 | 1.71× faster |
| isfinite | 1,024 elements | 767.5 | 447.5 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 13,700.0 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,900.0 | 1,685.0 | 1.72× faster |
| mod | 3 elements | 481.0 | 279.4 | 1.72× faster |
| nvarray | 3 elements | 183.2 | 106.2 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| zeros | 3 elements | 192.3 | 110.8 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,410.0 | 7,675.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| empty | 3 elements | 180.2 | 102.8 | 1.75× faster |
| trunc | 3 elements | 387.0 | 220.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,850.0 | 14,050.0 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,304.2 | 2,429.2 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,200.0 | 1.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,675.0 | 15,530.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,091.4 | 612.0 | 1.78× faster |
| ceil | 1,024 elements | 806.5 | 452.0 | 1.78× faster |
| flip | 1,024 elements | 492.5 | 275.5 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 620.0 | 1.79× faster |
| flip | 3 elements | 505.0 | 282.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,400.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,950.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,950.0 | 2,200.0 | 1.80× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 990.0 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,905.0 | 15,520.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| negative | 1,024 elements | 709.3 | 392.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,200.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| zeros | 1,024 elements | 342.3 | 188.2 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 570.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| fmax | 3 elements | 450.0 | 245.5 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,100.0 | 1.84× faster |
| true divide | 3 elements | 395.8 | 215.2 | 1.84× faster |
| logical and | 1,024 elements | 1,575.8 | 856.3 | 1.84× faster |
| floor divide | 3 elements | 468.0 | 254.3 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| fmin | 3 elements | 455.0 | 246.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,900.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,725.0 | 15,530.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| divide | 3 elements | 416.1 | 224.9 | 1.85× faster |
| fabs | 3 elements | 377.5 | 203.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| ndim | 1,024 elements | 198.0 | 106.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,250.0 | 5,500.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,113.7 | 597.5 | 1.86× faster |
| var | 1,024 elements | 11,324.0 | 6,068.5 | 1.87× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: square | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,200.0 | 1.88× faster |
| signbit | 1,024 elements | 737.5 | 392.5 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,740.0 | 7,305.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,350.0 | 5,500.0 | 1.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,500.0 | 15,675.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,063.2 | 1,094.3 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,342.9 | 3,889.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,500.0 | 1.89× faster |
| absolute | 1,024 elements | 740.7 | 391.3 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| abs | 1,024 elements | 744.5 | 392.4 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,769.0 | 27,256.5 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 7,852.3 | 4,124.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| equal | 1,024 elements | 711.5 | 373.4 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,758.3 | 1,963.9 | 1.91× faster |
| empty like | 3 elements | 333.0 | 174.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 436.4 | 227.6 | 1.92× faster |
| subtract | 1,024 elements | 746.7 | 389.2 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 11,500.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,850.0 | 12,400.0 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.0 | 12,100.0 | 1.93× faster |
| size | 3 elements | 238.0 | 123.5 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,771.2 | 1,436.1 | 1.93× faster |
| linalg.norm | 1,024 elements | 1,720.4 | 891.4 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| less | 1,024 elements | 721.9 | 371.8 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,800.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 380.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,800.0 | 1.95× faster |
| size | 1,024 elements | 243.0 | 124.0 | 1.96× faster |
| greater equal | 1,024 elements | 734.0 | 374.5 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| Array method: min | 1,024 elements | 950.9 | 483.9 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,800.0 | 12,600.0 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 446.7 | 226.8 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,050.0 | 11,700.0 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| integer add | 3 elements, int64 | 397.2 | 200.9 | 1.98× faster |
| nvarray | 1,024 elements | 324.4 | 163.5 | 1.98× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,330.0 | 670.0 | 1.99× faster |
| greater | 1,024 elements | 735.1 | 370.2 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 443.3 | 222.4 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 2,309.9 | 1,158.2 | 1.99× faster |
| isscalar | 1,024 elements | 618.5 | 310.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| Array method: max | 1,024 elements | 950.0 | 474.8 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,850.0 | 11,900.0 | 2.00× faster |
| integer multiply | 3 elements, int64 | 445.0 | 222.0 | 2.00× faster |
| var | 3 elements | 9,498.0 | 4,733.0 | 2.01× faster |
| arcsin | 3 elements | 415.0 | 206.0 | 2.01× faster |
| add | 1,024 elements | 803.3 | 398.5 | 2.02× faster |
| empty | 1,024 elements | 228.7 | 113.4 | 2.02× faster |
| square | 3 elements | 396.0 | 196.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 2,164.8 | 1,071.2 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 870.0 | 430.0 | 2.02× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 410.0 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,470.0 | 1,220.0 | 2.02× faster |
| rint | 3 elements | 402.0 | 198.5 | 2.03× faster |
| logical xor | 3 elements | 427.8 | 211.0 | 2.03× faster |
| mod | 1,024 elements | 14,895.0 | 7,336.4 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| remainder | 1,024 elements | 14,201.0 | 6,987.6 | 2.03× faster |
| multiply | 1,024 elements | 799.4 | 393.2 | 2.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,612.0 | 4,235.5 | 2.03× faster |
| log | 3 elements | 393.5 | 193.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,850.0 | 12,200.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 240.0 | 2.04× faster |
| fmin.different | 3 elements | 416.5 | 204.0 | 2.04× faster |
| expm1 | 3 elements | 409.5 | 200.5 | 2.04× faster |
| integer mod | 1,024 elements, int64 | 7,678.6 | 3,757.1 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 11,300.0 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 215.0 | 2.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,240.0 | 1,580.0 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 475.2 | 231.7 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 3D vector addition | pre-existing rows | 474.0 | 230.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| sinh | 3 elements | 418.5 | 202.5 | 2.07× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 474.8 | 228.3 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 250.0 | 2.08× faster |
| Array method: copy | 3 elements | 281.0 | 135.0 | 2.08× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,660.0 | 11,360.0 | 2.08× faster |
| normalize | 1,024 elements | 3,301.4 | 1,584.9 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,800.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,250.0 | 3,000.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 3,600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,600.0 | 2,685.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,400.0 | 2.09× faster |
| fromiter | 3 elements | 672.0 | 321.5 | 2.09× faster |
| rint | 1,024 elements | 749.5 | 358.5 | 2.09× faster |
| log1p | 3 elements | 396.5 | 189.5 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| integer true divide | 1,024 elements, int64 | 2,902.1 | 1,384.5 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,100.0 | 2.10× faster |
| not equal | 1,024 elements | 729.9 | 348.1 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 9,200.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| logical or | 3 elements | 430.4 | 204.8 | 2.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 780.0 | 370.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| log2 | 3 elements | 418.0 | 198.0 | 2.11× faster |
| signbit | 3 elements | 429.5 | 203.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,906.0 | 6,566.0 | 2.12× faster |
| power | 1,024 elements | 17,161.0 | 8,100.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,100.0 | 2.12× faster |
| arctan | 3 elements | 394.5 | 186.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 930.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| Array method: flatten | 3 elements | 306.5 | 143.8 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| less equal | 1,024 elements | 734.6 | 343.5 | 2.14× faster |
| right shift | 3 elements | 407.9 | 190.5 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| left shift | 3 elements | 430.6 | 200.9 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,650.0 | 8,600.0 | 2.17× faster |
| array | 3 elements | 393.7 | 181.4 | 2.17× faster |
| log10 | 3 elements | 409.5 | 188.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 417.1 | 191.4 | 2.18× faster |
| square | 1,024 elements | 709.5 | 325.5 | 2.18× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 550.0 | 2.18× faster |
| Arguments: fromiter count | 8 Python integers | 840.0 | 385.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 9,200.0 | 2.19× faster |
| pow | 1,024 elements | 18,855.0 | 8,602.0 | 2.19× faster |
| isinf | 1,024 elements | 770.5 | 351.5 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,050.0 | 2.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,670.0 | 760.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| radians | 3 elements | 390.1 | 177.2 | 2.20× faster |
| deg2rad | 3 elements | 390.4 | 177.2 | 2.20× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,300.0 | 590.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,300.0 | 9,200.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| exp | 3 elements | 431.5 | 195.5 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 451.8 | 204.1 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 12,100.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| bitwise and | 3 elements | 424.1 | 190.9 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| frombuffer | 3 elements | 282.5 | 127.0 | 2.22× faster |
| argmax | 1,024 elements | 1,220.5 | 548.5 | 2.23× faster |
| arctan2 | 3 elements | 465.3 | 208.9 | 2.23× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,540.0 | 690.0 | 2.23× faster |
| degrees | 3 elements | 388.7 | 174.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,600.0 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,680.0 | 750.0 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 6,173.3 | 2,751.5 | 2.24× faster |
| rad2deg | 3 elements | 388.3 | 173.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,250.0 | 9,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,900.0 | 12,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,610.0 | 715.0 | 2.25× faster |
| integer power | 3 elements, int64 | 423.4 | 188.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 12,200.0 | 2.25× faster |
| integer pow | 3 elements, int64 | 398.6 | 176.8 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 813.9 | 359.6 | 2.26× faster |
| Array method: flatten | 1,024 elements | 578.0 | 255.1 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,650.0 | 12,200.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 436.9 | 191.9 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,600.0 | 2.28× faster |
| bitwise or | 3 elements | 434.9 | 190.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 4,500.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| integer subtract | 3 elements, int64 | 476.6 | 208.2 | 2.29× faster |
| Array method: astype | 1,024 elements | 1,028.6 | 449.3 | 2.29× faster |
| isfinite | 3 elements | 443.0 | 193.5 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 1,900.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| power | 3 elements | 900.5 | 392.3 | 2.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,310.0 | 2,310.0 | 2.30× faster |
| matmul | 1,024 elements | 1,044.9 | 454.1 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,400.0 | 9,300.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 422.0 | 183.3 | 2.30× faster |
| frombuffer | 1,024 elements | 284.5 | 123.5 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 490.0 | 2.31× faster |
| bitwise xor | 3 elements | 431.8 | 186.9 | 2.31× faster |
| integer less | 1,024 elements, int64 | 819.6 | 354.7 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| isnan | 3 elements | 444.0 | 192.0 | 2.31× faster |
| Output reuse: amax | 512 × 3, float64 | 16,065.0 | 6,945.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,700.0 | 12,400.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 829.6 | 358.2 | 2.32× faster |
| integer remainder | 3 elements, int64 | 423.3 | 182.7 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,750.0 | 12,400.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,750.0 | 12,400.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| nanmin | 1,024 elements, finite/NaN | 3,192.0 | 1,372.0 | 2.33× faster |
| integer less | 3 elements, int64 | 428.6 | 184.2 | 2.33× faster |
| integer less equal | 1,024 elements, int64 | 832.6 | 357.3 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 439.7 | 188.3 | 2.34× faster |
| cumprod | 1,024 elements | 5,145.3 | 2,201.6 | 2.34× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 415.0 | 2.34× faster |
| isinf | 3 elements | 441.0 | 188.5 | 2.34× faster |
| integer equal | 3 elements, int64 | 404.2 | 172.4 | 2.34× faster |
| Array method: astype | 3 elements | 379.9 | 161.9 | 2.35× faster |
| ceil | 3 elements | 399.9 | 170.3 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| floor | 3 elements | 400.1 | 169.8 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 428.4 | 180.0 | 2.38× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.0 | 470.0 | 2.38× faster |
| hypot | 3 elements | 434.1 | 182.1 | 2.38× faster |
| integer not equal | 3 elements, int64 | 429.8 | 180.1 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,900.0 | 10,850.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| copy | 3 elements | 500.5 | 209.5 | 2.39× faster |
| integer equal | 1,024 elements, int64 | 724.6 | 303.2 | 2.39× faster |
| bincount | 3 elements | 499.5 | 209.0 | 2.39× faster |
| column stack | 1,024 elements | 3,498.5 | 1,463.5 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 1,650.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| less | 3 elements | 438.9 | 182.8 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 466.9 | 194.4 | 2.40× faster |
| greater | 3 elements | 440.3 | 183.2 | 2.40× faster |
| logical or | 1,024 elements | 1,593.9 | 662.9 | 2.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,070.0 | 13,325.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer greater | 3 elements, int64 | 433.0 | 179.4 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 435.7 | 180.3 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 707.2 | 292.6 | 2.42× faster |
| less equal | 3 elements | 439.0 | 181.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| logical and | 3 elements | 431.4 | 177.5 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 365.0 | 150.0 | 2.43× faster |
| dot | 1,024 elements | 844.2 | 346.8 | 2.43× faster |
| greater equal | 3 elements | 442.7 | 181.7 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| nanmax | 1,024 elements, finite/NaN | 3,347.0 | 1,373.0 | 2.44× faster |
| not equal | 3 elements | 440.2 | 180.2 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| floor divide | 1,024 elements | 15,104.0 | 6,173.2 | 2.45× faster |
| equal | 3 elements | 443.7 | 181.3 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,850.0 | 3,200.0 | 2.45× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| concatenate | 3 elements | 770.5 | 313.5 | 2.46× faster |
| copysign | 3 elements | 438.0 | 178.0 | 2.46× faster |
| Output reuse: equal | 512 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 280.0 | 2.46× faster |
| integer divmod | 3 elements, int64 | 1,029.0 | 417.2 | 2.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,160.0 | 470.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 997.5 | 401.5 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 467.7 | 188.1 | 2.49× faster |
| reshape | 1,024 elements | 702.0 | 282.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 800.0 | 2.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,000.0 | 1,200.0 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,920.0 | 1,960.0 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,495.0 | 6,150.0 | 2.52× faster |
| Output reuse: amin | 512 × 3, float64 | 15,690.0 | 6,225.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,200.0 | 8,400.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 170.0 | 2.53× faster |
| operator.divmod | 3 elements | 1,186.3 | 467.6 | 2.54× faster |
| Array method: copy | 1,024 elements | 522.2 | 205.4 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,150.0 | 10,650.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 6,555.0 | 2,570.0 | 2.55× faster |
| transpose | 1 × 3 | 386.5 | 151.5 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,885.0 | 1,520.0 | 2.56× faster |
| integer operator.less | 1,024 elements, int64 | 863.1 | 337.2 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 4,600.0 | 2.57× faster |
| round.decimals | 3 elements | 2,874.0 | 1,118.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,750.0 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,250.0 | 7,450.0 | 2.58× faster |
| arccos | 3 elements | 407.1 | 157.5 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 804.6 | 311.0 | 2.59× faster |
| transpose | 16 × 64 | 397.5 | 153.0 | 2.60× faster |
| tan | 3 elements | 397.0 | 152.8 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| operator.floordiv | 3 elements | 497.4 | 191.2 | 2.60× faster |
| maximum | 3 elements | 442.6 | 170.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 415.5 | 159.5 | 2.61× faster |
| nonzero | 3 elements | 550.0 | 211.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,050.0 | 2,700.0 | 2.61× faster |
| integer negative | 3 elements, int64 | 393.2 | 150.3 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 10,200.0 | 2.62× faster |
| Output reuse: less | 512 × 3, float64 | 995.0 | 380.0 | 2.62× faster |
| integer operator.negative | 1,024 elements, int64 | 721.2 | 274.8 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,750.0 | 2.63× faster |
| logical not | 3 elements | 397.0 | 151.0 | 2.63× faster |
| minimum | 3 elements | 443.2 | 168.3 | 2.63× faster |
| logical xor | 1,024 elements | 2,141.1 | 812.6 | 2.63× faster |
| operator.left shift | 3 elements | 481.9 | 182.5 | 2.64× faster |
| operator.right shift | 3 elements | 484.3 | 183.3 | 2.64× faster |
| sign | 3 elements | 400.3 | 151.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,500.0 | 10,400.0 | 2.64× faster |
| atleast 1d | 3 elements | 301.5 | 114.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,550.0 | 10,400.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| bitwise not | 3 elements | 396.0 | 149.3 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,500.0 | 8,100.0 | 2.65× faster |
| indices | 32 × 32 | 4,039.0 | 1,521.5 | 2.65× faster |
| result type | 1,024 elements | 210.0 | 79.1 | 2.65× faster |
| atleast 1d | 1,024 elements | 301.5 | 113.5 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 1,900.0 | 2.66× faster |
| sin | 3 elements | 397.4 | 149.5 | 2.66× faster |
| bitwise invert | 3 elements | 395.4 | 148.5 | 2.66× faster |
| shape | 3 elements | 225.0 | 84.5 | 2.66× faster |
| cos | 3 elements | 393.5 | 147.7 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| result type | 3 elements | 210.0 | 78.6 | 2.67× faster |
| shape | 1,024 elements | 224.5 | 84.0 | 2.67× faster |
| invert | 3 elements | 395.8 | 148.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 481.0 | 179.6 | 2.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 908.3 | 339.0 | 2.68× faster |
| interp.unordered | 1,024 elements | 37,178.0 | 13,863.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| integer minimum | 3 elements, int64 | 431.4 | 160.6 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 915.2 | 340.1 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,450.0 | 9,800.0 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| positive | 3 elements | 395.7 | 146.5 | 2.70× faster |
| integer positive | 3 elements, int64 | 390.8 | 144.6 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.greater | 1,024 elements, int64 | 919.2 | 339.1 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,150.0 | 7,800.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,750.0 | 10,600.0 | 2.71× faster |
| inner | 1,024 elements | 1,073.0 | 395.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: searchsorted right | 512 elements | 1,210.0 | 445.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 432.5 | 158.9 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 415.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 9,800.0 | 2.72× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,400.0 | 8,200.0 | 2.73× faster |
| array equal | 1,024 elements | 2,322.0 | 849.5 | 2.73× faster |
| unravel index | 3 elements | 877.0 | 320.5 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 7,600.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 496.7 | 181.2 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,800.0 | 10,500.0 | 2.74× faster |
| integer absolute | 3 elements, int64 | 389.0 | 141.8 | 2.74× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.4 | 174.3 | 2.74× faster |
| count nonzero | 3 elements | 301.0 | 109.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 555.0 | 2.76× faster |
| integer abs | 3 elements, int64 | 388.5 | 140.9 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 1,900.0 | 2.76× faster |
| arcsinh | 3 elements | 648.0 | 234.5 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,500.0 | 2.77× faster |
| squared length | 1,024 elements | 925.6 | 333.4 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 21,725.0 | 7,820.0 | 2.78× faster |
| diagonal | 1 × 3 | 683.0 | 245.5 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| diagonal | 32 × 32 | 701.5 | 250.5 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,900.0 | 6,700.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,050.0 | 6,700.0 | 2.84× faster |
| bitwise not | 1,024 elements | 1,059.0 | 372.4 | 2.84× faster |
| reshape | 3 elements | 737.0 | 259.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,500.0 | 7,200.0 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 489.0 | 171.7 | 2.85× faster |
| invert | 1,024 elements | 1,060.0 | 371.6 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| operator.xor | 3 elements | 482.4 | 168.8 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 471.3 | 164.8 | 2.86× faster |
| bitwise invert | 1,024 elements | 1,062.1 | 370.6 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,190.0 | 1,460.0 | 2.87× faster |
| integer operator.power | 3 elements, int64 | 483.3 | 168.4 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,650.0 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,800.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,850.0 | 2.92× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.0 | 880.0 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 373.0 | 127.7 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 473.2 | 161.9 | 2.92× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| around.decimals | 3 elements | 2,926.0 | 996.0 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 4,150.0 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,350.0 | 2,500.0 | 2.94× faster |
| concatenate | 1,024 elements | 1,425.0 | 484.0 | 2.94× faster |
| integer operator.equal | 3 elements, int64 | 477.1 | 161.9 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 480.1 | 162.4 | 2.96× faster |
| integer subtract | 1,024 elements, int64 | 1,271.1 | 429.6 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,500.0 | 2.96× faster |
| absolute | 3 elements | 409.0 | 137.9 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 484.2 | 163.1 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 482.4 | 162.4 | 2.97× faster |
| integer operator.equal | 1,024 elements, int64 | 860.5 | 289.5 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| sqrt | 3 elements | 386.3 | 129.9 | 2.97× faster |
| random.rand | 1,024 elements | 6,881.5 | 2,305.5 | 2.98× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,825.0 | 2,280.0 | 2.99× faster |
| integer operator.not equal | 1,024 elements, int64 | 875.6 | 292.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,350.0 | 1,450.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,660.0 | 1,220.0 | 3.00× faster |
| abs | 3 elements | 411.3 | 136.9 | 3.00× faster |
| empty like | 1,024 elements | 502.0 | 167.0 | 3.01× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,417.4 | 471.3 | 3.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,410.0 | 800.0 | 3.01× faster |
| squared distance | 1,024 elements | 1,985.4 | 658.8 | 3.01× faster |
| atleast 2d | 1,024 elements | 609.5 | 202.0 | 3.02× faster |
| negative | 3 elements | 409.1 | 135.5 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,400.0 | 4,100.0 | 3.02× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 400.0 | 3.02× faster |
| Array protocol: contains | 1,024 int64 elements | 2,439.7 | 804.1 | 3.03× faster |
| atleast 2d | 3 elements | 609.5 | 200.5 | 3.04× faster |
| where | 1,024 elements | 2,216.1 | 728.8 | 3.04× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,005.0 | 330.0 | 3.05× faster |
| integer operator.invert | 1,024 elements, int64 | 1,079.0 | 354.2 | 3.05× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 735.0 | 240.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 670.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,750.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 1,600.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| copy | 1,024 elements | 818.0 | 262.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,750.0 | 1,200.0 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| argmin | 1,024 elements | 1,283.5 | 410.0 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D vector unary plus | pre-existing rows | 393.3 | 125.5 | 3.13× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,650.0 | 1,800.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 397.3 | 125.7 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,585.0 | 500.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 915.5 | 288.5 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 422.6 | 133.1 | 3.18× faster |
| take | 1,024 elements | 4,409.5 | 1,388.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| operator.divmod | 1,024 elements | 9,338.8 | 2,933.9 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 426.0 | 133.8 | 3.18× faster |
| Array method: all | 1,024 elements | 2,589.8 | 812.6 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 423.3 | 132.7 | 3.19× faster |
| unique: return counts | 512 elements | 14,430.0 | 4,510.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| array equiv | 3 elements | 1,767.5 | 552.0 | 3.20× faster |
| 2D vector absolute value | pre-existing rows | 408.3 | 127.3 | 3.21× faster |
| Arguments: index range | 512 × 3, float64 | 30,240.0 | 9,425.0 | 3.21× faster |
| bitwise xor | 1,024 elements | 1,096.5 | 341.2 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 8,662.0 | 2,691.2 | 3.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,600.0 | 3.22× faster |
| Array method: prod | 3 elements | 733.0 | 227.5 | 3.22× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| bool | scalar 3 | 266.5 | 82.5 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| bool | scalar 1,024 | 268.5 | 82.5 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 7,130.0 | 2,190.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 606.5 | 186.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,040.0 | 3,070.0 | 3.27× faster |
| round.decimals | 1,024 elements | 4,366.5 | 1,334.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 4,400.0 | 3.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,990.0 | 2,135.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 1,600.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 1,600.0 | 3.28× faster |
| squeeze | 1 × 3 | 366.0 | 111.5 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| divmod | 1,024 elements | 14,496.0 | 4,399.1 | 3.30× faster |
| around.decimals | 1,024 elements | 3,838.5 | 1,164.5 | 3.30× faster |
| Arguments: fromiter count | 512 Python integers | 9,010.0 | 2,720.0 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 601.5 | 181.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,050.0 | 3.32× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,640.0 | 1,090.0 | 3.34× faster |
| bitwise and | 1,024 elements | 1,158.8 | 346.7 | 3.34× faster |
| integer multiply | 1,024 elements, int64 | 1,083.2 | 324.0 | 3.34× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,400.0 | 4,900.0 | 3.35× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,256.2 | 375.2 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: min | 3 elements | 698.7 | 207.6 | 3.37× faster |
| vecdot | 1,024 elements | 915.5 | 272.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| isclose | 1,024 elements | 19,335.5 | 5,736.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,495.0 | 740.0 | 3.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,000.0 | 3.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 370.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,898.0 | 9,706.2 | 3.39× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,560.0 | 460.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| array equal | 3 elements | 1,387.0 | 407.5 | 3.40× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,700.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,555.0 | 750.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,800.0 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 421.4 | 123.6 | 3.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 5,390.0 | 1,580.0 | 3.41× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,310.0 | 970.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.0 | 4,200.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,050.0 | 3.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| eye | 32 × 32 | 1,652.5 | 481.5 | 3.43× faster |
| Array method: max | 3 elements | 725.6 | 211.4 | 3.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,200.0 | 930.0 | 3.44× faster |
| Array method: any | 3 elements | 1,291.5 | 374.5 | 3.45× faster |
| intp | scalar 1,024 | 319.5 | 92.5 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 4,100.0 | 3.46× faster |
| count nonzero | 1,024 elements | 1,004.5 | 289.5 | 3.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,160.0 | 910.0 | 3.47× faster |
| random.rand | 3 elements | 642.5 | 185.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,849.0 | 531.0 | 3.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,020.0 | 580.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,700.0 | 3.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| linspace: dtype=bool | 512 samples | 8,200.0 | 2,340.0 | 3.50× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,148.2 | 327.4 | 3.51× faster |
| bitwise or | 1,024 elements | 1,208.3 | 344.4 | 3.51× faster |
| arange | 3 elements | 472.8 | 134.4 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 985.0 | 280.0 | 3.52× faster |
| Output reuse: maximum | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| random.uniform | 1,024 elements | 9,067.0 | 2,573.0 | 3.52× faster |
| fromiter | 1,024 elements | 17,384.5 | 4,931.5 | 3.53× faster |
| integer floor divide | 1,024 elements, int64 | 7,694.3 | 2,179.1 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 390.0 | 3.54× faster |
| 2D vector negation | pre-existing rows | 399.4 | 112.7 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: clip | 8 × 3, float64 | 2,200.0 | 620.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,300.0 | 3.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,530.0 | 430.0 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 8,830.0 | 2,480.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,400.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 630.0 | 3.57× faster |
| Array protocol: iter | 1,024 int64 elements | 33,747.0 | 9,448.0 | 3.57× faster |
| bincount | 1,024 elements | 1,618.5 | 453.0 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 356.0 | 99.5 | 3.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,540.0 | 430.0 | 3.58× faster |
| column stack | 3 elements | 2,297.5 | 640.5 | 3.59× faster |
| operator.floordiv | 1,024 elements | 8,335.1 | 2,317.6 | 3.60× faster |
| fliplr | 1,024 elements | 426.5 | 118.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector negation | pre-existing rows | 408.4 | 113.4 | 3.60× faster |
| Output reuse: round | 512 × 3, float64 | 1,630.0 | 450.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 1,600.0 | 3.62× faster |
| divmod | 3 elements | 1,156.7 | 318.3 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,330.0 | 2,015.0 | 3.64× faster |
| cumsum | 1,024 elements | 4,278.5 | 1,176.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 4,200.0 | 3.64× faster |
| fliplr | 3 elements | 430.0 | 118.0 | 3.64× faster |
| moveaxis | 16 × 64 | 2,361.5 | 647.5 | 3.65× faster |
| diag | 3 elements | 1,263.0 | 346.0 | 3.65× faster |
| flatnonzero | 3 elements | 1,077.0 | 295.0 | 3.65× faster |
| outer | 1,024 elements | 16,147.5 | 4,416.5 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,865.0 | 16,355.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 5,575.0 | 1,520.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,700.0 | 3.68× faster |
| integer add | 1,024 elements, int64 | 1,336.2 | 361.8 | 3.69× faster |
| determinant | 32 × 32 | 10,423.0 | 2,817.5 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 4,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,350.0 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 6,760.0 | 1,820.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 3,400.0 | 3.72× faster |
| ptp | 1,024 elements | 3,048.0 | 817.5 | 3.73× faster |
| copysign | 1,024 elements | 2,690.0 | 721.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 961.7 | 257.6 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,830.0 | 490.0 | 3.73× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 957.5 | 256.1 | 3.74× faster |
| ix  | 1,024 elements | 2,116.8 | 565.9 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,350.0 | 4,100.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,690.0 | 1,250.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 965.6 | 257.2 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,700.0 | 3.76× faster |
| amin | 1,024 elements | 1,533.0 | 407.3 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 940.0 | 3.77× faster |
| integer operator.add | 1,024 elements, int64 | 1,136.5 | 301.7 | 3.77× faster |
| vstack | 1,024 elements | 3,479.5 | 922.0 | 3.77× faster |
| operator.xor | 1,024 elements | 1,235.4 | 327.1 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 988.2 | 261.6 | 3.78× faster |
| Arguments: index range | 8 × 3, float64 | 2,380.0 | 630.0 | 3.78× faster |
| Output reuse: sum | 512 × 3, float64 | 7,255.0 | 1,920.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,500.0 | 4,100.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 965.0 | 254.8 | 3.79× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| allclose | 1,024 elements | 21,492.0 | 5,661.5 | 3.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,310.0 | 345.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 954.4 | 251.2 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 969.7 | 255.2 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 300.0 | 3.80× faster |
| intp | scalar 3 | 317.5 | 83.5 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 989.0 | 259.8 | 3.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 940.0 | 3.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 210.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,001.5 | 262.5 | 3.82× faster |
| ix  | 3 elements | 2,153.4 | 564.3 | 3.82× faster |
| diag | 32 elements | 1,684.0 | 441.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| vstack | 3 elements | 2,547.0 | 665.5 | 3.83× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,910.0 | 760.0 | 3.83× faster |
| moveaxis | 1 × 3 | 2,414.0 | 630.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,253.1 | 326.8 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 3,700.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 999.4 | 260.2 | 3.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,900.0 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 995.3 | 258.7 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,550.0 | 1,700.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 964.3 | 249.7 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,350.0 | 1,900.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,000.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,300.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Array protocol: iter | 3 int64 elements | 611.3 | 157.4 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,750.0 | 3.89× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,995.0 | 3,600.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,700.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 185.0 | 3.89× faster |
| array equiv | 1,024 elements | 2,734.0 | 701.0 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 705.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 997.4 | 255.4 | 3.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 320.0 | 3.91× faster |
| clip | 1,024 elements | 2,723.7 | 695.7 | 3.92× faster |
| int64 | scalar 3 | 325.0 | 83.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 370.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 966.0 | 246.3 | 3.92× faster |
| eye | 2 × 2 | 1,437.5 | 366.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 999.4 | 254.3 | 3.93× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,730.0 | 440.0 | 3.93× faster |
| Array method: sum | 1,024 elements | 1,089.5 | 277.0 | 3.93× faster |
| trace | 32 × 32 | 1,268.5 | 322.5 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| unique: return index | 512 elements | 16,830.0 | 4,260.0 | 3.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,935.0 | 740.0 | 3.97× faster |
| amax | 1,024 elements | 1,550.7 | 390.6 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,009.9 | 254.2 | 3.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,725.0 | 1,440.0 | 3.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,160.0 | 3.99× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,236.5 | 309.5 | 4.00× faster |
| diff | 3 elements | 2,148.0 | 537.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,300.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,280.0 | 820.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| isneginf | 1,024 elements | 2,755.5 | 687.0 | 4.01× faster |
| positive | 1,024 elements | 857.1 | 213.4 | 4.02× faster |
| arange | 1,024 elements | 809.4 | 200.2 | 4.04× faster |
| int64 | scalar 1,024 | 327.5 | 81.0 | 4.04× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,540.0 | 380.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| distance | 1,024 elements | 2,899.9 | 712.5 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,950.0 | 1,700.0 | 4.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,565.0 | 1,110.0 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,350.0 | 3,000.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 886.8 | 215.1 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,700.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 5,700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,050.0 | 1,700.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,600.0 | 4,000.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| linalg.det | 32 × 32 | 12,194.0 | 2,923.4 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,800.0 | 5,700.0 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 530.0 | 4.19× faster |
| stack | 1,024 elements | 3,297.9 | 787.1 | 4.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,695.0 | 1,120.0 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| cross | 1,024 × 3 | 26,072.0 | 6,203.6 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,450.0 | 5,100.0 | 4.21× faster |
| take | 3 elements | 1,060.5 | 252.0 | 4.21× faster |
| trace | 1 × 3 | 1,212.5 | 286.5 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,500.0 | 590.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,550.0 | 3,900.0 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,250.0 | 1,000.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,320.0 | 310.0 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| identity | 2 × 2 | 1,713.5 | 401.5 | 4.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,390.0 | 325.0 | 4.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,600.0 | 4.28× faster |
| ravel multi index | 3 elements | 1,091.0 | 255.0 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,700.0 | 3,200.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as right operand | 745.0 | 173.4 | 4.30× faster |
| meshgrid | two 32-element vectors | 13,274.0 | 3,079.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| diff | 1,024 elements | 3,096.5 | 716.0 | 4.32× faster |
| broadcast arrays | 1,024 elements | 1,425.5 | 329.5 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as right operand | 747.5 | 172.7 | 4.33× faster |
| broadcast arrays | 3 elements | 1,428.5 | 330.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| rollaxis | 1 × 3 | 793.0 | 183.0 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 310.0 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 751.4 | 172.2 | 4.36× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 748.8 | 171.2 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 185.0 | 4.38× faster |
| integer positive | 1,024 elements, int64 | 934.9 | 213.5 | 4.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,300.0 | 4.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,780.0 | 860.0 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 741.5 | 168.6 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,000.0 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 777.0 | 176.4 | 4.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,740.0 | 620.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| identity | 32 × 32 | 2,282.5 | 515.0 | 4.43× faster |
| 3D vector addition | existing row, tuple as right operand | 781.8 | 176.1 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,420.0 | 1,890.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 777.5 | 174.5 | 4.46× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,050.0 | 460.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,800.0 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 785.8 | 175.9 | 4.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,700.0 | 380.0 | 4.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,475.0 | 1,670.0 | 4.48× faster |
| 2D vector addition | existing row, tuple as left operand | 762.8 | 170.4 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,800.0 | 4.48× faster |
| round | 1,024 elements | 1,561.2 | 347.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 300.0 | 4.50× faster |
| searchsorted | 1,024 elements | 14,864.0 | 3,301.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 781.6 | 173.5 | 4.50× faster |
| expand dims | 1,024 elements | 1,450.0 | 320.5 | 4.52× faster |
| around | 1,024 elements | 1,747.5 | 386.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| integer true divide | 3 elements, int64 | 1,052.3 | 231.4 | 4.55× faster |
| 3D vector subtraction | existing row, tuple as right operand | 804.2 | 176.6 | 4.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 180.0 | 4.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,960.0 | 430.0 | 4.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,025.0 | 1,760.0 | 4.56× faster |
| integer divide | 3 elements, int64 | 915.1 | 200.2 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 797.8 | 173.6 | 4.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,815.0 | 1,700.0 | 4.60× faster |
| rollaxis | 16 × 64 | 822.0 | 178.5 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,700.0 | 4,700.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 4,700.0 | 4.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,250.0 | 4,600.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: stack | 8 × 3, float64 | 3,010.0 | 650.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| all | 1,024 elements | 3,265.3 | 703.8 | 4.64× faster |
| degrees | 1,024 elements | 2,063.9 | 442.5 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,100.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: std | 512 × 3, float64 | 29,995.0 | 6,420.0 | 4.67× faster |
| full | 3 elements | 919.0 | 196.5 | 4.68× faster |
| expand dims | 3 elements | 1,448.0 | 309.5 | 4.68× faster |
| nonzero | 1,024 elements | 4,517.5 | 963.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,500.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 1,300.0 | 4.69× faster |
| rad2deg | 1,024 elements | 2,072.2 | 441.5 | 4.69× faster |
| full like | 3 elements | 1,202.5 | 255.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,240.0 | 475.0 | 4.72× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 840.0 | 177.5 | 4.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,180.0 | 670.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,805.0 | 380.0 | 4.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,845.0 | 2,070.0 | 4.76× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,570.0 | 330.0 | 4.76× faster |
| Arguments: var correction | 512 × 3, float64 | 29,515.0 | 6,200.0 | 4.76× faster |
| interp.unordered | 3 elements | 961.5 | 201.5 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,400.0 | 4.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 900.0 | 4.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,960.0 | 410.0 | 4.78× faster |
| flatnonzero | 1,024 elements | 4,907.5 | 1,023.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| Output reuse: var | 512 × 3, float64 | 29,515.0 | 6,125.0 | 4.82× faster |
| hypot | 1,024 elements | 5,348.9 | 1,107.6 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| prod | 1,024 elements | 2,562.5 | 529.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 350.0 | 4.86× faster |
| vecdot | 3 elements | 843.0 | 173.5 | 4.86× faster |
| isposinf | 1,024 elements | 3,343.0 | 686.5 | 4.87× faster |
| stack | 3 elements | 2,499.9 | 512.9 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 956.6 | 196.2 | 4.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,400.0 | 4.89× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,770.0 | 6,290.0 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| where | 3 elements | 985.0 | 201.1 | 4.90× faster |
| matmul | 3 elements | 897.5 | 183.2 | 4.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 829.1 | 168.1 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.0 | 1,700.0 | 4.94× faster |
| interp | 3 elements | 1,022.0 | 206.0 | 4.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,540.0 | 710.0 | 4.99× faster |
| broadcast shapes | 1,024 elements | 1,331.5 | 267.0 | 4.99× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,180.0 | 2,040.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.0 | 440.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,780.0 | 5,950.0 | 5.01× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,730.0 | 6,130.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,785.0 | 5,935.0 | 5.02× faster |
| Arguments: std correction | 512 × 3, float64 | 30,710.0 | 6,090.0 | 5.04× faster |
| broadcast to | 3 elements | 2,278.0 | 451.5 | 5.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,300.0 | 5.05× faster |
| right shift | 1,024 elements | 1,870.8 | 370.7 | 5.05× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 535.0 | 5.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 835.2 | 165.4 | 5.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,700.0 | 1,920.0 | 5.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,750.0 | 4,300.0 | 5.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,570.0 | 310.0 | 5.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,350.0 | 660.0 | 5.08× faster |
| broadcast shapes | 3 elements | 1,357.0 | 267.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,900.0 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| full | 1,024 elements | 1,216.5 | 237.5 | 5.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,200.0 | 1,600.0 | 5.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,300.0 | 2,200.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,200.0 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,530.0 | 2,230.0 | 5.17× faster |
| operator.right shift | 1,024 elements | 1,932.4 | 373.6 | 5.17× faster |
| full like | 1,024 elements | 1,542.0 | 297.5 | 5.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,400.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.0 | 1,900.0 | 5.21× faster |
| broadcast to | 1,024 elements | 2,381.0 | 456.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 400.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,200.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 1,900.0 | 5.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.0 | 660.0 | 5.27× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,900.0 | 5.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 4,300.0 | 5.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.0 | 490.0 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,490.0 | 660.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 1,900.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 33,733.5 | 6,312.2 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 924.2 | 171.7 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,049.7 | 194.2 | 5.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| Arguments: unique equal nan | 512 elements | 14,715.0 | 2,720.0 | 5.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 350.0 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,885.0 | 530.0 | 5.44× faster |
| Output reuse: stack | 512 × 3, float64 | 7,910.0 | 1,450.0 | 5.46× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,300.0 | 5.48× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,350.0 | 2,800.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,545.0 | 1,190.0 | 5.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 200.0 | 5.50× faster |
| fabs | 1,024 elements | 2,387.0 | 433.5 | 5.51× faster |
| searchsorted | 3 elements | 1,069.0 | 193.5 | 5.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,365.0 | 790.0 | 5.53× faster |
| Arguments: take clip | 512 × 3, float64 | 6,445.0 | 1,165.0 | 5.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,550.0 | 1,000.0 | 5.55× faster |
| hstack | 1,024 elements | 2,395.4 | 429.3 | 5.58× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,900.0 | 3,920.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| repeat | 3 elements | 1,058.0 | 188.0 | 5.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,390.0 | 780.0 | 5.63× faster |
| argmax | 3 elements | 993.0 | 176.0 | 5.64× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,850.0 | 2,800.0 | 5.66× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,650.0 | 2,750.0 | 5.69× faster |
| Array method: mean | 1,024 elements | 2,801.0 | 492.0 | 5.69× faster |
| interp | 1,024 elements | 7,670.0 | 1,346.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| argsort | 3 elements, non-monotonic | 1,186.0 | 208.0 | 5.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,550.0 | 2,900.0 | 5.71× faster |
| 2D vector cross product | pre-existing rows | 461.9 | 80.8 | 5.72× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 215.0 | 5.72× faster |
| left shift | 1,024 elements | 1,632.2 | 285.0 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,355.0 | 750.0 | 5.81× faster |
| Output reuse: mean | 512 × 3, float64 | 10,680.0 | 1,835.0 | 5.82× faster |
| argmin | 3 elements | 1,052.5 | 179.5 | 5.86× faster |
| Output reuse: prod | 512 × 3, float64 | 6,570.0 | 1,120.0 | 5.87× faster |
| sum | 1,024 elements | 1,670.2 | 284.6 | 5.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,150.0 | 2,240.0 | 5.87× faster |
| random.randint | 1,024 elements | 12,055.5 | 2,049.0 | 5.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,579.0 | 4,129.0 | 5.95× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,700.0 | 5.96× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,985.0 | 12,380.0 | 5.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,315.0 | 720.0 | 5.99× faster |
| meshgrid | two 3-element vectors | 12,045.5 | 2,008.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Array method: sum | 3 elements | 723.7 | 119.2 | 6.07× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 220.0 | 6.09× faster |
| ravel multi index | 1,024 elements | 6,033.5 | 984.5 | 6.13× faster |
| around | 3 elements | 1,211.0 | 197.5 | 6.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,110.0 | 3,110.0 | 6.14× faster |
| repeat | 1,024 elements | 6,912.0 | 1,124.5 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| array split | 1,024 elements | 6,977.5 | 1,133.0 | 6.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,437.5 | 3,315.0 | 6.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,785.0 | 610.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| array | 1,024 elements | 35,577.0 | 5,705.5 | 6.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 2,800.0 | 6.25× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,190.0 | 510.0 | 6.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,715.0 | 11,920.0 | 6.27× faster |
| Output reuse: round | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,575.0 | 250.0 | 6.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,900.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 1,600.0 | 6.31× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,780.0 | 1,230.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,150.0 | 1,600.0 | 6.34× faster |
| split | 1,024 elements | 7,814.5 | 1,231.0 | 6.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 400.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 900.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,250.0 | 1,600.0 | 6.41× faster |
| array split | 3 elements | 6,176.5 | 958.5 | 6.44× faster |
| Output reuse: amax | 8 × 3, float64 | 2,260.0 | 350.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 1,500.0 | 6.47× faster |
| deg2rad | 1,024 elements | 2,044.8 | 314.6 | 6.50× faster |
| zeros like: dtype=int | 8 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| operator.left shift | 1,024 elements | 1,758.6 | 270.3 | 6.51× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,930.0 | 3,060.0 | 6.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,200.0 | 490.0 | 6.53× faster |
| zeros like: dtype=int | 512 elements | 1,470.0 | 225.0 | 6.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,225.0 | 340.0 | 6.54× faster |
| Array method: all | 3 elements | 1,395.6 | 212.9 | 6.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,890.0 | 3,025.0 | 6.58× faster |
| split | 3 elements | 6,979.0 | 1,058.5 | 6.59× faster |
| operator.matmul | 3 elements | 913.5 | 138.5 | 6.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,670.0 | 10,540.0 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,000.0 | 1,500.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,340.0 | 500.0 | 6.68× faster |
| radians | 1,024 elements | 2,077.5 | 309.2 | 6.72× faster |
| Array method: mean | 3 elements | 2,293.0 | 340.0 | 6.74× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,880.0 | 1,020.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,485.0 | 220.0 | 6.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,075.0 | 900.0 | 6.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,455.0 | 955.0 | 6.76× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,510.0 | 960.0 | 6.78× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,800.0 | 6.79× faster |
| argwhere | 1,024 elements | 7,333.1 | 1,078.0 | 6.80× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,100.0 | 2,800.0 | 6.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 3,000.0 | 6.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,970.0 | 580.0 | 6.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,600.0 | 6.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,090.0 | 740.0 | 6.88× faster |
| nansum | 1,024 elements, finite/NaN | 10,055.0 | 1,459.0 | 6.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,000.0 | 6.93× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,700.0 | 6.96× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,200.0 | 3,600.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,655.0 | 950.0 | 7.01× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,110.0 | 3,430.0 | 7.03× faster |
| ones | 1,024 elements | 1,257.2 | 177.9 | 7.07× faster |
| std | 1,024 elements | 12,269.0 | 1,722.0 | 7.12× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,380.0 | 890.0 | 7.17× faster |
| Output reuse: sum | 8 × 3, float64 | 2,010.0 | 280.0 | 7.18× faster |
| Array method: any | 1,024 elements | 2,442.5 | 339.5 | 7.19× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,585.0 | 4,790.0 | 7.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,430.0 | 880.0 | 7.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,920.0 | 260.0 | 7.38× faster |
| sin | 1,024 elements | 4,302.8 | 581.7 | 7.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,450.0 | 600.0 | 7.42× faster |
| Arguments: unique options | 512 elements | 34,970.0 | 4,700.0 | 7.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,610.0 | 350.0 | 7.46× faster |
| prod | 3 elements | 1,406.0 | 188.5 | 7.46× faster |
| round | 3 elements | 1,108.0 | 147.9 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,200.0 | 7.50× faster |
| cos | 1,024 elements | 4,354.4 | 579.2 | 7.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,300.0 | 42,575.0 | 7.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,000.0 | 3,700.0 | 7.57× faster |
| zeros like | 1,024 elements | 1,436.2 | 187.8 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,150.0 | 670.0 | 7.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 81,920.0 | 10,630.0 | 7.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,590.0 | 980.0 | 7.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,250.0 | 7.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 435.0 | 7.77× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,795.0 | 230.0 | 7.80× faster |
| ones like | 3 elements | 1,451.0 | 185.5 | 7.82× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,375.0 | 430.0 | 7.85× faster |
| inner | 3 elements | 959.5 | 121.5 | 7.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,090.0 | 640.0 | 7.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,910.0 | 240.0 | 7.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,390.0 | 425.0 | 7.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,600.0 | 3,200.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,160.0 | 270.0 | 8.00× faster |
| cumsum | 3 elements | 1,607.0 | 199.5 | 8.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,155.0 | 6,920.0 | 8.11× faster |
| ones like | 1,024 elements | 1,907.0 | 234.0 | 8.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,820.0 | 6,950.0 | 8.18× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,140.0 | 260.0 | 8.23× faster |
| isneginf | 3 elements | 1,535.5 | 186.5 | 8.23× faster |
| random.uniform | 3 elements | 2,020.5 | 244.0 | 8.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,000.0 | 3,250.0 | 8.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,655.0 | 7,160.0 | 8.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,395.0 | 7,360.0 | 8.34× faster |
| ones | 3 elements | 968.4 | 115.7 | 8.37× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,855.0 | 580.0 | 8.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,710.0 | 680.0 | 8.40× faster |
| clip | 3 elements | 2,078.1 | 245.2 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,155.0 | 7,070.0 | 8.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,455.0 | 7,100.0 | 8.51× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,710.0 | 200.0 | 8.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| outer | 3 elements | 2,142.5 | 249.0 | 8.60× faster |
| indices | 2 × 2 | 2,789.0 | 324.0 | 8.61× faster |
| Arguments: interp period | 8 elements | 11,630.0 | 1,350.0 | 8.61× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,455.0 | 630.0 | 8.66× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,125.0 | 590.0 | 8.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,000.0 | 230.0 | 8.70× faster |
| zeros like | 3 elements | 1,120.1 | 128.5 | 8.72× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,585.0 | 6,920.0 | 8.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,000.0 | 1,700.0 | 8.82× faster |
| Output reuse: all | 8 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| Output reuse: any | 8 × 3, float64 | 2,225.0 | 250.0 | 8.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,700.0 | 190.0 | 8.95× faster |
| amin | 3 elements | 1,261.8 | 140.4 | 8.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 400.0 | 9.00× faster |
| any | 3 elements | 2,192.5 | 242.0 | 9.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 160.0 | 9.06× faster |
| amax | 3 elements | 1,279.8 | 141.0 | 9.08× faster |
| hstack | 3 elements | 1,727.4 | 190.1 | 9.09× faster |
| Output reuse: take | 8 × 3, float64 | 1,915.0 | 210.0 | 9.12× faster |
| mean | 1,024 elements | 3,543.5 | 388.5 | 9.12× faster |
| unique: return index | 8 elements | 5,800.0 | 630.0 | 9.21× faster |
| dot | 3 elements | 742.2 | 80.3 | 9.24× faster |
| 3D vector dot product | pre-existing rows | 723.3 | 78.1 | 9.26× faster |
| ptp | 3 elements | 2,457.5 | 263.5 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,200.0 | 450.0 | 9.33× faster |
| 2D vector dot product | pre-existing rows | 727.3 | 77.6 | 9.37× faster |
| interp.periodic | 3 elements | 10,791.5 | 1,141.5 | 9.45× faster |
| diagflat | 32 elements | 4,923.0 | 519.5 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,600.0 | 9.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: take | 512 × 3, float64 | 6,245.0 | 640.0 | 9.76× faster |
| linspace: dtype=int64 | 8 samples | 7,195.0 | 730.0 | 9.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,655.0 | 470.0 | 9.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,600.0 | 10.00× faster |
| tile | 1,024 elements | 3,384.5 | 338.0 | 10.01× faster |
| sum | 3 elements | 1,314.5 | 130.5 | 10.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,725.0 | 560.0 | 10.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 2,600.0 | 10.23× faster |
| cumprod | 3 elements | 1,522.0 | 148.2 | 10.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,620.0 | 545.0 | 10.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,170.0 | 210.0 | 10.33× faster |
| tan | 1,024 elements | 6,445.9 | 622.9 | 10.35× faster |
| linspace: dtype=float64 | 8 samples | 6,245.0 | 600.0 | 10.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| linspace | 1,024 elements | 7,233.5 | 686.2 | 10.54× faster |
| diagflat | 3 elements | 4,427.5 | 419.5 | 10.55× faster |
| Output reuse: all | 512 × 3, float64 | 9,870.0 | 930.0 | 10.61× faster |
| arccos | 1,024 elements | 6,664.1 | 622.2 | 10.71× faster |
| isposinf | 3 elements | 1,996.0 | 186.0 | 10.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,380.0 | 2,070.0 | 10.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,330.0 | 215.0 | 10.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,600.0 | 10.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,555.0 | 1,970.0 | 10.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,350.0 | 2,300.0 | 11.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,685.0 | 600.0 | 11.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,850.0 | 1,960.0 | 11.15× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 4,700.0 | 11.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,300.0 | 2,400.0 | 11.38× faster |
| squared length | 3 elements | 814.4 | 69.9 | 11.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,670.0 | 400.0 | 11.68× faster |
| unique: axis=0, return counts | 512 × 2 | 232,140.0 | 19,870.0 | 11.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,870.0 | 160.0 | 11.69× faster |
| linspace: dtype=bool | 8 samples | 6,860.0 | 580.0 | 11.83× faster |
| 2D vector squared length | pre-existing rows | 791.8 | 66.9 | 11.84× faster |
| 3D vector squared length | pre-existing rows | 808.0 | 67.8 | 11.92× faster |
| nansum | 3 elements, finite/NaN | 4,303.5 | 360.5 | 11.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,685.0 | 390.0 | 12.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,515.0 | 290.0 | 12.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,540.0 | 290.0 | 12.21× faster |
| unique: axis=0, return index | 512 × 2 | 252,835.0 | 20,575.0 | 12.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,700.0 | 4,600.0 | 12.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,735.0 | 220.0 | 12.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,975.0 | 1,520.0 | 12.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.0 | 1,100.0 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,200.0 | 12.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 1,000.0 | 12.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| mean | 3 elements | 2,871.5 | 221.5 | 12.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,475.0 | 560.0 | 13.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,400.0 | 1,800.0 | 13.56× faster |
| linspace: retstep=True | 8 samples | 5,695.0 | 420.0 | 13.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,550.0 | 1,800.0 | 13.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,980.0 | 20,525.0 | 13.64× faster |
| linspace: endpoint=False | 8 samples | 5,320.0 | 390.0 | 13.64× faster |
| all | 3 elements | 1,964.6 | 143.3 | 13.71× faster |
| unravel index | 1,024 elements | 14,872.0 | 1,069.5 | 13.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,760.0 | 270.0 | 13.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 900.0 | 14.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,100.0 | 14.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,000.0 | 14.50× faster |
| any | 1,024 elements | 3,569.5 | 242.5 | 14.72× faster |
| random.seed | seed value | 1,370.0 | 92.0 | 14.89× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,815.0 | 4,010.0 | 14.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,210.0 | 4,000.0 | 15.05× faster |
| tile | 3 elements | 2,965.0 | 195.0 | 15.21× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,400.0 | 3,920.0 | 15.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,500.0 | 1,000.0 | 15.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 1,000.0 | 15.50× faster |
| distance | 3 elements | 2,107.1 | 135.1 | 15.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 3D vector distance | pre-existing rows | 2,079.8 | 132.3 | 15.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,365.0 | 3,810.0 | 15.84× faster |
| 3D vector length (norm) | pre-existing rows | 1,404.8 | 87.9 | 15.98× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| linalg.norm | 3 elements | 1,433.7 | 89.4 | 16.04× faster |
| 2D vector distance | pre-existing rows | 2,099.4 | 130.9 | 16.04× faster |
| 3D vector squared distance | pre-existing rows | 1,345.5 | 83.0 | 16.21× faster |
| 2D vector length (norm) | pre-existing rows | 1,416.6 | 86.0 | 16.47× faster |
| squared distance | 3 elements | 1,407.3 | 85.2 | 16.52× faster |
| argwhere | 3 elements | 2,489.3 | 149.7 | 16.63× faster |
| roll | 1,024 elements | 9,541.5 | 571.5 | 16.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,175.0 | 190.0 | 16.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,320.0 | 1,030.0 | 16.82× faster |
| 2D vector squared distance | pre-existing rows | 1,358.9 | 80.6 | 16.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,300.0 | 900.0 | 17.00× faster |
| random.randint | 3 elements | 4,878.5 | 284.5 | 17.15× faster |
| Output reuse: mean | 8 × 3, float64 | 4,865.0 | 280.0 | 17.38× faster |
| determinant | 3 × 3 | 3,369.1 | 193.1 | 17.45× faster |
| linalg.det | 3 × 3 | 3,369.6 | 192.8 | 17.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| in-place mod | 1,024 elements | 8,800.0 | 500.0 | 17.60× faster |
| nanmax | 3 elements, finite/NaN | 2,831.5 | 160.5 | 17.64× faster |
| unique | 1,024 elements | 14,195.0 | 804.6 | 17.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: var | 8 × 3, float64 | 11,225.0 | 615.0 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,450.0 | 900.0 | 18.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,865.0 | 210.0 | 18.40× faster |
| nanmin | 3 elements, finite/NaN | 2,788.5 | 151.5 | 18.41× faster |
| roll | 3 elements | 8,433.0 | 455.5 | 18.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 850.0 | 18.59× faster |
| Output reuse: any | 512 × 3, float64 | 9,370.0 | 500.0 | 18.74× faster |
| Output reuse: std | 8 × 3, float64 | 11,765.0 | 620.0 | 18.98× faster |
| normalize | 3 elements | 2,400.2 | 126.2 | 19.02× faster |
| unique: return counts | 8 elements | 10,910.0 | 560.0 | 19.48× faster |
| 3D vector normalization | pre-existing rows | 2,398.9 | 122.8 | 19.54× faster |
| 2D vector normalization | pre-existing rows | 2,392.4 | 120.0 | 19.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,610.0 | 230.0 | 20.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,370.0 | 2,840.0 | 20.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,350.0 | 800.0 | 20.44× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,390.0 | 3,630.0 | 20.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,550.0 | 600.0 | 20.92× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,000.0 | 280.0 | 21.43× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,925.0 | 2,515.0 | 22.24× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,040.0 | 3,400.0 | 22.36× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,275.0 | 900.0 | 22.53× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,810.0 | 3,630.0 | 22.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,200.0 | 2,400.0 | 22.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,600.0 | 600.0 | 22.67× faster |
| linspace | 3 elements | 5,766.9 | 249.0 | 23.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,575.0 | 3,565.0 | 23.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,250.0 | 700.0 | 23.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,385.0 | 490.0 | 23.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,045.0 | 2,440.0 | 23.79× faster |
| Arguments: unique equal nan | 8 elements | 10,650.0 | 440.0 | 24.20× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,650.0 | 600.0 | 24.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,005.0 | 490.0 | 24.50× faster |
| Arguments: var correction | 8 × 3, float64 | 11,305.0 | 455.0 | 24.85× faster |
| Array protocol: contains | 3 int64 elements | 1,823.7 | 72.0 | 25.33× faster |
| Arguments: unique options | 8 elements | 19,910.0 | 780.0 | 25.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,365.0 | 430.0 | 26.43× faster |
| Arguments: std correction | 8 × 3, float64 | 11,725.0 | 430.0 | 27.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,960.0 | 430.0 | 27.81× faster |
| unique | 3 elements | 7,800.0 | 276.2 | 28.24× faster |
| std | 3 elements | 10,196.0 | 288.5 | 35.34× faster |
| isclose | 3 elements | 14,928.5 | 407.5 | 36.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,720.0 | 1,095.0 | 41.75× faster |
| unique: axis=0, return index | 8 × 2 | 35,700.0 | 655.0 | 54.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,235.0 | 940.0 | 56.63× faster |
| unique: axis=0, return counts | 8 × 2 | 42,345.0 | 670.0 | 63.20× faster |
| allclose | 3 elements | 16,835.0 | 250.0 | 67.34× faster |
| cross | 3 elements | 17,041.0 | 134.0 | 127.17× faster |
| 3D vector cross product | pre-existing rows | 17,166.5 | 130.3 | 131.75× faster |
| Array protocol: repr | 3 int64 elements | 22,694.0 | 106.9 | 212.29× faster |
| coplanar | 4 points | 23,177.0 | 67.5 | 343.36× faster |
| coplanar | 1,024 points | 1,554,189.0 | 2,107.0 | 737.63× faster |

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
