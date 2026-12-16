# nvarray full benchmark (amd64, windows)

**2026-12-16 06:27 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.41× faster** · Average nvarray vs NumPy: **5.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 234.9 | 248.4 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 95.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 95.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 94.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.7 | 53.8 | 1.00× slower |
| Output reuse: log10 | 512 × 3, float64 | 8,280.0 | 8,040.0 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 55.5 | 53.5 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,540.0 | 19,635.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,780.0 | 7,420.0 | 1.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 11,810.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,360.0 | 8,750.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 105.4 | 98.2 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 7,880.0 | 7,335.0 | 1.07× faster |
| log2 | 1,024 elements | 9,174.5 | 8,488.5 | 1.08× faster |
| expm1 | 1,024 elements | 6,319.0 | 5,823.5 | 1.09× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,545.0 | 26,290.0 | 1.09× faster |
| Output reuse: power | 512 × 3, float64 | 28,245.0 | 25,935.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,990.0 | 12,725.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,922.5 | 17,143.5 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 6,340.0 | 5,730.0 | 1.11× faster |
| log10 | 1,024 elements | 6,093.0 | 5,505.0 | 1.11× faster |
| sinh | 1,024 elements | 8,821.0 | 7,942.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,805.5 | 6,105.5 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 8,440.0 | 1.12× faster |
| Array method: tolist | 3 elements | 135.3 | 120.6 | 1.12× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,810.0 | 9,630.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 346.5 | 306.7 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,932.0 | 81,191.0 | 1.13× faster |
| exp | 1,024 elements | 5,551.0 | 4,867.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| log | 1,024 elements | 5,910.0 | 5,148.5 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,195.0 | 7,115.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 16,743.0 | 14,532.0 | 1.15× faster |
| log1p | 1,024 elements | 8,311.0 | 7,203.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,727.2 | 2,346.0 | 1.16× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,460.0 | 8,960.0 | 1.17× faster |
| sin out | 512 elements | 3,090.0 | 2,640.0 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,515.5 | 67,898.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,066.0 | 59,050.5 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,292.0 | 46,690.5 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.0 | 188.0 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| arctan | 1,024 elements | 6,153.0 | 4,921.5 | 1.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,750.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 216.1 | 171.9 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,700.0 | 1,330.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 282.0 | 218.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 5,055.0 | 3,810.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,630.0 | 10,940.0 | 1.34× faster |
| isnan | 1,024 elements | 658.0 | 489.5 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.0 | 130.0 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,540.0 | 10,750.0 | 1.35× faster |
| Array method: transpose | 3 elements | 286.0 | 211.0 | 1.36× faster |
| Output reuse: cos | 512 × 3, float64 | 5,670.0 | 4,060.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 880.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Array method: reshape | 3 elements | 215.9 | 154.2 | 1.40× faster |
| maximum | 1,024 elements | 840.1 | 595.4 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 910.0 | 640.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,600.0 | 1.42× faster |
| float64 | scalar 1,024 | 131.5 | 92.0 | 1.43× faster |
| divide | 1,024 elements | 1,057.1 | 735.7 | 1.44× faster |
| float64 | scalar 3 | 134.5 | 93.5 | 1.44× faster |
| logical not | 1,024 elements | 1,242.8 | 854.6 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,715.4 | 2,551.4 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,600.0 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 865.0 | 590.0 | 1.47× faster |
| minimum | 1,024 elements | 857.4 | 584.3 | 1.47× faster |
| true divide | 1,024 elements | 1,051.3 | 712.4 | 1.48× faster |
| pow | 3 elements | 486.8 | 329.0 | 1.48× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 580.0 | 1.50× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 590.0 | 1.51× faster |
| iterable | 1,024 elements | 136.0 | 90.0 | 1.51× faster |
| iterable | 3 elements | 136.5 | 90.0 | 1.52× faster |
| power | 3 elements | 488.4 | 322.0 | 1.52× faster |
| sqrt | 1,024 elements | 1,183.4 | 772.8 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| add | 3 elements | 439.6 | 286.5 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 445.0 | 1.55× faster |
| trunc | 1,024 elements | 779.5 | 497.0 | 1.57× faster |
| Array method: ravel | 1,024 elements | 150.2 | 95.4 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 845.4 | 536.5 | 1.58× faster |
| multiply | 3 elements | 428.9 | 269.2 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 873.5 | 547.4 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Array method: ravel | 3 elements | 149.9 | 93.4 | 1.60× faster |
| fmax | 1,024 elements | 888.0 | 553.0 | 1.61× faster |
| sqrt out | 512 elements | 820.0 | 510.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,480.0 | 920.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 9,550.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| fmin | 1,024 elements | 913.5 | 558.5 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| remainder | 3 elements | 467.4 | 284.7 | 1.64× faster |
| mod | 3 elements | 470.3 | 286.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 370.0 | 1.65× faster |
| subtract | 3 elements | 431.1 | 261.1 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| hypot | 3 elements | 433.5 | 261.8 | 1.66× faster |
| ceil | 1,024 elements | 757.3 | 455.6 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| isfinite | 1,024 elements | 733.5 | 440.0 | 1.67× faster |
| fmin.different | 1,024 elements | 853.0 | 510.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 910.0 | 1.68× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 380.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,900.0 | 1.69× faster |
| fabs | 3 elements | 402.0 | 237.5 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,290.0 | 760.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 3,200.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 410.0 | 240.0 | 1.71× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,640.0 | 3,880.0 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,100.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| floor | 1,024 elements | 773.5 | 448.8 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| trunc | 3 elements | 416.0 | 239.5 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 1,096.5 | 628.2 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,098.3 | 626.1 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,075.0 | 7,420.0 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 2,965.0 | 1,680.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,449.4 | 2,519.9 | 1.77× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| Output reuse: arcsin | 8 × 3, float64 | 605.0 | 340.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,300.0 | 1.78× faster |
| empty | 3 elements | 193.8 | 108.6 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,638.1 | 1,472.7 | 1.79× faster |
| negative | 1,024 elements | 721.7 | 402.7 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,195.0 | 15,710.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,700.0 | 13,200.0 | 1.80× faster |
| zeros | 1,024 elements | 321.4 | 178.9 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| rint | 3 elements | 411.0 | 227.5 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,250.0 | 15,615.0 | 1.81× faster |
| floor divide | 3 elements | 472.1 | 260.9 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 3,200.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,679.5 | 1,474.7 | 1.82× faster |
| signbit | 1,024 elements | 700.5 | 385.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 5,600.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,700.0 | 12,400.0 | 1.83× faster |
| var | 1,024 elements | 12,227.5 | 6,671.5 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 460.0 | 250.0 | 1.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,085.0 | 15,790.0 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| true divide | 3 elements | 424.6 | 228.7 | 1.86× faster |
| 3D vector addition | pre-existing rows | 462.6 | 249.1 | 1.86× faster |
| in-place power | 1,024 elements | 1,300.0 | 700.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,134.1 | 610.4 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,553.6 | 4,064.7 | 1.86× faster |
| 2D vector addition | pre-existing rows | 465.3 | 249.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 3,000.0 | 1.87× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,550.0 | 3,500.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| logical and | 1,024 elements | 1,615.0 | 858.5 | 1.88× faster |
| size | 3 elements | 254.0 | 135.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,400.0 | 3,400.0 | 1.88× faster |
| ndim | 3 elements | 219.5 | 116.5 | 1.88× faster |
| size | 1,024 elements | 253.5 | 134.5 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,755.9 | 1,462.2 | 1.88× faster |
| square | 3 elements | 432.0 | 229.0 | 1.89× faster |
| nvarray | 3 elements | 204.7 | 108.5 | 1.89× faster |
| divide | 3 elements | 429.3 | 227.5 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 445.0 | 1.89× faster |
| ndim | 1,024 elements | 220.0 | 116.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,250.0 | 12,300.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,500.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| zeros | 3 elements | 193.4 | 102.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 52,155.0 | 27,495.0 | 1.90× faster |
| log1p | 3 elements | 416.0 | 219.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,450.0 | 5,500.0 | 1.90× faster |
| integer mod | 1,024 elements, int64 | 8,196.3 | 4,309.1 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,671.4 | 878.4 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 8,138.9 | 4,274.4 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 3,636.5 | 1,907.5 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 465.0 | 243.9 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| abs | 1,024 elements | 763.7 | 399.8 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.0 | 12,400.0 | 1.91× faster |
| absolute | 1,024 elements | 765.6 | 400.0 | 1.91× faster |
| remainder | 1,024 elements | 14,996.5 | 7,813.1 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 380.0 | 1.92× faster |
| Output reuse: isinf | 512 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,600.0 | 1.92× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,695.0 | 880.0 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,262.5 | 4,288.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,900.0 | 12,400.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,750.0 | 11,800.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 471.6 | 244.3 | 1.93× faster |
| empty like | 3 elements | 337.0 | 174.5 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 467.2 | 241.4 | 1.94× faster |
| Output reuse: arctan | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,155.0 | 7,300.0 | 1.94× faster |
| isscalar | 1,024 elements | 644.5 | 332.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,500.0 | 12,100.0 | 1.94× faster |
| arcsinh | 3 elements | 489.0 | 251.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| arcsin | 3 elements | 433.5 | 222.5 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 390.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| expm1 | 3 elements | 429.5 | 219.5 | 1.96× faster |
| exp | 3 elements | 431.5 | 220.5 | 1.96× faster |
| mod | 1,024 elements | 15,072.5 | 7,698.9 | 1.96× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,295.0 | 660.0 | 1.96× faster |
| Array protocol: unpickle | 3 int64 elements | 3,989.7 | 2,031.1 | 1.96× faster |
| var | 3 elements | 10,003.5 | 5,085.5 | 1.97× faster |
| Output reuse: power | 8 × 3, float64 | 1,200.0 | 610.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,650.0 | 11,500.0 | 1.97× faster |
| sinh | 3 elements | 450.5 | 228.5 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| rint | 1,024 elements | 812.5 | 411.0 | 1.98× faster |
| right shift | 3 elements | 429.3 | 216.5 | 1.98× faster |
| Output reuse: arccos | 8 × 3, float64 | 595.0 | 300.0 | 1.98× faster |
| arctan | 3 elements | 409.5 | 206.0 | 1.99× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,740.0 | 11,930.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 470.3 | 236.3 | 1.99× faster |
| left shift | 3 elements | 428.5 | 215.0 | 1.99× faster |
| fromiter | 3 elements | 586.0 | 294.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 650.0 | 2.00× faster |
| logical xor | 3 elements | 433.1 | 216.5 | 2.00× faster |
| integer add | 3 elements, int64 | 416.4 | 207.9 | 2.00× faster |
| empty | 1,024 elements | 240.5 | 119.8 | 2.01× faster |
| Array method: max | 1,024 elements | 947.1 | 470.8 | 2.01× faster |
| multiply | 1,024 elements | 824.4 | 409.7 | 2.01× faster |
| less equal | 1,024 elements | 752.2 | 373.4 | 2.01× faster |
| not equal | 1,024 elements | 751.1 | 371.8 | 2.02× faster |
| Array method: min | 1,024 elements | 927.1 | 458.1 | 2.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,920.0 | 1,440.0 | 2.03× faster |
| nvarray | 1,024 elements | 326.4 | 160.6 | 2.03× faster |
| frombuffer.writable | 3 elements | 269.5 | 132.5 | 2.03× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 278.5 | 136.0 | 2.05× faster |
| log10 | 3 elements | 439.0 | 214.0 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,150.0 | 560.0 | 2.05× faster |
| normalize | 1,024 elements | 3,403.3 | 1,656.5 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Array method: flatten | 3 elements | 280.6 | 135.9 | 2.06× faster |
| log2 | 3 elements | 459.5 | 222.5 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,900.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,800.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 415.4 | 199.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 3,600.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,800.0 | 2.08× faster |
| power | 1,024 elements | 18,220.5 | 8,732.2 | 2.09× faster |
| log | 3 elements | 430.0 | 206.0 | 2.09× faster |
| logical or | 3 elements | 438.0 | 209.6 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,550.0 | 1,220.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,540.0 | 2,650.0 | 2.09× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 3,400.0 | 2.10× faster |
| radians | 3 elements | 390.9 | 185.6 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 9,100.0 | 2.11× faster |
| isinf | 1,024 elements | 755.0 | 357.0 | 2.11× faster |
| deg2rad | 3 elements | 391.5 | 185.1 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,750.0 | 1,300.0 | 2.12× faster |
| Output reuse: tan | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,270.0 | 2,490.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,350.0 | 3,000.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 250.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 27,450.0 | 12,900.0 | 2.13× faster |
| arctan2 | 1,024 elements | 13,944.0 | 6,548.7 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,050.0 | 1,900.0 | 2.13× faster |
| equal | 1,024 elements | 743.7 | 348.4 | 2.13× faster |
| less | 1,024 elements | 741.7 | 347.2 | 2.14× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| isfinite | 3 elements | 427.5 | 200.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,750.0 | 3,600.0 | 2.15× faster |
| subtract | 1,024 elements | 837.1 | 388.3 | 2.16× faster |
| array | 3 elements | 413.4 | 191.7 | 2.16× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,085.0 | 14,855.0 | 2.16× faster |
| argmax | 1,024 elements | 1,346.0 | 623.0 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,590.0 | 735.0 | 2.16× faster |
| greater equal | 1,024 elements | 753.8 | 348.1 | 2.17× faster |
| signbit | 3 elements | 424.5 | 196.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 447.0 | 206.3 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 448.6 | 207.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| bitwise xor | 3 elements | 430.0 | 197.8 | 2.17× faster |
| bitwise and | 3 elements | 431.9 | 198.5 | 2.18× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 810.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| pow | 1,024 elements | 18,894.0 | 8,635.4 | 2.19× faster |
| Array method: copy | 3 elements | 280.4 | 128.0 | 2.19× faster |
| rad2deg | 3 elements | 392.1 | 178.9 | 2.19× faster |
| greater | 1,024 elements | 763.7 | 348.1 | 2.19× faster |
| degrees | 3 elements | 393.7 | 179.3 | 2.20× faster |
| isnan | 3 elements | 393.5 | 179.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 9,200.0 | 2.21× faster |
| isinf | 3 elements | 427.5 | 193.5 | 2.21× faster |
| bitwise or | 3 elements | 442.6 | 200.2 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,800.0 | 8,500.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 3,000.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 4,600.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,600.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 415.9 | 186.8 | 2.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,450.0 | 1,100.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 4,600.0 | 2.23× faster |
| square | 1,024 elements | 780.0 | 350.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,900.0 | 12,500.0 | 2.23× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,050.0 | 470.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,550.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,500.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| matmul | 1,024 elements | 1,095.1 | 489.7 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,970.0 | 880.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 447.9 | 199.7 | 2.24× faster |
| arctan2 | 3 elements | 470.8 | 209.6 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 3,000.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,710.0 | 760.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,150.0 | 12,500.0 | 2.25× faster |
| frombuffer | 3 elements | 280.5 | 124.5 | 2.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,005.0 | 1,330.0 | 2.26× faster |
| Output reuse: sin | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| isscalar | 3 elements | 753.5 | 333.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 999.1 | 440.8 | 2.27× faster |
| integer power | 3 elements, int64 | 426.3 | 187.8 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 8,500.0 | 2.27× faster |
| integer pow | 3 elements, int64 | 426.2 | 187.7 | 2.27× faster |
| integer remainder | 3 elements, int64 | 448.5 | 197.5 | 2.27× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,595.0 | 700.0 | 2.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 8,600.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,400.0 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 16,185.0 | 7,060.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,100.0 | 11,800.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 8,700.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 11,900.0 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| integer less equal | 1,024 elements, int64 | 848.0 | 367.4 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,600.0 | 2.31× faster |
| floor divide | 1,024 elements | 15,247.5 | 6,596.5 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| copysign | 3 elements | 451.0 | 195.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 950.0 | 2.32× faster |
| integer pow | 1,024 elements, int64 | 2,206.4 | 952.4 | 2.32× faster |
| integer power | 1,024 elements, int64 | 2,212.8 | 955.1 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,960.0 | 1,275.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,400.0 | 11,800.0 | 2.32× faster |
| frombuffer | 1,024 elements | 281.0 | 121.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| greater | 3 elements | 445.7 | 191.8 | 2.32× faster |
| not equal | 3 elements | 445.7 | 191.5 | 2.33× faster |
| integer equal | 3 elements, int64 | 438.2 | 188.2 | 2.33× faster |
| cumprod | 1,024 elements | 5,069.4 | 2,173.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| integer greater | 1,024 elements, int64 | 846.4 | 362.2 | 2.34× faster |
| Output reuse: amin | 512 × 3, float64 | 16,085.0 | 6,880.0 | 2.34× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| reshape | 1,024 elements | 720.5 | 307.5 | 2.34× faster |
| integer less | 1,024 elements, int64 | 845.4 | 360.8 | 2.34× faster |
| integer greater | 3 elements, int64 | 436.5 | 186.1 | 2.35× faster |
| logical or | 1,024 elements | 1,596.4 | 679.7 | 2.35× faster |
| integer less | 3 elements, int64 | 436.5 | 185.5 | 2.35× faster |
| integer less equal | 3 elements, int64 | 438.2 | 186.2 | 2.35× faster |
| Output reuse: greater equal | 512 × 3, float64 | 965.0 | 410.0 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| integer not equal | 3 elements, int64 | 439.2 | 185.9 | 2.36× faster |
| greater equal | 3 elements | 446.4 | 188.8 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 465.2 | 196.7 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| Array protocol: pickle | 3 int64 elements | 6,768.1 | 2,841.1 | 2.38× faster |
| less equal | 3 elements | 449.9 | 188.7 | 2.38× faster |
| where(condition): 2d | 512 × 2 | 6,700.0 | 2,810.0 | 2.38× faster |
| operator.right shift | 3 elements | 462.1 | 193.8 | 2.38× faster |
| Array method: astype | 3 elements | 370.5 | 155.3 | 2.39× faster |
| equal | 3 elements | 448.1 | 187.8 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,550.0 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 464.8 | 194.0 | 2.40× faster |
| operator.left shift | 3 elements | 460.9 | 192.3 | 2.40× faster |
| dot | 1,024 elements | 893.9 | 372.8 | 2.40× faster |
| integer greater equal | 1,024 elements, int64 | 870.0 | 362.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| logical and | 3 elements | 436.4 | 181.4 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| concatenate | 3 elements | 767.5 | 318.0 | 2.41× faster |
| ceil | 3 elements | 403.5 | 167.1 | 2.41× faster |
| bincount | 3 elements | 512.0 | 212.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| Output reuse: add | 512 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 471.8 | 195.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| floor | 3 elements | 406.1 | 167.7 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,850.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,700.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,850.0 | 11,400.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| column stack | 1,024 elements | 3,575.0 | 1,461.5 | 2.45× faster |
| integer greater equal | 3 elements, int64 | 439.6 | 179.6 | 2.45× faster |
| Output reuse: greater | 512 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,825.0 | 740.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,600.0 | 2.47× faster |
| integer negative | 1,024 elements, int64 | 720.0 | 291.5 | 2.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,780.0 | 720.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 1,037.5 | 419.0 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 379.0 | 153.0 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,650.0 | 2.48× faster |
| integer divmod | 3 elements, int64 | 1,114.7 | 446.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: rint | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,344.6 | 937.7 | 2.50× faster |
| fmin | 3 elements | 487.0 | 194.0 | 2.51× faster |
| integer equal | 1,024 elements, int64 | 792.6 | 315.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 5,200.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 481.0 | 190.5 | 2.52× faster |
| fmax | 3 elements | 478.0 | 189.0 | 2.53× faster |
| operator.divmod | 3 elements | 1,151.6 | 454.7 | 2.53× faster |
| Arguments: bincount weights | 8 elements | 710.0 | 280.0 | 2.54× faster |
| copy | 3 elements | 541.5 | 213.5 | 2.54× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,930.0 | 1,540.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,650.0 | 10,800.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 52,150.0 | 20,300.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.0 | 10,600.0 | 2.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,520.0 | 590.0 | 2.58× faster |
| less | 3 elements | 481.1 | 186.6 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 8,200.0 | 2.59× faster |
| nonzero | 3 elements | 595.0 | 230.0 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,250.0 | 2,800.0 | 2.59× faster |
| operator.xor | 3 elements | 466.1 | 179.5 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 7,350.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 480.8 | 184.6 | 2.60× faster |
| integer not equal | 1,024 elements, int64 | 820.4 | 314.6 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 8,200.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,350.0 | 900.0 | 2.61× faster |
| integer operator.less | 1,024 elements, int64 | 884.0 | 338.4 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 430.0 | 164.5 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 7,300.0 | 2.62× faster |
| integer operator.bitwise or | 3 elements, int64 | 480.4 | 183.4 | 2.62× faster |
| arccos | 3 elements | 411.4 | 157.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,075.0 | 410.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,050.0 | 10,300.0 | 2.63× faster |
| logical not | 3 elements | 399.3 | 152.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,850.0 | 10,600.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,050.0 | 8,000.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: copy | 1,024 elements | 535.0 | 203.3 | 2.63× faster |
| Output reuse: equal | 512 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| around.decimals | 3 elements | 2,862.0 | 1,087.5 | 2.63× faster |
| minimum | 3 elements | 446.3 | 169.4 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,150.0 | 10,300.0 | 2.64× faster |
| maximum | 3 elements | 446.7 | 169.3 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| cos | 3 elements | 396.5 | 150.0 | 2.64× faster |
| operator.floordiv | 3 elements | 486.9 | 184.0 | 2.65× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| concatenate | 1,024 elements | 1,335.0 | 504.0 | 2.65× faster |
| round.decimals | 3 elements | 2,920.5 | 1,100.5 | 2.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 488.5 | 184.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 10,200.0 | 2.66× faster |
| squared length | 1,024 elements | 920.5 | 346.3 | 2.66× faster |
| result type | 3 elements | 212.0 | 79.7 | 2.66× faster |
| interp.unordered | 1,024 elements | 38,098.0 | 14,318.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,400.0 | 9,900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,650.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| atleast 1d | 3 elements | 301.5 | 113.0 | 2.67× faster |
| atleast 1d | 1,024 elements | 301.5 | 113.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 2,600.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 8,000.0 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 918.4 | 343.3 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,250.0 | 4,950.0 | 2.68× faster |
| logical xor | 1,024 elements | 2,169.1 | 810.1 | 2.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,410.0 | 900.0 | 2.68× faster |
| integer positive | 3 elements, int64 | 392.6 | 146.6 | 2.68× faster |
| bitwise invert | 3 elements | 395.1 | 147.2 | 2.68× faster |
| Output reuse: less | 512 × 3, float64 | 1,020.0 | 380.0 | 2.68× faster |
| inner | 1,024 elements | 1,122.5 | 418.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| shape | 1,024 elements | 243.5 | 90.5 | 2.69× faster |
| tan | 3 elements | 406.4 | 151.0 | 2.69× faster |
| invert | 3 elements | 397.2 | 147.5 | 2.69× faster |
| bitwise not | 3 elements | 397.0 | 147.4 | 2.69× faster |
| integer negative | 3 elements, int64 | 398.0 | 147.7 | 2.69× faster |
| positive | 3 elements | 395.1 | 146.4 | 2.70× faster |
| result type | 1,024 elements | 215.7 | 79.8 | 2.70× faster |
| integer operator.negative | 1,024 elements, int64 | 744.4 | 275.3 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| transpose | 1 × 3 | 423.5 | 156.5 | 2.71× faster |
| sign | 3 elements | 402.8 | 148.7 | 2.71× faster |
| integer maximum | 3 elements, int64 | 434.5 | 160.1 | 2.71× faster |
| shape | 3 elements | 243.0 | 89.5 | 2.72× faster |
| add | 1,024 elements | 829.8 | 305.5 | 2.72× faster |
| indices | 32 × 32 | 4,263.0 | 1,569.0 | 2.72× faster |
| transpose | 16 × 64 | 427.0 | 157.0 | 2.72× faster |
| sin | 3 elements | 402.1 | 147.7 | 2.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 962.1 | 353.2 | 2.72× faster |
| Output reuse: sign | 512 × 3, float64 | 1,580.0 | 580.0 | 2.72× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| count nonzero | 3 elements | 312.5 | 114.5 | 2.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 940.9 | 344.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 437.4 | 159.9 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,150.0 | 7,000.0 | 2.74× faster |
| nanmin | 1,024 elements, finite/NaN | 3,503.0 | 1,280.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| Array method: flatten | 1,024 elements | 575.3 | 210.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,750.0 | 2.74× faster |
| unravel index | 3 elements | 939.0 | 342.0 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 491.8 | 179.1 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,200.0 | 4,800.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 21,830.0 | 7,930.0 | 2.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 6,900.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| integer absolute | 3 elements, int64 | 392.9 | 141.4 | 2.78× faster |
| reshape | 3 elements | 742.5 | 267.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,950.0 | 700.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,650.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,900.0 | 2.79× faster |
| integer abs | 3 elements, int64 | 393.8 | 141.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.power | 3 elements, int64 | 483.1 | 172.4 | 2.80× faster |
| diagonal | 1 × 3 | 719.0 | 256.0 | 2.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Arguments: searchsorted right | 512 elements | 1,210.0 | 430.0 | 2.81× faster |
| diagonal | 32 × 32 | 735.0 | 260.5 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,130.0 | 400.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,950.0 | 2.87× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,730.0 | 950.0 | 2.87× faster |
| integer subtract | 1,024 elements, int64 | 1,060.4 | 369.0 | 2.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 480.7 | 166.2 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 483.6 | 167.1 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,950.0 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.greater | 3 elements, int64 | 485.3 | 167.1 | 2.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,565.0 | 880.0 | 2.91× faster |
| bitwise not | 1,024 elements | 1,080.9 | 370.7 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 1,900.0 | 2.92× faster |
| bitwise invert | 1,024 elements | 1,080.3 | 369.8 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 487.6 | 166.7 | 2.93× faster |
| invert | 1,024 elements | 1,085.5 | 370.8 | 2.93× faster |
| linspace: dtype=float64 | 512 samples | 7,005.0 | 2,390.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| empty like | 1,024 elements | 501.0 | 170.5 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| squared distance | 1,024 elements | 2,042.1 | 692.3 | 2.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,005.0 | 340.0 | 2.96× faster |
| Array method: prod | 3 elements | 743.5 | 251.5 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 495.3 | 166.6 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 496.3 | 166.7 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| random.rand | 1,024 elements | 6,958.0 | 2,313.5 | 3.01× faster |
| atleast 2d | 1,024 elements | 610.0 | 201.5 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 1,800.0 | 3.03× faster |
| abs | 3 elements | 411.9 | 136.0 | 3.03× faster |
| sort | 3 elements, non-monotonic | 989.0 | 326.5 | 3.03× faster |
| 3D vector absolute value | pre-existing rows | 402.3 | 132.8 | 3.03× faster |
| absolute | 3 elements | 413.0 | 136.1 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,700.0 | 5,500.0 | 3.04× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,453.8 | 478.3 | 3.04× faster |
| Output reuse: sum | 512 × 3, float64 | 7,420.0 | 2,440.0 | 3.04× faster |
| fmin.different | 3 elements | 435.5 | 143.0 | 3.05× faster |
| Output reuse: invert | 512 × 3, int64 | 1,280.0 | 420.0 | 3.05× faster |
| 2D vector absolute value | pre-existing rows | 401.3 | 131.6 | 3.05× faster |
| integer operator.equal | 1,024 elements, int64 | 890.9 | 292.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| atleast 2d | 3 elements | 615.0 | 201.0 | 3.06× faster |
| negative | 3 elements | 409.5 | 133.8 | 3.06× faster |
| integer operator.not equal | 1,024 elements, int64 | 904.4 | 294.9 | 3.07× faster |
| array equal | 3 elements | 1,511.5 | 492.5 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,600.0 | 5,400.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| argmin | 1,024 elements | 1,315.5 | 426.5 | 3.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,970.0 | 1,610.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| Array method: prod | 1,024 elements | 1,935.5 | 625.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,490.0 | 480.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| flip | 3 elements | 497.5 | 159.5 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,400.0 | 3.12× faster |
| flip | 1,024 elements | 497.0 | 159.0 | 3.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,160.0 | 370.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| bool | scalar 3 | 285.0 | 90.5 | 3.15× faster |
| array equiv | 3 elements | 1,965.0 | 623.5 | 3.15× faster |
| copy | 1,024 elements | 867.0 | 275.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| where | 1,024 elements | 2,245.5 | 708.8 | 3.17× faster |
| bitwise or | 1,024 elements | 1,150.9 | 363.2 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,450.0 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,270.0 | 1,030.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 420.3 | 132.3 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 425.1 | 133.7 | 3.18× faster |
| Arguments: index range | 512 × 3, float64 | 30,505.0 | 9,570.0 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 685.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 423.3 | 132.2 | 3.20× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,140.0 | 980.0 | 3.20× faster |
| integer operator.invert | 1,024 elements, int64 | 1,121.7 | 349.7 | 3.21× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,400.0 | 4,800.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 600.0 | 187.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 3D vector unary plus | pre-existing rows | 421.0 | 131.0 | 3.21× faster |
| sqrt | 3 elements | 409.2 | 127.2 | 3.22× faster |
| linspace: retstep=True | 512 samples | 6,570.0 | 2,040.0 | 3.22× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,050.0 | 3,120.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| linspace: dtype=bool | 512 samples | 8,305.0 | 2,575.0 | 3.23× faster |
| squeeze | 1 × 3 | 378.0 | 117.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 605.0 | 187.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,183.6 | 2,836.8 | 3.24× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,935.0 | 1,215.0 | 3.24× faster |
| bool | scalar 1,024 | 287.5 | 88.5 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,301.4 | 2,862.8 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| bincount | 1,024 elements | 1,566.0 | 481.5 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,750.0 | 3.26× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,210.0 | 2,210.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,675.0 | 1,430.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,335.0 | 2,240.0 | 3.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| bitwise xor | 1,024 elements | 1,192.9 | 363.9 | 3.28× faster |
| around.decimals | 1,024 elements | 4,380.5 | 1,335.5 | 3.28× faster |
| round.decimals | 1,024 elements | 4,420.5 | 1,346.5 | 3.28× faster |
| bitwise and | 1,024 elements | 1,183.6 | 360.5 | 3.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,750.0 | 3.29× faster |
| take | 1,024 elements | 4,564.0 | 1,389.0 | 3.29× faster |
| Output reuse: fmin | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| isclose | 1,024 elements | 20,460.5 | 6,193.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,300.0 | 3.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,910.0 | 880.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D vector unary plus | pre-existing rows | 429.7 | 129.7 | 3.31× faster |
| Arguments: unique equal nan | 512 elements | 14,900.0 | 4,495.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,260.0 | 380.0 | 3.32× faster |
| divmod | 1,024 elements | 14,576.0 | 4,389.2 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.0 | 1,700.0 | 3.32× faster |
| linspace: dtype=int64 | 512 samples | 8,875.0 | 2,670.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,650.0 | 4,400.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Array method: all | 1,024 elements | 2,497.0 | 749.0 | 3.33× faster |
| array equiv | 1,024 elements | 2,590.5 | 777.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,700.0 | 4,400.0 | 3.34× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,605.0 | 480.0 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,581.0 | 10,040.5 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,110.0 | 330.0 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,110.0 | 330.0 | 3.36× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.0 | 108.5 | 3.36× faster |
| eye | 32 × 32 | 1,627.0 | 483.0 | 3.37× faster |
| vecdot | 1,024 elements | 984.5 | 292.0 | 3.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,965.0 | 1,175.0 | 3.37× faster |
| integer operator.absolute | 3 elements, int64 | 422.8 | 125.2 | 3.38× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,175.7 | 347.7 | 3.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,950.0 | 3.38× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,560.0 | 460.0 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,580.0 | 760.0 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 4,200.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 1,600.0 | 3.41× faster |
| Output reuse: add | 8 × 3, float64 | 750.0 | 220.0 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| linspace: endpoint=False | 512 samples | 5,550.0 | 1,625.0 | 3.42× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,240.7 | 362.9 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,430.0 | 710.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| vstack | 1,024 elements | 3,189.0 | 929.5 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,600.0 | 3.44× faster |
| random.rand | 3 elements | 628.0 | 182.5 | 3.44× faster |
| Output reuse: clip | 8 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| fromiter | 1,024 elements | 16,847.5 | 4,888.5 | 3.45× faster |
| Output reuse: divide | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,630.0 | 760.0 | 3.46× faster |
| arange | 3 elements | 494.9 | 142.8 | 3.47× faster |
| count nonzero | 1,024 elements | 1,050.5 | 303.0 | 3.47× faster |
| isneginf | 1,024 elements | 2,328.5 | 671.5 | 3.47× faster |
| Array method: max | 3 elements | 698.7 | 201.3 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| fliplr | 3 elements | 437.0 | 125.0 | 3.50× faster |
| Array method: min | 3 elements | 700.9 | 200.4 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 600.0 | 3.50× faster |
| operator.floordiv | 1,024 elements | 7,919.4 | 2,262.2 | 3.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,340.0 | 2,095.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,177.8 | 2,330.9 | 3.51× faster |
| Array protocol: iter | 1,024 int64 elements | 33,713.0 | 9,600.5 | 3.51× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 430.0 | 3.51× faster |
| array equal | 1,024 elements | 2,223.0 | 632.5 | 3.51× faster |
| integer multiply | 1,024 elements, int64 | 1,093.1 | 309.9 | 3.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,350.0 | 1,800.0 | 3.53× faster |
| fliplr | 1,024 elements | 443.5 | 125.5 | 3.53× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 280.0 | 3.54× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 390.0 | 3.54× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,540.0 | 435.0 | 3.54× faster |
| random.uniform | 1,024 elements | 9,123.5 | 2,576.5 | 3.54× faster |
| diag | 3 elements | 1,281.5 | 361.5 | 3.54× faster |
| column stack | 3 elements | 2,275.5 | 641.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,815.0 | 510.0 | 3.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,100.0 | 590.0 | 3.56× faster |
| Arguments: index range | 8 × 3, float64 | 2,530.0 | 710.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,150.0 | 3.57× faster |
| divmod | 3 elements | 1,175.7 | 329.6 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 4,300.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,310.0 | 645.0 | 3.58× faster |
| Output reuse: multiply | 8 × 3, float64 | 770.0 | 215.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,100.0 | 3,650.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| moveaxis | 1 × 3 | 2,468.0 | 685.0 | 3.60× faster |
| 3D vector negation | pre-existing rows | 429.5 | 119.1 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 998.4 | 276.8 | 3.61× faster |
| Arguments: fromiter count | 512 Python integers | 9,740.0 | 2,700.0 | 3.61× faster |
| unique: return counts | 512 elements | 15,125.0 | 4,185.0 | 3.61× faster |
| flatnonzero | 3 elements | 1,110.0 | 307.0 | 3.62× faster |
| Output reuse: subtract | 8 × 3, float64 | 760.0 | 210.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 350.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 4,200.0 | 3.63× faster |
| operator.xor | 1,024 elements | 1,216.4 | 334.0 | 3.64× faster |
| Output reuse: round | 512 × 3, float64 | 1,640.0 | 450.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 989.4 | 271.0 | 3.65× faster |
| diag | 32 elements | 1,712.0 | 468.0 | 3.66× faster |
| integer add | 1,024 elements, int64 | 1,126.7 | 307.6 | 3.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,865.0 | 1,600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,870.0 | 510.0 | 3.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 770.0 | 210.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 999.9 | 272.4 | 3.67× faster |
| vstack | 3 elements | 2,468.5 | 671.5 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,250.0 | 3,600.0 | 3.68× faster |
| sign | 1,024 elements | 1,598.2 | 434.1 | 3.68× faster |
| trace | 32 × 32 | 1,251.0 | 339.5 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,032.2 | 279.8 | 3.69× faster |
| Array method: sum | 1,024 elements | 997.2 | 269.8 | 3.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| allclose | 1,024 elements | 22,585.0 | 6,101.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,000.5 | 269.3 | 3.72× faster |
| outer | 1,024 elements | 17,165.0 | 4,610.5 | 3.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| ptp | 1,024 elements | 3,029.0 | 812.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,027.8 | 275.2 | 3.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| ix  | 1,024 elements | 2,226.4 | 593.5 | 3.75× faster |
| Output reuse: minimum | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Output reuse: copysign | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,003.5 | 266.5 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,010.7 | 267.2 | 3.78× faster |
| 2D vector negation | pre-existing rows | 449.5 | 118.7 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,027.2 | 271.1 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,800.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 3,800.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,026.5 | 270.7 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,950.0 | 4,200.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 350.0 | 3.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,220.0 | 1,110.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,035.7 | 272.3 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 210.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| clip | 1,024 elements | 2,841.2 | 744.9 | 3.81× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,850.0 | 485.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 3,800.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,013.2 | 265.4 | 3.82× faster |
| moveaxis | 16 × 64 | 2,559.0 | 669.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,400.0 | 3.82× faster |
| eye | 2 × 2 | 1,411.5 | 368.5 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 1,250.0 | 3.84× faster |
| diff | 3 elements | 2,223.5 | 578.5 | 3.84× faster |
| intp | scalar 3 | 336.5 | 87.5 | 3.85× faster |
| int64 | scalar 3 | 331.0 | 86.0 | 3.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.0 | 960.0 | 3.85× faster |
| intp | scalar 1,024 | 335.5 | 87.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,000.7 | 258.2 | 3.88× faster |
| Array method: any | 3 elements | 1,499.0 | 386.5 | 3.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,950.0 | 760.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,038.2 | 267.0 | 3.89× faster |
| unique: return index | 512 elements | 17,150.0 | 4,410.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,054.5 | 270.9 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| int64 | scalar 1,024 | 336.0 | 86.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,300.0 | 3.91× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,760.0 | 450.0 | 3.91× faster |
| amax | 1,024 elements | 1,678.2 | 429.0 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,950.0 | 3,800.0 | 3.93× faster |
| ix  | 3 elements | 2,263.2 | 574.8 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,038.5 | 263.7 | 3.94× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,219.9 | 309.7 | 3.94× faster |
| stack | 1,024 elements | 3,224.4 | 818.4 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,400.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.0 | 3,350.0 | 3.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,500.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,865.0 | 3,490.0 | 3.97× faster |
| trace | 1 × 3 | 1,231.0 | 309.5 | 3.98× faster |
| isposinf | 1,024 elements | 2,934.5 | 736.5 | 3.98× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 675.0 | 3.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,790.0 | 950.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,000.0 | 2,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,200.0 | 300.0 | 4.00× faster |
| integer operator.add | 1,024 elements, int64 | 1,231.3 | 306.3 | 4.02× faster |
| cumsum | 1,024 elements | 4,242.0 | 1,053.5 | 4.03× faster |
| distance | 1,024 elements | 2,828.7 | 701.7 | 4.03× faster |
| Array protocol: iter | 3 int64 elements | 641.6 | 159.1 | 4.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 2,000.0 | 4.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,040.0 | 750.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,340.0 | 330.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,000.0 | 4.07× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 590.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| take | 3 elements | 1,110.0 | 272.5 | 4.07× faster |
| positive | 1,024 elements | 873.0 | 214.3 | 4.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 890.4 | 218.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 3,850.0 | 4.10× faster |
| Output reuse: less | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| Output reuse: greater equal | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| ravel multi index | 3 elements | 1,160.0 | 282.5 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,750.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,750.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,850.0 | 1,900.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| amin | 1,024 elements | 1,707.5 | 410.7 | 4.16× faster |
| identity | 32 × 32 | 2,168.5 | 520.5 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,650.0 | 4.18× faster |
| sin | 1,024 elements | 4,340.3 | 1,036.5 | 4.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 320.0 | 4.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.0 | 205.0 | 4.20× faster |
| 2D vector addition | existing row, tuple as right operand | 779.5 | 185.6 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,470.0 | 350.0 | 4.20× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,575.0 | 375.0 | 4.20× faster |
| Output reuse: greater | 8 × 3, float64 | 800.0 | 190.0 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 450.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,750.0 | 650.0 | 4.23× faster |
| identity | 2 × 2 | 1,718.0 | 406.0 | 4.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,860.0 | 910.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: equal | 8 × 3, float64 | 810.0 | 190.0 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,690.0 | 1,100.0 | 4.26× faster |
| rollaxis | 1 × 3 | 802.0 | 188.0 | 4.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,200.0 | 4.27× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,090.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,930.0 | 450.0 | 4.29× faster |
| cross | 1,024 × 3 | 26,451.0 | 6,165.1 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,870.0 | 1,135.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| rollaxis | 16 × 64 | 805.5 | 187.5 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 780.2 | 181.6 | 4.30× faster |
| copysign | 1,024 elements | 2,865.5 | 666.5 | 4.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| broadcast arrays | 3 elements | 1,540.0 | 355.5 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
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
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,350.0 | 1,000.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,700.0 | 390.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 782.4 | 179.3 | 4.36× faster |
| diff | 1,024 elements | 3,179.0 | 728.5 | 4.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,000.0 | 4.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,365.0 | 2,600.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| searchsorted | 1,024 elements | 15,901.0 | 3,624.0 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 769.1 | 175.2 | 4.39× faster |
| 3D vector addition | existing row, tuple as right operand | 824.1 | 187.7 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as right operand | 783.0 | 178.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| degrees | 1,024 elements | 2,119.3 | 480.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 840.0 | 190.0 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 780.3 | 176.4 | 4.42× faster |
| integer positive | 1,024 elements, int64 | 949.8 | 214.7 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| arange | 1,024 elements | 900.3 | 203.0 | 4.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,420.0 | 1,670.0 | 4.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 550.0 | 4.45× faster |
| broadcast arrays | 1,024 elements | 1,562.0 | 350.5 | 4.46× faster |
| meshgrid | two 32-element vectors | 14,351.0 | 3,219.0 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 1,500.0 | 4.47× faster |
| rad2deg | 1,024 elements | 2,167.0 | 484.3 | 4.47× faster |
| prod | 1,024 elements | 2,573.5 | 575.0 | 4.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 817.0 | 182.5 | 4.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,250.0 | 4.48× faster |
| Array protocol: contains | 1,024 int64 elements | 2,514.6 | 561.2 | 4.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,770.0 | 395.0 | 4.48× faster |
| 2D vector addition | existing row, tuple as left operand | 795.5 | 177.0 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as right operand | 817.9 | 181.9 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 771.2 | 171.1 | 4.51× faster |
| 3D vector subtraction | existing row, tuple as left operand | 826.1 | 183.1 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 2,900.0 | 4.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,055.0 | 4.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,600.0 | 4.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,550.0 | 5,200.0 | 4.53× faster |
| Output reuse: stack | 8 × 3, float64 | 2,990.0 | 660.0 | 4.53× faster |
| around | 1,024 elements | 1,767.0 | 390.0 | 4.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,700.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 817.1 | 180.2 | 4.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 811.8 | 179.0 | 4.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,080.0 | 1,780.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,300.0 | 4,900.0 | 4.55× faster |
| full like | 3 elements | 1,176.0 | 258.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,900.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,700.0 | 4.57× faster |
| expand dims | 1,024 elements | 1,550.0 | 338.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,440.0 | 1,840.0 | 4.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,615.0 | 570.0 | 4.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 4,700.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 5,000.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,550.0 | 4,900.0 | 4.60× faster |
| vecdot | 3 elements | 869.0 | 188.5 | 4.61× faster |
| expand dims | 3 elements | 1,570.0 | 340.5 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| integer divide | 3 elements, int64 | 986.2 | 212.9 | 4.63× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.7 | 174.3 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,700.0 | 5,100.0 | 4.65× faster |
| 3D vector addition | existing row, tuple as left operand | 824.1 | 177.2 | 4.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,600.0 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,905.0 | 1,690.0 | 4.68× faster |
| nonzero | 1,024 elements | 4,761.5 | 1,017.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,375.0 | 720.0 | 4.69× faster |
| full | 3 elements | 895.5 | 191.0 | 4.69× faster |
| Arguments: var correction | 512 × 3, float64 | 29,615.0 | 6,315.0 | 4.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 4,700.0 | 4.70× faster |
| integer true divide | 3 elements, int64 | 1,019.4 | 216.3 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 4,500.0 | 4.72× faster |
| Output reuse: var | 512 × 3, float64 | 29,485.0 | 6,230.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,520.0 | 320.0 | 4.75× faster |
| flatnonzero | 1,024 elements | 5,132.5 | 1,079.0 | 4.76× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,100.0 | 4.76× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,100.0 | 4.76× faster |
| determinant | 32 × 32 | 10,739.5 | 2,255.1 | 4.76× faster |
| Output reuse: mean | 512 × 3, float64 | 10,965.0 | 2,300.0 | 4.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,575.0 | 330.0 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.0 | 460.0 | 4.78× faster |
| linalg.det | 32 × 32 | 10,737.5 | 2,243.8 | 4.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,920.0 | 2,070.0 | 4.79× faster |
| round | 1,024 elements | 1,658.7 | 346.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 4,500.0 | 4.80× faster |
| all | 1,024 elements | 3,479.6 | 721.9 | 4.82× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| interp | 3 elements | 1,091.0 | 225.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| interp.unordered | 3 elements | 1,016.0 | 209.0 | 4.86× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,385.0 | 6,245.0 | 4.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,900.0 | 4,700.0 | 4.87× faster |
| stack | 3 elements | 2,521.6 | 517.4 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| broadcast shapes | 1,024 elements | 1,408.5 | 288.0 | 4.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,400.0 | 4.90× faster |
| Output reuse: std | 512 × 3, float64 | 30,620.0 | 6,250.0 | 4.90× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,800.0 | 2,200.0 | 4.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| integer operator.positive | 1,024 elements, int64 | 986.0 | 200.1 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| broadcast to | 1,024 elements | 2,425.5 | 492.0 | 4.93× faster |
| Arguments: std correction | 512 × 3, float64 | 30,760.0 | 6,235.0 | 4.93× faster |
| broadcast shapes | 3 elements | 1,422.0 | 288.0 | 4.94× faster |
| matmul | 3 elements | 942.9 | 190.8 | 4.94× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,200.0 | 2,060.0 | 4.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,215.0 | 6,100.0 | 4.95× faster |
| full like | 1,024 elements | 1,503.5 | 303.5 | 4.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,450.0 | 4.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,200.0 | 1,650.0 | 4.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,240.0 | 650.0 | 4.98× faster |
| broadcast to | 3 elements | 2,416.5 | 484.5 | 4.99× faster |
| Output reuse: radians | 512 × 3, float64 | 2,695.0 | 540.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,550.0 | 4,700.0 | 5.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,400.0 | 5.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,670.0 | 730.0 | 5.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,830.0 | 1,955.0 | 5.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 4,700.0 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,450.0 | 5.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,050.0 | 800.0 | 5.06× faster |
| full | 1,024 elements | 1,206.0 | 238.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,550.0 | 700.0 | 5.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,090.0 | 410.0 | 5.10× faster |
| right shift | 1,024 elements | 1,980.4 | 388.3 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,450.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,400.0 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,300.0 | 5.13× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,260.0 | 440.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 210.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,170.0 | 6,020.0 | 5.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,560.0 | 680.0 | 5.24× faster |
| hypot | 1,024 elements | 5,255.8 | 999.7 | 5.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,310.0 | 5,930.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,050.0 | 1,900.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 2,400.0 | 5.29× faster |
| where | 3 elements | 998.4 | 188.6 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,150.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,800.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 1,800.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,800.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 34,325.5 | 6,404.1 | 5.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,650.0 | 1,800.0 | 5.36× faster |
| integer operator.true divide | 3 elements, int64 | 1,064.3 | 197.9 | 5.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,615.0 | 670.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| fabs | 1,024 elements | 2,626.5 | 486.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,250.0 | 4,080.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,100.0 | 5.45× faster |
| searchsorted | 3 elements | 1,119.5 | 205.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| operator.right shift | 1,024 elements | 2,010.8 | 366.9 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,200.0 | 2,400.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| repeat | 3 elements | 1,100.5 | 200.0 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,405.0 | 800.0 | 5.51× faster |
| argsort | 3 elements, non-monotonic | 1,334.0 | 241.5 | 5.52× faster |
| hstack | 1,024 elements | 2,494.3 | 450.0 | 5.54× faster |
| argmin | 3 elements | 1,090.5 | 196.0 | 5.56× faster |
| argmax | 3 elements | 1,075.5 | 193.0 | 5.57× faster |
| Arguments: take clip | 512 × 3, float64 | 6,480.0 | 1,160.0 | 5.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,360.0 | 780.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: stack | 512 × 3, float64 | 8,080.0 | 1,440.0 | 5.61× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,540.0 | 13,450.0 | 5.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,485.0 | 13,615.0 | 5.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 29,800.0 | 5,300.0 | 5.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,680.0 | 475.0 | 5.64× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,070.0 | 1,250.0 | 5.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,735.0 | 2,250.0 | 5.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,580.0 | 630.0 | 5.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,850.0 | 5.68× faster |
| Array method: mean | 1,024 elements | 3,092.5 | 544.0 | 5.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,300.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,800.0 | 5.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,630.0 | 810.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,735.0 | 1,170.0 | 5.76× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,555.0 | 11,890.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,000.0 | 5.80× faster |
| random.randint | 1,024 elements | 11,932.5 | 2,054.0 | 5.81× faster |
| 2D vector cross product | pre-existing rows | 476.7 | 82.0 | 5.81× faster |
| Array method: sum | 3 elements | 647.0 | 110.9 | 5.83× faster |
| interp | 1,024 elements | 8,396.5 | 1,439.0 | 5.83× faster |
| integer operator.matmul | 3 elements, int64 | 980.3 | 167.6 | 5.85× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,990.0 | 510.0 | 5.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,985.0 | 3,400.0 | 5.88× faster |
| left shift | 1,024 elements | 1,662.3 | 282.6 | 5.88× faster |
| meshgrid | two 3-element vectors | 12,873.0 | 2,185.0 | 5.89× faster |
| around | 3 elements | 1,247.0 | 211.5 | 5.90× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,515.0 | 11,950.0 | 5.90× faster |
| sum | 1,024 elements | 1,757.2 | 297.2 | 5.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 1,600.0 | 5.94× faster |
| Output reuse: round | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 2,800.0 | 6.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 1,700.0 | 6.06× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,830.0 | 3,260.0 | 6.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,100.0 | 2,800.0 | 6.11× faster |
| radians | 1,024 elements | 2,114.2 | 345.7 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 1,600.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,600.0 | 6.13× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,880.0 | 630.0 | 6.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,550.0 | 900.0 | 6.17× faster |
| deg2rad | 1,024 elements | 2,098.4 | 338.9 | 6.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,405.0 | 2,970.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,525.0 | 1,050.0 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,670.0 | 750.0 | 6.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,900.0 | 6.24× faster |
| array | 1,024 elements | 35,293.0 | 5,631.4 | 6.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,900.0 | 3,000.0 | 6.30× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 1,230.0 | 6.30× faster |
| Array method: all | 3 elements | 1,318.5 | 206.5 | 6.38× faster |
| zeros like: dtype=float | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 3,200.0 | 6.41× faster |
| split | 3 elements | 7,228.5 | 1,127.5 | 6.41× faster |
| array split | 1,024 elements | 7,379.5 | 1,150.0 | 6.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,600.0 | 1,800.0 | 6.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 900.0 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,350.0 | 3,000.0 | 6.45× faster |
| zeros like: dtype=int | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,435.0 | 4,550.0 | 6.47× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 210.0 | 6.48× faster |
| operator.left shift | 1,024 elements | 1,712.9 | 262.9 | 6.52× faster |
| Array method: any | 1,024 elements | 2,555.5 | 392.0 | 6.52× faster |
| split | 1,024 elements | 8,244.0 | 1,263.5 | 6.52× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,615.0 | 1,010.0 | 6.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 900.0 | 6.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,875.0 | 590.0 | 6.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,100.0 | 2,900.0 | 6.59× faster |
| Output reuse: prod | 512 × 3, float64 | 6,610.0 | 1,000.0 | 6.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,590.0 | 240.0 | 6.62× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,315.0 | 500.0 | 6.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,525.0 | 530.0 | 6.65× faster |
| std | 1,024 elements | 12,982.5 | 1,942.5 | 6.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,700.0 | 6.70× faster |
| zeros like: dtype=float | 512 elements | 1,510.0 | 225.0 | 6.71× faster |
| array split | 3 elements | 6,570.5 | 977.0 | 6.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 2,296.8 | 340.9 | 6.74× faster |
| ravel multi index | 1,024 elements | 6,421.0 | 951.5 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 220.0 | 6.77× faster |
| Output reuse: amax | 8 × 3, float64 | 2,450.0 | 360.0 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 700.0 | 6.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,350.0 | 3,100.0 | 6.89× faster |
| operator.matmul | 3 elements | 977.0 | 141.5 | 6.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,700.0 | 6.96× faster |
| Array method: mean | 3 elements | 2,559.0 | 366.5 | 6.98× faster |
| nansum | 1,024 elements, finite/NaN | 10,353.0 | 1,476.5 | 7.01× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,050.0 | 3,850.0 | 7.03× faster |
| ones | 1,024 elements | 1,408.5 | 199.8 | 7.05× faster |
| Output reuse: amin | 8 × 3, float64 | 2,470.0 | 350.0 | 7.06× faster |
| argwhere | 1,024 elements | 8,056.4 | 1,140.7 | 7.06× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,580.0 | 930.0 | 7.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,800.0 | 1,100.0 | 7.09× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,350.0 | 470.0 | 7.13× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,020.0 | 4,880.0 | 7.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 326,755.0 | 45,220.0 | 7.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,160.0 | 850.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,230.0 | 720.0 | 7.26× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,720.0 | 920.0 | 7.30× faster |
| prod | 3 elements | 1,391.5 | 188.0 | 7.40× faster |
| cos | 1,024 elements | 4,341.6 | 585.4 | 7.42× faster |
| ones like | 3 elements | 1,392.0 | 186.5 | 7.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 1,000.0 | 7.50× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,069.5 | 2,912.5 | 7.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,200.0 | 2,000.0 | 7.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,345.0 | 440.0 | 7.60× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,905.0 | 645.0 | 7.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,300.0 | 7.61× faster |
| round | 3 elements | 1,123.7 | 147.3 | 7.63× faster |
| zeros like | 1,024 elements | 1,396.0 | 181.7 | 7.68× faster |
| cumsum | 3 elements | 1,504.5 | 195.5 | 7.70× faster |
| ones | 3 elements | 981.6 | 127.1 | 7.72× faster |
| Arguments: unique options | 512 elements | 37,370.0 | 4,835.0 | 7.73× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,570.0 | 850.0 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,300.0 | 3,900.0 | 7.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,725.0 | 350.0 | 7.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,210.0 | 665.0 | 7.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,300.0 | 7.85× faster |
| Output reuse: sum | 8 × 3, float64 | 2,200.0 | 280.0 | 7.86× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,810.0 | 230.0 | 7.87× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,768.0 | 3,392.0 | 7.89× faster |
| Output reuse: prod | 8 × 3, float64 | 2,135.0 | 270.0 | 7.91× faster |
| nansum | 3 elements, finite/NaN | 4,589.5 | 579.5 | 7.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,920.0 | 1,000.0 | 7.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,900.0 | 7.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,440.0 | 430.0 | 8.00× faster |
| inner | 3 elements | 1,033.0 | 128.5 | 8.04× faster |
| Arguments: interp period | 8 elements | 11,465.0 | 1,420.0 | 8.07× faster |
| ones like | 1,024 elements | 1,904.5 | 235.5 | 8.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,250.0 | 8.09× faster |
| isneginf | 3 elements | 1,436.0 | 177.0 | 8.11× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,355.0 | 660.0 | 8.11× faster |
| indices | 2 × 2 | 2,851.0 | 350.5 | 8.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,280.0 | 280.0 | 8.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 600.0 | 8.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,100.0 | 3,300.0 | 8.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,140.0 | 260.0 | 8.23× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,245.0 | 2,930.0 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,355.0 | 630.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,700.0 | 200.0 | 8.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,530.0 | 410.0 | 8.61× faster |
| random.uniform | 3 elements | 1,995.5 | 231.0 | 8.64× faster |
| mean | 1,024 elements | 3,413.0 | 394.0 | 8.66× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,090.0 | 240.0 | 8.71× faster |
| zeros like | 3 elements | 1,077.6 | 123.5 | 8.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,770.0 | 660.0 | 8.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| clip | 3 elements | 2,113.4 | 240.6 | 8.78× faster |
| repeat | 1,024 elements | 7,090.0 | 793.5 | 8.94× faster |
| any | 3 elements | 2,179.0 | 242.5 | 8.99× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 160.0 | 9.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,720.0 | 190.0 | 9.05× faster |
| unique: return index | 8 elements | 5,895.0 | 650.0 | 9.07× faster |
| hstack | 3 elements | 1,815.4 | 200.1 | 9.07× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,100.0 | 230.0 | 9.13× faster |
| 2D vector dot product | pre-existing rows | 763.1 | 83.1 | 9.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,595.0 | 3,330.0 | 9.19× faster |
| linspace | 1,024 elements | 6,927.8 | 743.5 | 9.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| dot | 3 elements | 775.5 | 82.5 | 9.40× faster |
| outer | 3 elements | 2,327.0 | 247.0 | 9.42× faster |
| Output reuse: take | 8 × 3, float64 | 1,990.0 | 210.0 | 9.48× faster |
| linspace: dtype=int64 | 8 samples | 7,215.0 | 760.0 | 9.49× faster |
| 3D vector dot product | pre-existing rows | 765.8 | 80.5 | 9.51× faster |
| diagflat | 32 elements | 5,156.5 | 542.0 | 9.51× faster |
| Output reuse: all | 8 × 3, float64 | 2,390.0 | 250.0 | 9.56× faster |
| ptp | 3 elements | 2,475.0 | 258.5 | 9.57× faster |
| sum | 3 elements | 1,378.5 | 143.9 | 9.58× faster |
| interp.periodic | 3 elements | 11,246.5 | 1,166.0 | 9.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,885.0 | 610.0 | 9.65× faster |
| amax | 3 elements | 1,379.3 | 142.7 | 9.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,850.0 | 600.0 | 9.75× faster |
| amin | 3 elements | 1,396.3 | 142.5 | 9.80× faster |
| Output reuse: all | 512 × 3, float64 | 9,900.0 | 1,010.0 | 9.80× faster |
| Output reuse: take | 512 × 3, float64 | 6,380.0 | 645.0 | 9.89× faster |
| linspace: dtype=float64 | 8 samples | 6,270.0 | 630.0 | 9.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,090.0 | 210.0 | 9.95× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,950.0 | 2,600.0 | 9.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| tile | 1,024 elements | 3,564.0 | 354.0 | 10.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 2,600.0 | 10.23× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,920.0 | 480.0 | 10.25× faster |
| tan | 1,024 elements | 6,477.0 | 626.7 | 10.34× faster |
| Output reuse: any | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| cumprod | 3 elements | 1,473.1 | 141.8 | 10.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,235.0 | 5,460.0 | 10.48× faster |
| diagflat | 3 elements | 4,777.0 | 453.0 | 10.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,940.0 | 560.0 | 10.61× faster |
| arccos | 1,024 elements | 6,714.4 | 628.6 | 10.68× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,820.0 | 635.0 | 10.74× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,325.0 | 2,075.0 | 10.76× faster |
| isposinf | 3 elements | 1,898.0 | 175.5 | 10.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,165.0 | 5,280.0 | 10.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,620.0 | 1,990.0 | 10.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,730.0 | 2,000.0 | 10.87× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,410.0 | 220.0 | 10.95× faster |
| linspace: dtype=bool | 8 samples | 6,695.0 | 610.0 | 10.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,790.0 | 5,475.0 | 11.10× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,795.0 | 5,520.0 | 11.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,815.0 | 160.0 | 11.34× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,280.0 | 200.0 | 11.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 62,515.0 | 5,420.0 | 11.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,855.0 | 5,240.0 | 11.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,650.0 | 400.0 | 11.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,850.0 | 2,300.0 | 11.67× faster |
| unique: axis=0, return counts | 512 × 2 | 238,850.0 | 20,420.0 | 11.70× faster |
| squared length | 3 elements | 829.7 | 70.9 | 11.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 56,400.0 | 4,800.0 | 11.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 1,100.0 | 11.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,890.0 | 5,235.0 | 11.82× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,430.0 | 290.0 | 11.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,145.0 | 5,070.0 | 11.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,695.0 | 395.0 | 11.89× faster |
| 3D vector squared length | pre-existing rows | 843.0 | 70.9 | 11.89× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,450.0 | 290.0 | 11.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,000.0 | 2,500.0 | 12.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,790.0 | 230.0 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 57,200.0 | 4,700.0 | 12.17× faster |
| 2D vector squared length | pre-existing rows | 849.5 | 69.7 | 12.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| unique: axis=0, return index | 512 × 2 | 254,210.0 | 20,445.0 | 12.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 1,900.0 | 12.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,400.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 18,000.0 | 1,400.0 | 12.86× faster |
| linspace: endpoint=False | 8 samples | 5,130.0 | 390.0 | 13.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,000.0 | 21,100.0 | 13.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,100.0 | 1,900.0 | 13.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,400.0 | 13.21× faster |
| mean | 3 elements | 2,936.5 | 221.0 | 13.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,300.0 | 1,000.0 | 13.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 300.0 | 13.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,610.0 | 270.0 | 13.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 1,150.0 | 13.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,675.0 | 570.0 | 13.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,415.0 | 1,360.0 | 13.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 1,000.0 | 13.70× faster |
| linspace: retstep=True | 8 samples | 5,780.0 | 420.0 | 13.76× faster |
| unravel index | 1,024 elements | 16,113.0 | 1,167.0 | 13.81× faster |
| random.seed | seed value | 1,362.0 | 98.0 | 13.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 1,100.0 | 14.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,200.0 | 14.58× faster |
| all | 3 elements | 2,166.9 | 148.2 | 14.62× faster |
| any | 1,024 elements | 3,555.0 | 242.5 | 14.66× faster |
| tile | 3 elements | 2,998.5 | 204.0 | 14.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,850.0 | 1,200.0 | 14.88× faster |
| distance | 3 elements | 2,133.8 | 142.5 | 14.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,360.0 | 4,030.0 | 15.23× faster |
| 3D vector distance | pre-existing rows | 2,182.1 | 142.7 | 15.29× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,290.0 | 4,000.0 | 15.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,355.0 | 4,035.0 | 15.45× faster |
| 2D vector distance | pre-existing rows | 2,182.3 | 140.6 | 15.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,190.0 | 1,810.0 | 15.57× faster |
| linalg.norm | 3 elements | 1,506.7 | 94.6 | 15.93× faster |
| determinant | 3 × 3 | 2,872.4 | 179.6 | 15.99× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,885.0 | 3,920.0 | 16.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,850.0 | 300.0 | 16.17× faster |
| Output reuse: var | 8 × 3, float64 | 10,440.0 | 640.0 | 16.31× faster |
| squared distance | 3 elements | 1,435.6 | 87.4 | 16.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,125.0 | 190.0 | 16.45× faster |
| 3D vector length (norm) | pre-existing rows | 1,495.5 | 90.5 | 16.52× faster |
| 2D vector length (norm) | pre-existing rows | 1,494.7 | 89.1 | 16.78× faster |
| 3D vector squared distance | pre-existing rows | 1,455.3 | 86.7 | 16.79× faster |
| linalg.det | 3 × 3 | 3,167.7 | 186.8 | 16.96× faster |
| random.randint | 3 elements | 4,954.5 | 292.0 | 16.97× faster |
| argwhere | 3 elements | 2,548.4 | 149.5 | 17.05× faster |
| roll | 1,024 elements | 8,571.5 | 499.0 | 17.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| 2D vector squared distance | pre-existing rows | 1,457.2 | 84.2 | 17.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,050.0 | 800.0 | 17.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 800.0 | 17.75× faster |
| Output reuse: mean | 8 × 3, float64 | 5,020.0 | 280.0 | 17.93× faster |
| Output reuse: any | 512 × 3, float64 | 9,180.0 | 510.0 | 18.00× faster |
| unique | 1,024 elements | 15,308.5 | 842.2 | 18.18× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,830.0 | 210.0 | 18.24× faster |
| in-place mod | 1,024 elements | 9,200.0 | 500.0 | 18.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,850.0 | 800.0 | 18.56× faster |
| nanmax | 3 elements, finite/NaN | 2,957.5 | 158.5 | 18.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 300.0 | 18.67× faster |
| unique: return counts | 8 elements | 10,880.0 | 580.0 | 18.76× faster |
| Output reuse: std | 8 × 3, float64 | 11,665.0 | 610.0 | 19.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 800.0 | 19.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 800.0 | 19.25× faster |
| nanmin | 3 elements, finite/NaN | 3,124.5 | 161.5 | 19.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 800.0 | 19.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 800.0 | 19.50× faster |
| normalize | 3 elements | 2,546.7 | 128.4 | 19.83× faster |
| 3D vector normalization | pre-existing rows | 2,507.1 | 125.4 | 19.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,550.0 | 2,870.0 | 20.40× faster |
| 2D vector normalization | pre-existing rows | 2,540.0 | 124.2 | 20.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,835.0 | 3,630.0 | 20.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 600.0 | 20.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,220.0 | 730.0 | 20.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 600.0 | 21.00× faster |
| linspace | 3 elements | 5,472.0 | 258.9 | 21.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,770.0 | 220.0 | 21.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,050.0 | 600.0 | 21.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,040.0 | 775.0 | 21.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,465.0 | 2,565.0 | 22.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,250.0 | 600.0 | 22.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,250.0 | 600.0 | 22.08× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,630.0 | 520.0 | 22.37× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,820.0 | 3,750.0 | 22.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,250.0 | 3,370.0 | 22.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,785.0 | 3,630.0 | 23.08× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,470.0 | 280.0 | 23.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 20,900.0 | 900.0 | 23.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,795.0 | 2,530.0 | 23.24× faster |
| roll | 3 elements | 8,490.0 | 360.0 | 23.58× faster |
| Arguments: unique options | 8 elements | 18,895.0 | 800.0 | 23.62× faster |
| Arguments: unique equal nan | 8 elements | 10,760.0 | 455.0 | 23.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,830.0 | 880.0 | 23.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,130.0 | 510.0 | 23.78× faster |
| Arguments: var correction | 8 × 3, float64 | 11,430.0 | 480.0 | 23.81× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,040.0 | 2,340.0 | 24.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,750.0 | 600.0 | 24.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,800.0 | 600.0 | 24.67× faster |
| Array protocol: contains | 3 int64 elements | 1,863.6 | 69.9 | 26.66× faster |
| unique | 3 elements | 7,700.0 | 281.0 | 27.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,655.0 | 420.0 | 27.75× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,145.0 | 430.0 | 28.24× faster |
| Arguments: std correction | 8 × 3, float64 | 13,225.0 | 445.0 | 29.72× faster |
| std | 3 elements | 10,700.5 | 316.0 | 33.86× faster |
| isclose | 3 elements | 15,654.0 | 445.5 | 35.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,005.0 | 995.0 | 46.24× faster |
| unique: axis=0, return index | 8 × 2 | 36,305.0 | 660.0 | 55.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 55,075.0 | 950.0 | 57.97× faster |
| unique: axis=0, return counts | 8 × 2 | 42,585.0 | 650.0 | 65.52× faster |
| allclose | 3 elements | 17,762.0 | 266.0 | 66.77× faster |
| cross | 3 elements | 17,394.5 | 136.2 | 127.71× faster |
| 3D vector cross product | pre-existing rows | 17,987.0 | 134.6 | 133.63× faster |
| Array protocol: repr | 3 int64 elements | 22,516.0 | 109.7 | 205.25× faster |
| coplanar | 4 points | 22,962.5 | 68.5 | 335.22× faster |
| coplanar | 1,024 points | 1,510,716.5 | 2,079.0 | 726.66× faster |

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
