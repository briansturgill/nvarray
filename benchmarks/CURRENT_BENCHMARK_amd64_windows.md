# nvarray full benchmark (amd64, windows)

**2026-12-16 06:17 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.39× faster** · Average nvarray vs NumPy: **5.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: tobytes order **NumPy wins** | 512 × 3, float64 | 1,300.0 | 2,485.0 | 1.91× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 98.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 97.5 | 1.04× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 224.3 | 233.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 96.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.5 | 96.0 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 51.8 | 51.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.5 | 51.6 | 1.02× faster |
| Array method: tobytes | 3 elements | 95.9 | 94.2 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,040.0 | 26,690.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,495.0 | 8,065.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 28,085.0 | 26,650.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,350.0 | 8,755.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,540.0 | 9,760.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,970.0 | 7,375.0 | 1.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,450.0 | 18,905.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,940.0 | 9,180.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,294.5 | 5,808.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,250.0 | 8,510.0 | 1.09× faster |
| log1p | 1,024 elements | 7,774.5 | 7,105.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,690.0 | 12,465.0 | 1.10× faster |
| log2 | 1,024 elements | 9,227.0 | 8,382.5 | 1.10× faster |
| sinh | 1,024 elements | 8,805.0 | 7,947.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,952.0 | 17,064.0 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,800.0 | 11,520.0 | 1.11× faster |
| exp | 1,024 elements | 5,466.0 | 4,916.5 | 1.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,990.0 | 7,155.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,492.0 | 79,235.0 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,580.0 | 5,890.0 | 1.12× faster |
| log10 | 1,024 elements | 6,126.0 | 5,459.0 | 1.12× faster |
| Array method: tolist | 3 elements | 134.7 | 119.1 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 885.0 | 780.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 330.3 | 290.6 | 1.14× faster |
| sin out | 512 elements | 2,950.0 | 2,590.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,373.0 | 65,982.0 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,050.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| arcsin | 1,024 elements | 7,178.0 | 6,224.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| log | 1,024 elements | 5,943.0 | 5,111.5 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,062.0 | 59,321.5 | 1.16× faster |
| arctan | 1,024 elements | 5,817.0 | 4,950.5 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,650.0 | 3,940.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,952.5 | 46,357.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,755.5 | 2,312.1 | 1.19× faster |
| Array method: reshape | 1,024 elements | 215.0 | 176.7 | 1.22× faster |
| Array method: transpose | 3 elements | 239.5 | 195.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: tolist | 1,024 elements | 17,775.5 | 14,430.5 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.0 | 174.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 239.0 | 192.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: exp | 512 × 3, float64 | 8,950.0 | 7,125.0 | 1.26× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,680.0 | 1,300.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,340.0 | 11,770.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 168.0 | 128.0 | 1.31× faster |
| Array method: reshape | 3 elements | 215.3 | 163.6 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 5,060.0 | 3,780.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,300.0 | 11,420.0 | 1.34× faster |
| trunc | 1,024 elements | 797.0 | 584.0 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 3,100.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| isnan | 1,024 elements | 660.5 | 474.0 | 1.39× faster |
| ceil | 1,024 elements | 724.5 | 519.3 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,500.0 | 1.40× faster |
| floor | 1,024 elements | 725.0 | 515.4 | 1.41× faster |
| float64 | scalar 1,024 | 133.0 | 94.5 | 1.41× faster |
| true divide | 1,024 elements | 992.6 | 702.4 | 1.41× faster |
| power | 3 elements | 489.4 | 345.8 | 1.42× faster |
| minimum | 1,024 elements | 815.2 | 574.1 | 1.42× faster |
| divide | 1,024 elements | 996.3 | 701.1 | 1.42× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,550.0 | 9,510.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 134.5 | 93.0 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,462.3 | 2,375.0 | 1.46× faster |
| maximum | 1,024 elements | 833.9 | 571.5 | 1.46× faster |
| pow | 3 elements | 474.2 | 324.8 | 1.46× faster |
| iterable | 1,024 elements | 131.5 | 90.0 | 1.46× faster |
| add | 3 elements | 418.1 | 285.6 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 580.0 | 1.47× faster |
| logical not | 1,024 elements | 1,197.8 | 816.6 | 1.47× faster |
| iterable | 3 elements | 134.0 | 90.5 | 1.48× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 830.0 | 1.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 780.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 900.0 | 600.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 3,500.0 | 1.51× faster |
| sqrt | 1,024 elements | 1,144.1 | 755.0 | 1.52× faster |
| integer minimum | 1,024 elements, int64 | 823.7 | 541.5 | 1.52× faster |
| multiply | 3 elements | 419.2 | 271.6 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 824.1 | 532.8 | 1.55× faster |
| Output reuse: floor | 512 × 3, float64 | 900.0 | 580.0 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 610.0 | 390.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| fmin | 1,024 elements | 887.0 | 560.5 | 1.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| subtract | 3 elements | 418.1 | 261.2 | 1.60× faster |
| Array method: ravel | 1,024 elements | 147.7 | 91.4 | 1.62× faster |
| mod | 3 elements | 464.2 | 286.7 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| sqrt out | 512 elements | 845.0 | 520.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 715.0 | 440.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,150.0 | 1.63× faster |
| Array method: ravel | 3 elements | 147.9 | 90.8 | 1.63× faster |
| remainder | 3 elements | 465.2 | 285.3 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,530.0 | 930.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| fmin.different | 1,024 elements | 860.5 | 518.0 | 1.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,820.0 | 1,090.0 | 1.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,575.0 | 3,890.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| fmax | 1,024 elements | 944.0 | 555.0 | 1.70× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,715.0 | 8,030.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 650.0 | 380.0 | 1.71× faster |
| divide | 3 elements | 416.6 | 242.5 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,200.0 | 1.73× faster |
| nvarray | 3 elements | 187.8 | 108.7 | 1.73× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,965.0 | 1,710.0 | 1.73× faster |
| 3D vector addition | pre-existing rows | 463.0 | 266.9 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 1,580.0 | 910.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,177.4 | 2,399.4 | 1.74× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| zeros | 3 elements | 189.1 | 108.4 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| isfinite | 1,024 elements | 752.0 | 429.0 | 1.75× faster |
| sign | 1,024 elements | 1,530.2 | 872.8 | 1.75× faster |
| true divide | 3 elements | 407.6 | 231.9 | 1.76× faster |
| empty | 3 elements | 184.4 | 104.8 | 1.76× faster |
| Output reuse: expm1 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| integer true divide | 1,024 elements, int64 | 2,580.8 | 1,462.3 | 1.76× faster |
| 2D vector addition | pre-existing rows | 465.8 | 262.9 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,050.0 | 3,400.0 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 2,604.9 | 1,461.3 | 1.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: arcsin | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 485.0 | 270.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| linalg.norm | 1,024 elements | 1,583.8 | 879.3 | 1.80× faster |
| floor divide | 3 elements | 470.2 | 260.9 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| trunc | 3 elements | 419.5 | 232.0 | 1.81× faster |
| zeros | 1,024 elements | 328.7 | 181.1 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 465.6 | 256.3 | 1.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,285.0 | 14,460.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 400.0 | 220.0 | 1.82× faster |
| negative | 1,024 elements | 714.8 | 393.0 | 1.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,750.0 | 14,705.0 | 1.82× faster |
| signbit | 1,024 elements | 697.0 | 383.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 2,000.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 2,000.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 12,500.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 2,350.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 1,022.1 | 557.4 | 1.83× faster |
| logical and | 1,024 elements | 1,545.6 | 840.8 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 466.1 | 252.3 | 1.85× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,550.0 | 3,000.0 | 1.85× faster |
| less | 1,024 elements | 690.2 | 372.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,500.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| fabs | 3 elements | 411.5 | 221.5 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,677.2 | 1,440.6 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,050.0 | 5,400.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,004.7 | 3,745.1 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,100.0 | 1.87× faster |
| Output reuse: arctan | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| ndim | 1,024 elements | 212.5 | 113.5 | 1.87× faster |
| var | 1,024 elements | 12,173.0 | 6,496.5 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| equal | 1,024 elements | 702.8 | 374.7 | 1.88× faster |
| abs | 1,024 elements | 722.7 | 384.9 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 2,100.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,390.0 | 16,150.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| ndim | 3 elements | 213.0 | 113.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| interp.periodic | 1,024 elements | 52,047.5 | 27,537.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,500.0 | 1.89× faster |
| size | 1,024 elements | 255.5 | 135.0 | 1.89× faster |
| absolute | 1,024 elements | 728.8 | 384.7 | 1.89× faster |
| integer abs | 1,024 elements, int64 | 1,064.4 | 561.4 | 1.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,950.0 | 1.90× faster |
| size | 3 elements | 255.5 | 134.5 | 1.90× faster |
| Array method: max | 1,024 elements | 910.8 | 478.6 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 471.4 | 246.9 | 1.91× faster |
| Output reuse: rint | 512 × 3, float64 | 860.0 | 450.0 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 670.0 | 350.0 | 1.91× faster |
| empty like | 3 elements | 339.0 | 177.0 | 1.92× faster |
| square | 3 elements | 413.0 | 215.0 | 1.92× faster |
| integer add | 3 elements, int64 | 417.0 | 216.9 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,900.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,950.0 | 11,900.0 | 1.93× faster |
| greater | 1,024 elements | 718.1 | 372.3 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,000.0 | 5,700.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,000.0 | 5,700.0 | 1.93× faster |
| left shift | 3 elements | 420.1 | 217.5 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 3,723.6 | 1,925.9 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,350.0 | 13,100.0 | 1.94× faster |
| Output reuse: power | 8 × 3, float64 | 1,200.0 | 620.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| copysign | 3 elements | 451.5 | 233.0 | 1.94× faster |
| fromiter | 3 elements | 654.5 | 337.5 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| mod | 1,024 elements | 14,601.0 | 7,503.3 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.0 | 2,950.0 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,120.5 | 573.4 | 1.95× faster |
| logical xor | 3 elements | 422.8 | 216.1 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| multiply | 1,024 elements | 798.0 | 407.2 | 1.96× faster |
| frombuffer.writable | 3 elements | 271.5 | 138.5 | 1.96× faster |
| right shift | 3 elements | 425.0 | 216.6 | 1.96× faster |
| Output reuse: tan | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| subtract | 1,024 elements | 778.5 | 395.8 | 1.97× faster |
| greater equal | 1,024 elements | 730.7 | 370.7 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 790.0 | 400.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,480.0 | 1,255.0 | 1.98× faster |
| Array method: min | 1,024 elements | 922.2 | 466.3 | 1.98× faster |
| nvarray | 1,024 elements | 324.2 | 163.7 | 1.98× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,130.0 | 570.0 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 484.0 | 244.1 | 1.98× faster |
| arcsinh | 3 elements | 477.0 | 240.5 | 1.98× faster |
| integer multiply | 3 elements, int64 | 421.8 | 212.6 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,400.0 | 12,800.0 | 1.98× faster |
| remainder | 1,024 elements | 14,696.5 | 7,396.0 | 1.99× faster |
| array | 3 elements | 393.6 | 198.0 | 1.99× faster |
| isscalar | 3 elements | 661.5 | 332.0 | 1.99× faster |
| frombuffer.writable | 1,024 elements | 271.5 | 136.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| Output reuse: degrees | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 380.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 2,136.8 | 1,067.1 | 2.00× faster |
| isscalar | 1,024 elements | 647.0 | 323.0 | 2.00× faster |
| logical or | 3 elements | 423.1 | 211.1 | 2.00× faster |
| pow | 1,024 elements | 17,613.0 | 8,787.3 | 2.00× faster |
| empty | 1,024 elements | 232.1 | 115.6 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,100.0 | 11,500.0 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 2,243.9 | 1,116.5 | 2.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,045.0 | 1,515.0 | 2.01× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,820.0 | 905.0 | 2.01× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 11,200.0 | 2.03× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,650.0 | 11,655.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 11,500.0 | 2.03× faster |
| bitwise and | 3 elements | 415.2 | 203.7 | 2.04× faster |
| normalize | 1,024 elements | 3,305.6 | 1,621.5 | 2.04× faster |
| not equal | 1,024 elements | 718.1 | 352.2 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 438.3 | 213.9 | 2.05× faster |
| bitwise xor | 3 elements | 418.6 | 204.2 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 11,100.0 | 2.05× faster |
| rint | 1,024 elements | 814.0 | 396.0 | 2.06× faster |
| arcsin | 3 elements | 441.0 | 214.5 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| less equal | 1,024 elements | 715.5 | 347.5 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 800.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| arctan | 3 elements | 409.5 | 197.5 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 2,277.5 | 1,098.4 | 2.07× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,260.0 | 1,570.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 250.0 | 2.08× faster |
| log1p | 3 elements | 423.5 | 203.5 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 730.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sin out | 8 elements | 480.0 | 230.0 | 2.09× faster |
| rint | 3 elements | 419.5 | 201.0 | 2.09× faster |
| arctan2 | 1,024 elements | 13,542.0 | 6,472.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| expm1 | 3 elements | 441.0 | 210.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 450.5 | 214.7 | 2.10× faster |
| Array method: copy | 3 elements | 273.9 | 130.3 | 2.10× faster |
| Array method: flatten | 3 elements | 280.6 | 133.4 | 2.10× faster |
| bitwise or | 3 elements | 425.8 | 202.4 | 2.10× faster |
| exp | 3 elements | 433.5 | 206.0 | 2.10× faster |
| sinh | 3 elements | 462.5 | 219.5 | 2.11× faster |
| integer pow | 3 elements, int64 | 425.7 | 202.0 | 2.11× faster |
| deg2rad | 3 elements | 381.5 | 181.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 426.0 | 202.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,650.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,950.0 | 2,800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| arctan2 | 3 elements | 456.2 | 214.6 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,100.0 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,345.0 | 2,510.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| radians | 3 elements | 380.6 | 178.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,570.0 | 735.0 | 2.14× faster |
| log2 | 3 elements | 450.5 | 210.5 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| log10 | 3 elements | 445.0 | 207.5 | 2.14× faster |
| integer greater | 1,024 elements, int64 | 784.0 | 365.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| sqrt out | 8 elements | 430.0 | 200.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 8,900.0 | 2.16× faster |
| degrees | 3 elements | 381.8 | 176.4 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,800.0 | 9,600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,400.0 | 2.17× faster |
| log | 3 elements | 442.0 | 204.0 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 820.0 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| integer less | 1,024 elements, int64 | 798.0 | 366.6 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,525.0 | 700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,300.0 | 2.18× faster |
| Output reuse: radians | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| integer less equal | 1,024 elements, int64 | 795.3 | 363.7 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,400.0 | 640.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| var | 3 elements | 10,857.0 | 4,950.5 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,550.0 | 2.19× faster |
| frombuffer | 3 elements | 287.5 | 131.0 | 2.19× faster |
| rad2deg | 3 elements | 383.9 | 174.7 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 461.7 | 210.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| Array method: astype | 1,024 elements | 1,037.1 | 471.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 1,700.0 | 2.21× faster |
| isinf | 1,024 elements | 774.5 | 351.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 442.5 | 200.5 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,400.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 5,986.6 | 2,709.9 | 2.21× faster |
| signbit | 3 elements | 410.0 | 185.5 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| integer greater equal | 1,024 elements, int64 | 798.5 | 360.5 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 458.3 | 206.7 | 2.22× faster |
| isnan | 3 elements | 384.0 | 173.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 5,000.0 | 2.22× faster |
| integer mod | 3 elements, int64 | 443.2 | 199.4 | 2.22× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,070.0 | 480.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,800.0 | 12,900.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| frombuffer | 1,024 elements | 285.5 | 127.5 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,900.0 | 2.24× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer less | 3 elements, int64 | 423.6 | 188.4 | 2.25× faster |
| integer not equal | 3 elements, int64 | 427.2 | 189.9 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 1,080.0 | 480.0 | 2.25× faster |
| power | 1,024 elements | 18,789.0 | 8,331.7 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,550.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,500.0 | 2.26× faster |
| integer less equal | 3 elements, int64 | 427.0 | 188.9 | 2.26× faster |
| integer mod | 1,024 elements, int64 | 7,955.9 | 3,515.8 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 426.2 | 188.3 | 2.26× faster |
| integer greater | 3 elements, int64 | 426.9 | 188.5 | 2.26× faster |
| square | 1,024 elements | 811.0 | 358.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 436.5 | 192.5 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,000.0 | 4,850.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,000.0 | 11,900.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 31,100.0 | 13,700.0 | 2.27× faster |
| integer power | 3 elements, int64 | 442.4 | 194.7 | 2.27× faster |
| integer remainder | 1,024 elements, int64 | 8,009.8 | 3,525.1 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,150.0 | 4,900.0 | 2.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,730.0 | 760.0 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| not equal | 3 elements | 432.9 | 190.0 | 2.28× faster |
| less | 3 elements | 432.3 | 189.7 | 2.28× faster |
| isfinite | 3 elements | 441.5 | 193.5 | 2.28× faster |
| cumprod | 1,024 elements | 5,036.1 | 2,204.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| less equal | 3 elements | 433.5 | 189.2 | 2.29× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,974.2 | 3,475.6 | 2.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,980.0 | 13,920.0 | 2.30× faster |
| logical or | 1,024 elements | 1,585.5 | 689.9 | 2.30× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: square | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 3,300.0 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| logical and | 3 elements | 422.2 | 183.2 | 2.30× faster |
| greater | 3 elements | 433.9 | 188.2 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 455.4 | 197.2 | 2.31× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,970.0 | 1,285.0 | 2.31× faster |
| hypot | 3 elements | 425.0 | 183.8 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,850.0 | 800.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.0 | 11,100.0 | 2.32× faster |
| argmax | 1,024 elements | 1,331.5 | 574.5 | 2.32× faster |
| greater equal | 3 elements | 432.4 | 186.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,550.0 | 9,700.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,300.0 | 8,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 8,600.0 | 2.33× faster |
| ceil | 3 elements | 395.0 | 169.6 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,750.0 | 8,900.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,250.0 | 8,250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| isinf | 3 elements | 419.0 | 179.5 | 2.33× faster |
| equal | 3 elements | 437.4 | 187.3 | 2.34× faster |
| Array method: astype | 3 elements | 384.3 | 164.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 11,500.0 | 2.35× faster |
| bincount | 3 elements | 514.5 | 219.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,410.0 | 600.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| operator.right shift | 3 elements | 470.9 | 200.1 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,650.0 | 11,300.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,250.0 | 11,550.0 | 2.36× faster |
| squeeze | 1 × 16 × 64 | 381.5 | 161.5 | 2.36× faster |
| integer operator.multiply | 3 elements, int64 | 461.2 | 194.8 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| nanmax | 1,024 elements, finite/NaN | 3,423.5 | 1,440.5 | 2.38× faster |
| floor divide | 1,024 elements | 14,772.5 | 6,182.8 | 2.39× faster |
| Output reuse: greater equal | 512 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| operator.left shift | 3 elements | 478.5 | 200.1 | 2.39× faster |
| floor | 3 elements | 392.6 | 164.1 | 2.39× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 280.0 | 2.39× faster |
| nanmin | 1,024 elements, finite/NaN | 3,534.0 | 1,474.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| integer negative | 1,024 elements, int64 | 678.1 | 282.5 | 2.40× faster |
| dot | 1,024 elements | 845.7 | 351.6 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 410.0 | 2.41× faster |
| transpose | 16 × 64 | 410.5 | 170.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,650.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer equal | 1,024 elements, int64 | 763.1 | 314.2 | 2.43× faster |
| reshape | 1,024 elements | 738.5 | 303.5 | 2.43× faster |
| integer not equal | 1,024 elements, int64 | 775.5 | 318.3 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: amax | 512 × 3, float64 | 16,080.0 | 6,590.0 | 2.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| matmul | 1,024 elements | 1,113.5 | 455.2 | 2.45× faster |
| Output reuse: amin | 512 × 3, float64 | 16,195.0 | 6,620.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,450.0 | 1,000.0 | 2.45× faster |
| integer divmod | 3 elements, int64 | 1,090.4 | 444.2 | 2.45× faster |
| operator.floordiv | 3 elements | 486.0 | 197.6 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 650.0 | 2.46× faster |
| Output reuse: greater | 512 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| column stack | 1,024 elements | 3,642.0 | 1,478.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.less | 1,024 elements, int64 | 852.1 | 345.2 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 485.2 | 196.4 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: abs | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Output reuse: sign | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| operator.xor | 3 elements | 466.8 | 188.3 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,550.0 | 10,700.0 | 2.48× faster |
| operator.divmod | 3 elements | 1,157.3 | 465.7 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,740.0 | 2,710.0 | 2.49× faster |
| round.decimals | 3 elements | 2,504.0 | 1,006.0 | 2.49× faster |
| transpose | 1 × 3 | 427.5 | 171.5 | 2.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,160.0 | 465.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,250.0 | 4,500.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| around.decimals | 3 elements | 2,657.0 | 1,062.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,300.0 | 4,900.0 | 2.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 610.0 | 2.52× faster |
| concatenate | 3 elements | 791.5 | 313.5 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 474.5 | 187.4 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| Array method: flatten | 1,024 elements | 514.0 | 202.7 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,600.0 | 7,700.0 | 2.55× faster |
| Array method: copy | 1,024 elements | 514.2 | 201.9 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| integer maximum | 3 elements, int64 | 424.3 | 166.0 | 2.56× faster |
| integer operator.greater | 1,024 elements, int64 | 895.5 | 349.5 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 474.3 | 184.7 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| arccos | 3 elements | 400.1 | 155.5 | 2.57× faster |
| integer operator.greater equal | 1,024 elements, int64 | 885.4 | 343.6 | 2.58× faster |
| fmax | 3 elements | 479.5 | 186.0 | 2.58× faster |
| fmin | 3 elements | 479.5 | 186.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| interp.unordered | 1,024 elements | 38,350.0 | 14,837.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.0 | 10,400.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 850.0 | 2.59× faster |
| integer minimum | 3 elements, int64 | 433.1 | 167.2 | 2.59× faster |
| add | 1,024 elements | 771.2 | 297.7 | 2.59× faster |
| unravel index | 3 elements | 916.0 | 352.5 | 2.60× faster |
| indices | 32 × 32 | 4,243.5 | 1,633.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,850.0 | 11,100.0 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 901.0 | 346.3 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 625.0 | 240.0 | 2.60× faster |
| logical xor | 1,024 elements | 2,101.4 | 805.5 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,500.0 | 4,400.0 | 2.61× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,660.0 | 1,400.0 | 2.61× faster |
| cos | 3 elements | 394.6 | 150.9 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| sin | 3 elements | 385.0 | 147.2 | 2.62× faster |
| tan | 3 elements | 389.4 | 148.7 | 2.62× faster |
| result type | 3 elements | 215.0 | 82.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,600.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| result type | 1,024 elements | 214.5 | 81.6 | 2.63× faster |
| integer operator.remainder | 3 elements, int64 | 486.4 | 184.9 | 2.63× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| shape | 3 elements | 243.5 | 92.5 | 2.63× faster |
| minimum | 3 elements | 435.3 | 165.2 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 437.5 | 166.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,000.0 | 11,000.0 | 2.64× faster |
| integer operator.negative | 1,024 elements, int64 | 706.4 | 267.7 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| logical not | 3 elements | 388.7 | 147.0 | 2.64× faster |
| shape | 1,024 elements | 235.5 | 89.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: rint | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 7,200.0 | 2.65× faster |
| operator.matmul | 1,024 elements | 1,123.0 | 422.5 | 2.66× faster |
| maximum | 3 elements | 432.2 | 162.6 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,400.0 | 8,800.0 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 6,995.0 | 2,630.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| atleast 1d | 1,024 elements | 303.5 | 113.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,000.0 | 8,600.0 | 2.67× faster |
| copy | 3 elements | 574.0 | 214.5 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,650.0 | 2.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,520.0 | 940.0 | 2.68× faster |
| nonzero | 3 elements | 606.5 | 226.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| atleast 1d | 3 elements | 305.0 | 113.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 2,750.0 | 2.69× faster |
| bitwise invert | 1,024 elements | 1,032.1 | 383.1 | 2.69× faster |
| positive | 3 elements | 386.2 | 143.1 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| in-place power | 1,024 elements | 1,350.0 | 500.0 | 2.70× faster |
| integer negative | 3 elements, int64 | 392.0 | 145.1 | 2.70× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 440.0 | 2.70× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| reshape | 3 elements | 772.0 | 285.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 483.4 | 178.3 | 2.71× faster |
| inner | 1,024 elements | 1,161.0 | 428.0 | 2.71× faster |
| invert | 3 elements | 390.1 | 143.8 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| squared length | 1,024 elements | 925.6 | 340.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 3,050.0 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| bitwise not | 1,024 elements | 1,030.9 | 378.6 | 2.72× faster |
| integer operator.less | 3 elements, int64 | 468.0 | 171.8 | 2.72× faster |
| invert | 1,024 elements | 1,033.4 | 379.0 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| sign | 3 elements | 393.8 | 144.2 | 2.73× faster |
| count nonzero | 3 elements | 312.0 | 114.0 | 2.74× faster |
| bitwise not | 3 elements | 392.1 | 142.9 | 2.74× faster |
| bitwise invert | 3 elements | 393.5 | 143.3 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,650.0 | 9,700.0 | 2.75× faster |
| integer operator.greater equal | 3 elements, int64 | 472.3 | 171.8 | 2.75× faster |
| integer operator.not equal | 3 elements, int64 | 469.6 | 170.8 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| diagonal | 32 × 32 | 722.5 | 262.5 | 2.75× faster |
| Output reuse: less | 512 × 3, float64 | 1,020.0 | 370.0 | 2.76× faster |
| integer operator.equal | 3 elements, int64 | 467.3 | 169.4 | 2.76× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,635.0 | 955.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 385.9 | 139.8 | 2.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 836.9 | 302.8 | 2.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| integer operator.greater | 3 elements, int64 | 469.4 | 169.7 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| integer operator.less equal | 3 elements, int64 | 472.4 | 170.3 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,700.0 | 2.78× faster |
| diagonal | 1 × 3 | 714.0 | 256.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.0 | 9,800.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,150.0 | 6,500.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 7,400.0 | 2.80× faster |
| Arguments: interp period | 512 elements | 22,180.0 | 7,925.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 386.2 | 137.6 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,350.0 | 4,400.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 7,400.0 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 985.0 | 350.0 | 2.81× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,140.0 | 405.0 | 2.81× faster |
| integer operator.equal | 1,024 elements, int64 | 840.4 | 298.2 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 9,500.0 | 2.85× faster |
| integer absolute | 3 elements, int64 | 385.2 | 135.0 | 2.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,230.0 | 430.0 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 6,500.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,280.0 | 1,845.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,850.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 490.0 | 170.0 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.invert | 1,024 elements, int64 | 1,099.4 | 378.6 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,950.0 | 1,700.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,750.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,400.0 | 6,300.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| Output reuse: invert | 512 × 3, int64 | 1,260.0 | 430.0 | 2.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| where | 1,024 elements | 2,157.3 | 731.9 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 399.0 | 135.1 | 2.95× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 250.0 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,400.0 | 6,200.0 | 2.97× faster |
| squared distance | 1,024 elements | 2,008.9 | 676.7 | 2.97× faster |
| 2D vector absolute value | pre-existing rows | 400.1 | 134.4 | 2.98× faster |
| integer subtract | 1,024 elements, int64 | 1,154.7 | 387.8 | 2.98× faster |
| random.rand | 1,024 elements | 7,065.5 | 2,371.5 | 2.98× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 745.0 | 250.0 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,382.4 | 463.5 | 2.98× faster |
| Array method: prod | 3 elements | 684.0 | 229.0 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,500.0 | 5,850.0 | 2.99× faster |
| frombuffer.offset | 1,024 elements | 610.0 | 203.5 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,800.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| absolute | 3 elements | 399.2 | 132.9 | 3.00× faster |
| sqrt | 3 elements | 382.7 | 127.3 | 3.01× faster |
| abs | 3 elements | 400.0 | 132.7 | 3.01× faster |
| argmin | 1,024 elements | 1,311.5 | 435.0 | 3.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,420.0 | 1,460.0 | 3.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,150.0 | 1,040.0 | 3.03× faster |
| atleast 2d | 1,024 elements | 610.5 | 201.5 | 3.03× faster |
| concatenate | 1,024 elements | 1,529.0 | 504.0 | 3.03× faster |
| atleast 2d | 3 elements | 613.0 | 202.0 | 3.03× faster |
| frombuffer.offset | 3 elements | 613.0 | 202.0 | 3.03× faster |
| negative | 3 elements | 400.0 | 131.7 | 3.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,915.0 | 2,275.0 | 3.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,210.0 | 2,370.0 | 3.04× faster |
| empty like | 1,024 elements | 513.5 | 168.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| fmin.different | 3 elements | 440.0 | 144.0 | 3.06× faster |
| bitwise and | 1,024 elements | 1,100.4 | 360.1 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,635.0 | 860.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,150.0 | 370.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| squeeze | 1 × 3 | 376.0 | 120.5 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 4,250.0 | 3.13× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,182.2 | 377.7 | 3.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,540.0 | 810.0 | 3.14× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,100.0 | 350.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,995.0 | 3,170.0 | 3.15× faster |
| Array method: prod | 1,024 elements | 1,840.5 | 583.5 | 3.15× faster |
| round.decimals | 1,024 elements | 3,862.0 | 1,224.0 | 3.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.0 | 690.0 | 3.16× faster |
| Array method: all | 1,024 elements | 2,664.5 | 841.9 | 3.16× faster |
| operator.divmod | 1,024 elements | 9,120.0 | 2,880.6 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| bool | scalar 3 | 284.0 | 89.5 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,630.0 | 1,140.0 | 3.18× faster |
| bitwise xor | 1,024 elements | 1,181.9 | 370.4 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| copy | 1,024 elements | 888.5 | 277.5 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 431.8 | 134.7 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,650.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 9,058.6 | 2,812.0 | 3.22× faster |
| array equal | 3 elements | 1,525.5 | 473.5 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| integer operator.positive | 3 elements, int64 | 418.6 | 129.9 | 3.22× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| bitwise or | 1,024 elements | 1,148.9 | 355.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 983.5 | 303.5 | 3.24× faster |
| divmod | 1,024 elements | 14,063.0 | 4,338.4 | 3.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,380.0 | 1,350.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 3D vector unary plus | pre-existing rows | 425.4 | 130.7 | 3.25× faster |
| take | 1,024 elements | 4,586.0 | 1,409.0 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 2,410.0 | 740.0 | 3.26× faster |
| bool | scalar 1,024 | 292.0 | 89.5 | 3.26× faster |
| 2D vector unary plus | pre-existing rows | 424.7 | 130.1 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 7,210.0 | 2,205.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,070.0 | 2,145.0 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| bincount | 1,024 elements | 1,653.0 | 500.5 | 3.30× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 460.0 | 3.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,940.0 | 1,190.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| flip | 3 elements | 527.0 | 159.0 | 3.31× faster |
| fliplr | 3 elements | 451.0 | 136.0 | 3.32× faster |
| around.decimals | 1,024 elements | 3,981.5 | 1,199.5 | 3.32× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.0 | 370.0 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 424.0 | 127.3 | 3.33× faster |
| flip | 1,024 elements | 528.0 | 158.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,850.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.0 | 660.0 | 3.36× faster |
| Array method: max | 3 elements | 703.8 | 209.2 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,088.0 | 9,510.0 | 3.37× faster |
| vecdot | 1,024 elements | 978.0 | 289.5 | 3.38× faster |
| fliplr | 1,024 elements | 453.0 | 134.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,800.0 | 3.39× faster |
| array equiv | 3 elements | 1,968.5 | 580.5 | 3.39× faster |
| Output reuse: clip | 8 × 3, float64 | 2,340.0 | 690.0 | 3.39× faster |
| Array method: min | 3 elements | 692.2 | 204.1 | 3.39× faster |
| arange | 3 elements | 470.7 | 138.6 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| eye | 32 × 32 | 1,664.5 | 489.5 | 3.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,530.0 | 740.0 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,610.0 | 470.0 | 3.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,570.0 | 750.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: divide | 8 × 3, float64 | 755.0 | 220.0 | 3.43× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,510.0 | 440.0 | 3.43× faster |
| integer multiply | 1,024 elements, int64 | 1,121.6 | 326.2 | 3.44× faster |
| integer operator.negative | 3 elements, int64 | 422.8 | 122.9 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 944.4 | 273.8 | 3.45× faster |
| count nonzero | 1,024 elements | 1,051.0 | 304.5 | 3.45× faster |
| Output reuse: add | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| Output reuse: multiply | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| integer floor divide | 1,024 elements, int64 | 7,941.7 | 2,294.6 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 285.0 | 3.47× faster |
| moveaxis | 1 × 3 | 2,399.5 | 690.5 | 3.48× faster |
| array equiv | 1,024 elements | 2,691.5 | 774.5 | 3.48× faster |
| unique: return counts | 512 elements | 14,875.0 | 4,280.0 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| column stack | 3 elements | 2,318.5 | 665.0 | 3.49× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 530.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| Arguments: fromiter count | 512 Python integers | 9,240.0 | 2,640.0 | 3.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,150.0 | 900.0 | 3.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| diag | 3 elements | 1,296.5 | 369.5 | 3.51× faster |
| Output reuse: copysign | 8 × 3, float64 | 790.0 | 225.0 | 3.51× faster |
| isclose | 1,024 elements | 20,657.5 | 5,883.0 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,450.0 | 3.52× faster |
| Arguments: index range | 512 × 3, float64 | 30,365.0 | 8,625.0 | 3.52× faster |
| operator.floordiv | 1,024 elements | 8,071.3 | 2,290.9 | 3.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,550.0 | 7,250.0 | 3.52× faster |
| linspace: dtype=bool | 512 samples | 8,265.0 | 2,345.0 | 3.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,135.0 | 605.0 | 3.53× faster |
| random.rand | 3 elements | 670.5 | 190.0 | 3.53× faster |
| divmod | 3 elements | 1,118.9 | 316.8 | 3.53× faster |
| fromiter | 1,024 elements | 17,493.5 | 4,951.5 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,040.0 | 860.0 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 390.0 | 3.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,850.0 | 520.0 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,500.0 | 3.57× faster |
| linspace: retstep=True | 512 samples | 7,225.0 | 2,025.0 | 3.57× faster |
| integer add | 1,024 elements, int64 | 1,108.2 | 310.6 | 3.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,570.0 | 440.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| random.uniform | 1,024 elements | 9,179.5 | 2,567.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,016.7 | 283.2 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,000.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,100.0 | 3,900.0 | 3.62× faster |
| operator.xor | 1,024 elements | 1,238.7 | 342.6 | 3.62× faster |
| diag | 32 elements | 1,723.5 | 476.5 | 3.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 400.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,015.4 | 279.8 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 996.8 | 274.3 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Array method: sum | 1,024 elements | 1,022.1 | 280.3 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| clip | 1,024 elements | 2,753.0 | 754.8 | 3.65× faster |
| 2D vector addition | indexed row, tuple as left operand | 992.8 | 272.1 | 3.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.5 | 101.5 | 3.65× faster |
| flatnonzero | 3 elements | 1,117.0 | 306.0 | 3.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,790.0 | 490.0 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 32,249.0 | 8,825.9 | 3.65× faster |
| array equal | 1,024 elements | 2,290.5 | 625.5 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,007.9 | 275.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,400.0 | 4,200.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,246.8 | 339.2 | 3.68× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 340.0 | 3.68× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,290.0 | 350.0 | 3.69× faster |
| 3D vector negation | pre-existing rows | 437.7 | 118.7 | 3.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,252.8 | 339.2 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 992.2 | 268.5 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 1,700.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,032.2 | 278.5 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,035.7 | 279.3 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| unique: return index | 512 elements | 16,570.0 | 4,455.0 | 3.72× faster |
| linspace: dtype=int64 | 512 samples | 8,890.0 | 2,390.0 | 3.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,890.0 | 775.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,056.6 | 283.1 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,100.0 | 3,500.0 | 3.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,785.0 | 1,010.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,040.0 | 277.5 | 3.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,072.0 | 285.5 | 3.75× faster |
| vstack | 1,024 elements | 3,642.5 | 968.5 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,550.0 | 3,600.0 | 3.76× faster |
| ix  | 1,024 elements | 2,187.1 | 580.8 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,052.8 | 279.2 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,500.0 | 3.77× faster |
| Arguments: searchsorted right | 8 elements | 1,170.0 | 310.0 | 3.77× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| ix  | 3 elements | 2,179.7 | 576.7 | 3.78× faster |
| identity | 2 × 2 | 1,717.0 | 454.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| copysign | 1,024 elements | 2,861.5 | 755.5 | 3.79× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 2,400.0 | 3.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,870.0 | 1,020.0 | 3.79× faster |
| moveaxis | 16 × 64 | 2,564.5 | 675.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| allclose | 1,024 elements | 22,613.5 | 5,935.5 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,250.0 | 1,900.0 | 3.82× faster |
| amax | 1,024 elements | 1,577.0 | 413.0 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,350.0 | 3,750.0 | 3.83× faster |
| ptp | 1,024 elements | 2,977.5 | 777.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| diff | 3 elements | 2,249.0 | 586.5 | 3.83× faster |
| intp | scalar 1,024 | 331.5 | 86.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| vstack | 3 elements | 2,594.0 | 672.5 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,020.7 | 264.2 | 3.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 850.0 | 220.0 | 3.86× faster |
| full like | 3 elements | 1,192.5 | 308.5 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,057.5 | 273.3 | 3.87× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,179.0 | 304.4 | 3.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D vector negation | pre-existing rows | 456.0 | 117.5 | 3.88× faster |
| eye | 2 × 2 | 1,451.5 | 374.0 | 3.88× faster |
| int64 | scalar 3 | 345.5 | 89.0 | 3.88× faster |
| intp | scalar 3 | 336.0 | 86.5 | 3.88× faster |
| trace | 32 × 32 | 1,335.5 | 343.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 37,000.0 | 9,500.0 | 3.89× faster |
| Array method: any | 3 elements | 1,402.5 | 360.0 | 3.90× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,935.0 | 3,570.0 | 3.90× faster |
| distance | 1,024 elements | 2,913.6 | 744.3 | 3.91× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,500.0 | 3.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,725.0 | 440.0 | 3.92× faster |
| integer operator.add | 1,024 elements, int64 | 1,162.9 | 296.5 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 785.0 | 200.0 | 3.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,950.0 | 750.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 1,900.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,061.7 | 268.9 | 3.95× faster |
| Output reuse: equal | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,200.0 | 4,100.0 | 3.95× faster |
| amin | 1,024 elements | 1,584.7 | 400.8 | 3.95× faster |
| Output reuse: sum | 512 × 3, float64 | 7,325.0 | 1,850.0 | 3.96× faster |
| take | 3 elements | 1,124.5 | 284.0 | 3.96× faster |
| cumsum | 1,024 elements | 4,200.5 | 1,058.5 | 3.97× faster |
| positive | 1,024 elements | 834.6 | 208.8 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 300.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 250.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,480.0 | 370.0 | 4.00× faster |
| stack | 1,024 elements | 3,263.9 | 813.8 | 4.01× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,365.0 | 340.0 | 4.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,200.0 | 4.02× faster |
| int64 | scalar 1,024 | 341.5 | 85.0 | 4.02× faster |
| linspace: endpoint=False | 512 samples | 5,590.0 | 1,390.0 | 4.02× faster |
| Array protocol: iter | 3 int64 elements | 610.1 | 151.7 | 4.02× faster |
| ravel multi index | 3 elements | 1,148.5 | 283.5 | 4.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| arange | 1,024 elements | 832.4 | 205.3 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,380.0 | 340.0 | 4.06× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,300.0 | 320.0 | 4.06× faster |
| rollaxis | 16 × 64 | 812.0 | 199.5 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 3,800.0 | 4.08× faster |
| rollaxis | 1 × 3 | 816.5 | 200.0 | 4.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,370.0 | 1,070.0 | 4.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 898.5 | 219.3 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 798.1 | 194.7 | 4.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 670.0 | 4.10× faster |
| Output reuse: less | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 3,500.0 | 4.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 1,120.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,830.0 | 930.0 | 4.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,500.0 | 4.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,900.0 | 4,100.0 | 4.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,435.0 | 590.0 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| determinant | 32 × 32 | 10,689.5 | 2,586.1 | 4.13× faster |
| trace | 1 × 3 | 1,268.0 | 306.5 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 3,500.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 1,700.0 | 4.15× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,910.0 | 460.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,580.0 | 380.0 | 4.16× faster |
| Output reuse: less equal | 8 × 3, float64 | 790.0 | 190.0 | 4.16× faster |
| Output reuse: greater equal | 8 × 3, float64 | 790.0 | 190.0 | 4.16× faster |
| broadcast arrays | 1,024 elements | 1,509.5 | 362.5 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 875.0 | 210.0 | 4.17× faster |
| full | 3 elements | 875.5 | 210.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,550.0 | 850.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 3,450.0 | 4.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,540.0 | 1,560.0 | 4.19× faster |
| identity | 32 × 32 | 2,235.5 | 533.0 | 4.19× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,700.0 | 3,500.0 | 4.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,500.0 | 4.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 3,450.0 | 4.20× faster |
| Output reuse: not equal | 8 × 3, float64 | 800.0 | 190.0 | 4.21× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,865.0 | 680.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 3,000.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 3,400.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,615.0 | 380.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 795.3 | 187.1 | 4.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,895.0 | 680.0 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,550.0 | 4.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.0 | 1,000.0 | 4.26× faster |
| meshgrid | two 32-element vectors | 14,356.0 | 3,361.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 1,800.0 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 796.8 | 186.2 | 4.28× faster |
| integer positive | 1,024 elements, int64 | 902.5 | 210.8 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 802.8 | 187.5 | 4.28× faster |
| linalg.det | 32 × 32 | 11,054.0 | 2,579.9 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: greater | 8 × 3, float64 | 815.0 | 190.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 794.1 | 184.8 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 831.7 | 193.5 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| isneginf | 1,024 elements | 2,649.5 | 615.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,800.0 | 3,200.0 | 4.31× faster |
| cross | 1,024 × 3 | 26,544.0 | 6,152.7 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 789.9 | 182.4 | 4.33× faster |
| 3D vector addition | existing row, tuple as right operand | 834.1 | 192.5 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| integer divide | 3 elements, int64 | 970.4 | 223.9 | 4.33× faster |
| broadcast arrays | 3 elements | 1,570.5 | 361.5 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 831.5 | 190.2 | 4.37× faster |
| integer true divide | 3 elements, int64 | 977.8 | 223.6 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 836.5 | 190.9 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 816.4 | 186.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,700.0 | 4.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,370.0 | 990.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 837.9 | 189.4 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| round | 1,024 elements | 1,495.9 | 337.7 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,000.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,600.0 | 4.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,955.0 | 440.0 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,435.0 | 4,595.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 792.2 | 177.6 | 4.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,650.0 | 3,500.0 | 4.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,470.0 | 1,670.0 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 823.4 | 184.0 | 4.47× faster |
| degrees | 1,024 elements | 2,009.4 | 448.7 | 4.48× faster |
| Array protocol: contains | 1,024 int64 elements | 2,408.3 | 537.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 1,650.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,566.0 | 348.0 | 4.50× faster |
| rad2deg | 1,024 elements | 2,022.6 | 449.3 | 4.50× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,750.0 | 4.51× faster |
| prod | 1,024 elements | 2,274.0 | 503.0 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 4,600.0 | 4.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,400.0 | 4,500.0 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,950.0 | 5,500.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as left operand | 845.3 | 185.7 | 4.55× faster |
| all | 1,024 elements | 3,336.9 | 733.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,700.0 | 4.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,840.0 | 1,720.0 | 4.56× faster |
| expand dims | 3 elements | 1,604.5 | 352.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,555.0 | 340.0 | 4.57× faster |
| around | 1,024 elements | 1,549.5 | 338.5 | 4.58× faster |
| vecdot | 3 elements | 857.0 | 187.0 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 3,400.0 | 4.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 3,400.0 | 4.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,400.0 | 5,100.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 1,600.0 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,090.0 | 1,760.0 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,800.0 | 4,300.0 | 4.60× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 3,100.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 830.8 | 179.9 | 4.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,100.0 | 4,350.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 4,350.0 | 4.64× faster |
| interp.unordered | 3 elements | 1,033.0 | 222.0 | 4.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,770.0 | 380.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,100.0 | 3,000.0 | 4.70× faster |
| interp | 3 elements | 1,065.0 | 226.5 | 4.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,660.0 | 565.0 | 4.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,550.0 | 3,300.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,700.0 | 4,800.0 | 4.73× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,845.0 | 390.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 1,900.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| broadcast shapes | 3 elements | 1,430.5 | 300.5 | 4.76× faster |
| diff | 1,024 elements | 3,186.0 | 669.0 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,270.0 | 680.0 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 4,800.0 | 4.81× faster |
| broadcast to | 1,024 elements | 2,446.5 | 507.5 | 4.82× faster |
| broadcast shapes | 1,024 elements | 1,448.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,200.0 | 4.83× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,300.0 | 4,200.0 | 4.83× faster |
| integer operator.positive | 1,024 elements, int64 | 962.8 | 199.2 | 4.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,370.0 | 490.0 | 4.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 2,700.0 | 4.85× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 2,700.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,405.0 | 700.0 | 4.86× faster |
| full like | 1,024 elements | 1,549.0 | 318.0 | 4.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.0 | 4,700.0 | 4.87× faster |
| nonzero | 1,024 elements | 4,656.5 | 955.5 | 4.87× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,875.0 | 1,820.0 | 4.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,390.0 | 490.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 2,700.0 | 4.89× faster |
| full | 1,024 elements | 1,234.5 | 252.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 4,800.0 | 4.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 3,100.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 1,800.0 | 4.94× faster |
| right shift | 1,024 elements | 1,897.9 | 383.4 | 4.95× faster |
| where | 3 elements | 950.3 | 191.6 | 4.96× faster |
| matmul | 3 elements | 960.3 | 193.6 | 4.96× faster |
| stack | 3 elements | 2,508.5 | 503.2 | 4.99× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,470.0 | 2,300.0 | 4.99× faster |
| integer operator.true divide | 3 elements, int64 | 1,012.2 | 202.7 | 4.99× faster |
| flatnonzero | 1,024 elements | 5,095.0 | 1,020.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 550.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: std | 512 × 3, float64 | 30,805.0 | 6,135.0 | 5.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 4,600.0 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,600.0 | 2,100.0 | 5.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,070.0 | 410.0 | 5.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,200.0 | 4,000.0 | 5.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 3,200.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| searchsorted | 1,024 elements | 16,081.0 | 3,162.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| isposinf | 1,024 elements | 3,271.0 | 641.5 | 5.10× faster |
| broadcast to | 3 elements | 2,534.5 | 497.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 4,100.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.0 | 4,000.0 | 5.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,500.0 | 4,000.0 | 5.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 4,000.0 | 5.12× faster |
| outer | 1,024 elements | 17,217.5 | 3,334.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,600.0 | 2,050.0 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,100.0 | 5.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 3,900.0 | 5.18× faster |
| searchsorted | 3 elements | 1,133.5 | 218.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,650.0 | 3,200.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,350.0 | 4,100.0 | 5.21× faster |
| Output reuse: radians | 512 × 3, float64 | 2,710.0 | 520.0 | 5.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,910.0 | 5,930.0 | 5.21× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 3,100.0 | 5.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,950.0 | 1,900.0 | 5.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,215.0 | 1,950.0 | 5.24× faster |
| Array protocol: repr | 1,024 int64 elements | 32,451.0 | 6,183.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 1,400.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,450.0 | 1,800.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,300.0 | 3,100.0 | 5.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,160.0 | 220.0 | 5.27× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,485.0 | 660.0 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 3,100.0 | 5.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,900.0 | 1,870.0 | 5.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,710.0 | 700.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,340.0 | 815.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,740.0 | 700.0 | 5.34× faster |
| hypot | 1,024 elements | 5,328.4 | 995.4 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,400.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,500.0 | 1,400.0 | 5.36× faster |
| integer operator.matmul | 3 elements, int64 | 900.8 | 168.0 | 5.36× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,725.0 | 5,730.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,630.0 | 490.0 | 5.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 3,100.0 | 5.39× faster |
| Arguments: std correction | 512 × 3, float64 | 30,560.0 | 5,665.0 | 5.39× faster |
| hstack | 1,024 elements | 2,404.2 | 445.6 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: unique equal nan | 512 elements | 15,230.0 | 2,820.0 | 5.40× faster |
| fabs | 1,024 elements | 2,597.0 | 479.5 | 5.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 3,100.0 | 5.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,890.0 | 1,450.0 | 5.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,450.0 | 1,000.0 | 5.45× faster |
| Output reuse: var | 512 × 3, float64 | 29,565.0 | 5,420.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| Arguments: var correction | 512 × 3, float64 | 29,665.0 | 5,420.0 | 5.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,225.0 | 770.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,500.0 | 1,180.0 | 5.51× faster |
| argmin | 3 elements | 1,119.0 | 202.5 | 5.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,350.0 | 5.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,000.0 | 540.0 | 5.56× faster |
| interp | 1,024 elements | 7,928.5 | 1,426.0 | 5.56× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,835.0 | 5,355.0 | 5.57× faster |
| Array method: mean | 1,024 elements | 2,788.5 | 498.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: take clip | 512 × 3, float64 | 6,560.0 | 1,170.0 | 5.61× faster |
| sum | 1,024 elements | 1,636.1 | 290.9 | 5.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: prod | 512 × 3, float64 | 6,700.0 | 1,190.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| random.randint | 1,024 elements | 12,322.0 | 2,185.0 | 5.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,950.0 | 700.0 | 5.64× faster |
| argmax | 3 elements | 1,076.5 | 190.0 | 5.67× faster |
| repeat | 3 elements | 1,141.0 | 200.5 | 5.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: mean | 512 × 3, float64 | 10,920.0 | 1,910.0 | 5.72× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,680.0 | 5,190.0 | 5.72× faster |
| 2D vector cross product | pre-existing rows | 476.5 | 83.2 | 5.73× faster |
| operator.right shift | 1,024 elements | 2,087.8 | 364.3 | 5.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,500.0 | 5.74× faster |
| zeros like: dtype=bool | 8 elements | 1,150.0 | 200.0 | 5.75× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,045.0 | 2,265.0 | 5.76× faster |
| left shift | 1,024 elements | 1,586.6 | 274.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 3,150.0 | 5.81× faster |
| argsort | 3 elements, non-monotonic | 1,272.5 | 219.0 | 5.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| meshgrid | two 3-element vectors | 12,736.0 | 2,149.0 | 5.93× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,890.0 | 3,350.0 | 5.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,100.0 | 3,200.0 | 5.97× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,655.0 | 3,120.0 | 5.98× faster |
| array split | 1,024 elements | 7,302.0 | 1,219.5 | 5.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,100.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,755.0 | 3,260.0 | 6.06× faster |
| around | 3 elements | 1,200.0 | 198.0 | 6.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,800.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,590.0 | 1,240.0 | 6.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,615.0 | 12,315.0 | 6.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 2,050.0 | 6.15× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,935.0 | 640.0 | 6.15× faster |
| Array method: sum | 3 elements | 708.9 | 115.1 | 6.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,130.0 | 670.0 | 6.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,700.0 | 12,260.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,500.0 | 1,700.0 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,500.0 | 1,700.0 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,500.0 | 1,700.0 | 6.18× faster |
| ravel multi index | 1,024 elements | 6,332.0 | 1,022.5 | 6.19× faster |
| zeros like: dtype=bool | 512 elements | 1,240.0 | 200.0 | 6.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,450.0 | 1,040.0 | 6.20× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,100.0 | 3,400.0 | 6.21× faster |
| Output reuse: stack | 512 × 3, float64 | 9,090.0 | 1,460.0 | 6.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,570.0 | 250.0 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,700.0 | 1,700.0 | 6.29× faster |
| deg2rad | 1,024 elements | 1,989.7 | 315.8 | 6.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,285.0 | 520.0 | 6.32× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,700.0 | 2,800.0 | 6.32× faster |
| split | 3 elements | 7,154.5 | 1,131.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| radians | 1,024 elements | 1,989.5 | 313.7 | 6.34× faster |
| split | 1,024 elements | 8,098.0 | 1,276.0 | 6.35× faster |
| array | 1,024 elements | 36,638.5 | 5,753.9 | 6.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,760.0 | 1,050.0 | 6.44× faster |
| operator.left shift | 1,024 elements | 1,716.3 | 265.1 | 6.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,110.0 | 480.0 | 6.48× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,995.0 | 10,470.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,900.0 | 600.0 | 6.50× faster |
| zeros like: dtype=float | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| zeros like: dtype=int | 8 elements | 1,305.0 | 200.0 | 6.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,940.0 | 10,710.0 | 6.53× faster |
| Output reuse: round | 8 × 3, float64 | 1,180.0 | 180.0 | 6.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,095.0 | 1,080.0 | 6.57× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 600.0 | 6.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,275.0 | 950.0 | 6.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,600.0 | 1,600.0 | 6.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,300.0 | 4,100.0 | 6.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,150.0 | 470.0 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,685.0 | 4,570.0 | 6.71× faster |
| argwhere | 1,024 elements | 7,435.3 | 1,102.9 | 6.74× faster |
| nansum | 1,024 elements, finite/NaN | 9,869.5 | 1,463.5 | 6.74× faster |
| Array method: all | 3 elements | 1,427.6 | 211.5 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,430.0 | 360.0 | 6.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,430.0 | 360.0 | 6.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,150.0 | 910.0 | 6.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| operator.matmul | 3 elements | 990.5 | 145.0 | 6.83× faster |
| zeros like: dtype=int | 512 elements | 1,505.0 | 220.0 | 6.84× faster |
| array split | 3 elements | 6,913.5 | 999.0 | 6.92× faster |
| ones | 1,024 elements | 1,261.2 | 180.8 | 6.98× faster |
| Array method: mean | 3 elements | 2,349.5 | 336.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Array method: any | 1,024 elements | 2,538.0 | 362.5 | 7.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,500.0 | 4,920.0 | 7.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,500.0 | 7.03× faster |
| Arguments: unique options | 512 elements | 35,615.0 | 5,045.0 | 7.06× faster |
| std | 1,024 elements | 12,884.5 | 1,815.0 | 7.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,150.0 | 1,000.0 | 7.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,400.0 | 3,550.0 | 7.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,155.0 | 720.0 | 7.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,305.0 | 460.0 | 7.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,470.0 | 890.0 | 7.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,510.0 | 880.0 | 7.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,400.0 | 4,100.0 | 7.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,450.0 | 600.0 | 7.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,700.0 | 3,600.0 | 7.42× faster |
| sin | 1,024 elements | 4,200.8 | 566.4 | 7.42× faster |
| cos | 1,024 elements | 4,311.2 | 580.6 | 7.43× faster |
| ones like | 3 elements | 1,408.5 | 189.5 | 7.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,680.0 | 360.0 | 7.44× faster |
| Output reuse: sum | 8 × 3, float64 | 2,165.0 | 290.0 | 7.47× faster |
| round | 3 elements | 1,075.4 | 143.9 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,755.0 | 1,030.0 | 7.53× faster |
| Output reuse: prod | 8 × 3, float64 | 2,110.0 | 280.0 | 7.54× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,921.0 | 3,437.5 | 7.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,600.0 | 3,650.0 | 7.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 334,955.0 | 44,245.0 | 7.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,900.0 | 250.0 | 7.60× faster |
| zeros like | 1,024 elements | 1,379.9 | 180.9 | 7.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| cumsum | 3 elements | 1,542.5 | 200.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,350.0 | 430.0 | 7.79× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,327.5 | 2,732.0 | 7.81× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,265.0 | 670.0 | 7.86× faster |
| inner | 3 elements | 1,063.0 | 135.0 | 7.87× faster |
| prod | 3 elements | 1,283.5 | 162.5 | 7.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| ones like | 1,024 elements | 1,896.0 | 236.0 | 8.03× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,255.0 | 280.0 | 8.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,035.0 | 620.0 | 8.12× faster |
| ones | 3 elements | 957.0 | 117.7 | 8.13× faster |
| isneginf | 3 elements | 1,459.5 | 178.5 | 8.18× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 260.0 | 8.19× faster |
| Arguments: interp period | 8 elements | 11,495.0 | 1,400.0 | 8.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.0 | 1,700.0 | 8.24× faster |
| indices | 2 × 2 | 2,973.0 | 361.0 | 8.24× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,460.0 | 420.0 | 8.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,305.0 | 2,945.0 | 8.25× faster |
| any | 3 elements | 2,142.5 | 257.0 | 8.34× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,090.0 | 250.0 | 8.36× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,275.0 | 630.0 | 8.37× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| unique: return index | 8 elements | 5,870.0 | 690.0 | 8.51× faster |
| diagflat | 32 elements | 5,158.5 | 605.5 | 8.52× faster |
| random.uniform | 3 elements | 2,074.0 | 243.0 | 8.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,165.0 | 600.0 | 8.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| clip | 3 elements | 2,113.7 | 243.9 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,820.0 | 210.0 | 8.67× faster |
| repeat | 1,024 elements | 7,100.0 | 818.5 | 8.67× faster |
| zeros like | 3 elements | 1,089.8 | 125.4 | 8.69× faster |
| linspace | 1,024 elements | 6,718.9 | 767.9 | 8.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,690.0 | 650.0 | 8.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,600.0 | 8.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,030.0 | 3,505.0 | 8.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,800.0 | 2,800.0 | 8.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 450.0 | 8.89× faster |
| mean | 1,024 elements | 3,452.0 | 387.5 | 8.91× faster |
| ptp | 3 elements | 2,191.0 | 245.5 | 8.92× faster |
| Output reuse: all | 8 × 3, float64 | 2,330.0 | 260.0 | 8.96× faster |
| hstack | 3 elements | 1,744.6 | 193.3 | 9.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,350.0 | 2,800.0 | 9.05× faster |
| tile | 1,024 elements | 3,693.0 | 400.0 | 9.23× faster |
| 3D vector dot product | pre-existing rows | 759.7 | 82.1 | 9.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,830.0 | 630.0 | 9.25× faster |
| Output reuse: any | 8 × 3, float64 | 2,440.0 | 260.0 | 9.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,205.0 | 6,095.0 | 9.39× faster |
| dot | 3 elements | 755.5 | 80.3 | 9.41× faster |
| amax | 3 elements | 1,328.7 | 140.6 | 9.45× faster |
| interp.periodic | 3 elements | 11,978.0 | 1,265.0 | 9.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| amin | 3 elements | 1,337.6 | 140.7 | 9.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,385.0 | 6,440.0 | 9.53× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,390.0 | 6,020.0 | 9.53× faster |
| outer | 3 elements | 2,310.5 | 241.5 | 9.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,110.0 | 220.0 | 9.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,705.0 | 6,285.0 | 9.66× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,555.0 | 160.0 | 9.72× faster |
| 2D vector dot product | pre-existing rows | 772.1 | 79.3 | 9.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,870.0 | 600.0 | 9.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,170.0 | 6,215.0 | 9.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,880.0 | 6,160.0 | 9.88× faster |
| linspace: dtype=float64 | 8 samples | 5,940.0 | 600.0 | 9.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,505.0 | 6,065.0 | 9.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,910.0 | 490.0 | 10.02× faster |
| diagflat | 3 elements | 4,814.5 | 478.0 | 10.07× faster |
| Output reuse: take | 512 × 3, float64 | 6,460.0 | 640.0 | 10.09× faster |
| tan | 1,024 elements | 6,172.4 | 607.3 | 10.16× faster |
| cumprod | 3 elements | 1,474.1 | 144.8 | 10.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,500.0 | 2,280.0 | 10.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,500.0 | 1,600.0 | 10.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,925.0 | 1,910.0 | 10.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,585.0 | 5,685.0 | 10.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,330.0 | 1,930.0 | 10.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,600.0 | 10.56× faster |
| linspace: dtype=int64 | 8 samples | 7,950.0 | 750.0 | 10.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,600.0 | 10.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,880.0 | 550.0 | 10.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,200.0 | 1,500.0 | 10.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,100.0 | 2,600.0 | 10.81× faster |
| arccos | 1,024 elements | 6,704.8 | 620.1 | 10.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,060.0 | 650.0 | 10.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,290.0 | 210.0 | 10.90× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,000.0 | 5,100.0 | 10.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,200.0 | 5,000.0 | 11.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 2,100.0 | 11.05× faster |
| sum | 3 elements | 1,370.6 | 123.7 | 11.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,370.0 | 210.0 | 11.29× faster |
| isposinf | 3 elements | 1,957.5 | 173.0 | 11.32× faster |
| Output reuse: all | 512 × 3, float64 | 10,330.0 | 910.0 | 11.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,650.0 | 2,700.0 | 11.35× faster |
| squared length | 3 elements | 821.3 | 71.2 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,050.0 | 1,300.0 | 11.58× faster |
| linspace: dtype=bool | 8 samples | 6,720.0 | 580.0 | 11.59× faster |
| unique: axis=0, return counts | 512 × 2 | 239,560.0 | 20,535.0 | 11.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,910.0 | 420.0 | 11.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,930.0 | 420.0 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,250.0 | 1,200.0 | 11.88× faster |
| 3D vector squared length | pre-existing rows | 848.4 | 71.3 | 11.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,500.0 | 1,300.0 | 11.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 2,050.0 | 12.00× faster |
| 2D vector squared length | pre-existing rows | 838.7 | 69.7 | 12.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,970.0 | 160.0 | 12.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,350.0 | 1,000.0 | 12.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,705.0 | 300.0 | 12.35× faster |
| nansum | 3 elements, finite/NaN | 4,203.0 | 339.0 | 12.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,650.0 | 1,500.0 | 12.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,730.0 | 300.0 | 12.43× faster |
| unique: axis=0, return index | 512 × 2 | 255,535.0 | 20,540.0 | 12.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,880.0 | 230.0 | 12.52× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 275,310.0 | 21,405.0 | 12.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,760.0 | 290.0 | 12.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,400.0 | 1,250.0 | 13.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,670.0 | 1,420.0 | 13.15× faster |
| unravel index | 1,024 elements | 15,359.5 | 1,143.0 | 13.44× faster |
| linspace: retstep=True | 8 samples | 5,790.0 | 430.0 | 13.47× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,680.0 | 570.0 | 13.47× faster |
| any | 1,024 elements | 3,475.0 | 256.5 | 13.55× faster |
| mean | 3 elements | 3,012.5 | 221.0 | 13.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 1,100.0 | 14.09× faster |
| random.seed | seed value | 1,404.5 | 99.0 | 14.19× faster |
| tile | 3 elements | 3,076.0 | 214.5 | 14.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| all | 3 elements | 2,038.8 | 141.5 | 14.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 900.0 | 14.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| linspace: endpoint=False | 8 samples | 5,765.0 | 390.0 | 14.78× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,320.0 | 1,840.0 | 14.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,585.0 | 4,130.0 | 14.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,195.0 | 4,000.0 | 15.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,420.0 | 3,990.0 | 15.39× faster |
| distance | 3 elements | 2,156.8 | 139.4 | 15.47× faster |
| roll | 1,024 elements | 9,024.5 | 579.5 | 15.57× faster |
| 3D vector distance | pre-existing rows | 2,176.9 | 139.2 | 15.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,845.0 | 3,930.0 | 15.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,180.0 | 200.0 | 15.90× faster |
| 2D vector distance | pre-existing rows | 2,184.5 | 137.1 | 15.93× faster |
| linalg.norm | 3 elements | 1,467.3 | 91.2 | 16.09× faster |
| determinant | 3 × 3 | 2,924.7 | 180.9 | 16.17× faster |
| squared distance | 3 elements | 1,427.9 | 87.8 | 16.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,700.0 | 900.0 | 16.33× faster |
| linalg.det | 3 × 3 | 2,959.7 | 180.8 | 16.37× faster |
| argwhere | 3 elements | 2,566.4 | 156.6 | 16.39× faster |
| 3D vector squared distance | pre-existing rows | 1,443.0 | 87.8 | 16.44× faster |
| 3D vector length (norm) | pre-existing rows | 1,501.2 | 90.2 | 16.64× faster |
| 2D vector length (norm) | pre-existing rows | 1,474.3 | 88.3 | 16.70× faster |
| random.randint | 3 elements | 5,049.5 | 300.5 | 16.80× faster |
| 2D vector squared distance | pre-existing rows | 1,439.6 | 85.5 | 16.84× faster |
| Output reuse: mean | 8 × 3, float64 | 5,145.0 | 300.0 | 17.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,800.0 | 850.0 | 17.41× faster |
| unique | 1,024 elements | 13,808.0 | 789.6 | 17.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| in-place mod | 1,024 elements | 9,100.0 | 500.0 | 18.20× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,050.0 | 220.0 | 18.41× faster |
| Output reuse: var | 8 × 3, float64 | 12,170.0 | 660.0 | 18.44× faster |
| nanmin | 3 elements, finite/NaN | 3,034.5 | 163.0 | 18.62× faster |
| Output reuse: std | 8 × 3, float64 | 12,880.0 | 690.0 | 18.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,000.0 | 800.0 | 18.75× faster |
| normalize | 3 elements | 2,414.6 | 127.9 | 18.88× faster |
| unique: return counts | 8 elements | 11,105.0 | 585.0 | 18.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,250.0 | 800.0 | 19.06× faster |
| roll | 3 elements | 8,085.5 | 423.5 | 19.09× faster |
| Output reuse: any | 512 × 3, float64 | 9,810.0 | 510.0 | 19.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 800.0 | 19.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 300.0 | 19.33× faster |
| 3D vector normalization | pre-existing rows | 2,488.2 | 128.1 | 19.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,870.0 | 3,830.0 | 19.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,800.0 | 800.0 | 19.75× faster |
| nanmax | 3 elements, finite/NaN | 3,052.0 | 154.0 | 19.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,900.0 | 700.0 | 19.86× faster |
| 2D vector normalization | pre-existing rows | 2,496.1 | 125.7 | 19.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,200.0 | 800.0 | 20.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,365.0 | 560.0 | 20.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,250.0 | 700.0 | 20.36× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,690.0 | 230.0 | 20.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,345.0 | 750.0 | 20.46× faster |
| linspace | 3 elements | 5,329.6 | 259.4 | 20.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,400.0 | 700.0 | 20.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,810.0 | 2,810.0 | 20.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,850.0 | 800.0 | 21.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,750.0 | 600.0 | 21.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 6,400.0 | 300.0 | 21.33× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,430.0 | 810.0 | 21.52× faster |
| Arguments: unique equal nan | 8 elements | 10,620.0 | 490.0 | 21.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,290.0 | 290.0 | 21.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,050.0 | 600.0 | 21.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,530.0 | 3,500.0 | 21.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,920.0 | 3,745.0 | 22.14× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,975.0 | 2,570.0 | 22.17× faster |
| Arguments: var correction | 8 × 3, float64 | 11,310.0 | 510.0 | 22.18× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,865.0 | 925.0 | 22.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,885.0 | 2,550.0 | 22.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,100.0 | 700.0 | 23.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,955.0 | 3,605.0 | 23.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,940.0 | 510.0 | 23.41× faster |
| Arguments: unique options | 8 elements | 20,000.0 | 850.0 | 23.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.0 | 550.0 | 23.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,160.0 | 2,450.0 | 23.74× faster |
| Arguments: std correction | 8 × 3, float64 | 11,810.0 | 470.0 | 25.13× faster |
| Array protocol: contains | 3 int64 elements | 1,764.1 | 69.7 | 25.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,020.0 | 460.0 | 26.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,420.0 | 430.0 | 26.56× faster |
| unique | 3 elements | 7,800.0 | 275.5 | 28.31× faster |
| isclose | 3 elements | 15,885.0 | 434.5 | 36.56× faster |
| std | 3 elements | 10,976.5 | 300.0 | 36.59× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,390.0 | 1,010.0 | 45.93× faster |
| unique: axis=0, return index | 8 × 2 | 35,475.0 | 700.0 | 50.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,975.0 | 965.0 | 55.93× faster |
| unique: axis=0, return counts | 8 × 2 | 42,120.0 | 690.0 | 61.04× faster |
| allclose | 3 elements | 17,841.0 | 263.0 | 67.84× faster |
| cross | 3 elements | 17,459.5 | 137.8 | 126.70× faster |
| 3D vector cross product | pre-existing rows | 17,943.0 | 137.4 | 130.59× faster |
| Array protocol: repr | 3 int64 elements | 21,484.0 | 104.0 | 206.58× faster |
| coplanar | 4 points | 23,466.5 | 70.0 | 335.24× faster |
| coplanar | 1,024 points | 1,507,623.5 | 2,103.0 | 716.89× faster |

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
