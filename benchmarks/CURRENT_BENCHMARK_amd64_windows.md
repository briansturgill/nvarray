# nvarray full benchmark (amd64, windows)

**2026-12-16 05:17 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.35× faster** · Average nvarray vs NumPy: **5.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 98.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 98.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 95.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.4 | 51.1 | 1.01× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,750.0 | 25,980.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 50.4 | 50.3 | 1.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,850.0 | 9,790.0 | 1.01× faster |
| Array method: tobytes | 3 elements | 98.4 | 96.8 | 1.02× faster |
| Output reuse: exp | 512 × 3, float64 | 7,420.0 | 7,230.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,950.0 | 11,530.0 | 1.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,645.0 | 25,705.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,590.0 | 18,855.0 | 1.04× faster |
| Array method: tolist | 3 elements | 124.5 | 119.6 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,015.0 | 12,480.0 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 7,785.0 | 7,450.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 235.8 | 224.5 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,500.0 | 8,960.0 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,390.0 | 7,880.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,045.0 | 8,350.0 | 1.08× faster |
| log2 | 1,024 elements | 9,025.5 | 8,201.0 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,650.0 | 8,760.0 | 1.10× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,870.0 | 7,130.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,426.5 | 5,693.0 | 1.13× faster |
| log10 | 1,024 elements | 6,047.0 | 5,350.5 | 1.13× faster |
| sinh | 1,024 elements | 8,780.5 | 7,742.5 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 6,555.0 | 5,780.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,072.0 | 15,044.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 317.2 | 279.2 | 1.14× faster |
| log | 1,024 elements | 5,709.5 | 5,021.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,086.0 | 78,765.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,224.5 | 67,297.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,905.0 | 64,047.5 | 1.15× faster |
| arcsinh | 1,024 elements | 19,586.5 | 16,822.5 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 4,495.0 | 3,860.0 | 1.16× faster |
| sin out | 512 elements | 2,835.0 | 2,420.0 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,669.9 | 2,268.6 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,540.0 | 1,295.0 | 1.19× faster |
| exp | 1,024 elements | 5,714.5 | 4,802.5 | 1.19× faster |
| arcsin | 1,024 elements | 7,206.0 | 6,052.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,887.0 | 46,932.5 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 255.5 | 212.5 | 1.20× faster |
| Array method: transpose | 3 elements | 257.0 | 213.0 | 1.21× faster |
| arctan | 1,024 elements | 6,082.0 | 4,969.5 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 213.6 | 173.3 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.5 | 170.0 | 1.24× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.0 | 670.0 | 1.24× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,185.0 | 10,450.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,260.0 | 10,435.0 | 1.27× faster |
| log1p | 1,024 elements | 8,995.0 | 7,075.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.5 | 134.5 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 610.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 4,900.0 | 3,670.0 | 1.34× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,650.0 | 1.36× faster |
| fmin | 1,024 elements | 935.5 | 687.0 | 1.36× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,710.0 | 1,990.0 | 1.36× faster |
| fmin.different | 1,024 elements | 882.0 | 645.0 | 1.37× faster |
| Array method: reshape | 3 elements | 210.2 | 153.7 | 1.37× faster |
| maximum | 1,024 elements | 801.7 | 585.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,310.0 | 1,630.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| divide | 1,024 elements | 1,026.4 | 720.8 | 1.42× faster |
| fmax | 1,024 elements | 971.0 | 680.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,205.0 | 840.0 | 1.43× faster |
| true divide | 1,024 elements | 1,028.5 | 716.7 | 1.44× faster |
| minimum | 1,024 elements | 834.2 | 581.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| ceil | 1,024 elements | 699.9 | 485.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,130.0 | 2,860.0 | 1.44× faster |
| logical not | 1,024 elements | 1,151.6 | 793.7 | 1.45× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| float64 | scalar 3 | 142.5 | 97.0 | 1.47× faster |
| iterable | 3 elements | 133.0 | 90.5 | 1.47× faster |
| integer maximum | 1,024 elements, int64 | 821.9 | 558.9 | 1.47× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| float64 | scalar 1,024 | 142.5 | 96.5 | 1.48× faster |
| log | 3 elements | 425.5 | 286.0 | 1.49× faster |
| floor | 1,024 elements | 697.0 | 465.5 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| isnan | 1,024 elements | 743.5 | 495.0 | 1.50× faster |
| iterable | 1,024 elements | 130.0 | 86.5 | 1.50× faster |
| integer minimum | 1,024 elements, int64 | 812.8 | 539.5 | 1.51× faster |
| trunc | 1,024 elements | 790.5 | 524.5 | 1.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,440.0 | 16,800.0 | 1.51× faster |
| pow | 3 elements | 486.7 | 320.8 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 435.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,300.0 | 1.52× faster |
| power | 3 elements | 485.6 | 318.9 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,260.0 | 825.0 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,590.0 | 1,040.0 | 1.53× faster |
| sqrt | 1,024 elements | 1,187.9 | 774.4 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 3,400.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,160.0 | 17,830.0 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.0 | 880.0 | 1.58× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,679.6 | 2,327.1 | 1.58× faster |
| add | 3 elements | 427.9 | 269.6 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 525.0 | 330.0 | 1.59× faster |
| sqrt out | 512 elements | 770.0 | 480.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 920.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 144.9 | 90.0 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 8,700.0 | 5,400.0 | 1.61× faster |
| Array method: ravel | 3 elements | 146.7 | 90.7 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 3,500.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 505.0 | 310.0 | 1.63× faster |
| negative | 1,024 elements | 669.9 | 410.7 | 1.63× faster |
| multiply | 3 elements | 430.6 | 263.9 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| atleast 1d | 3 elements | 301.5 | 184.5 | 1.63× faster |
| frombuffer.writable | 3 elements | 272.0 | 166.0 | 1.64× faster |
| absolute | 1,024 elements | 695.5 | 423.9 | 1.64× faster |
| atleast 1d | 1,024 elements | 303.0 | 184.5 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 274.5 | 167.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 750.0 | 1.67× faster |
| remainder | 3 elements | 463.9 | 276.8 | 1.68× faster |
| mod | 3 elements | 464.7 | 277.1 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,800.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,515.0 | 7,425.0 | 1.69× faster |
| subtract | 3 elements | 433.3 | 256.2 | 1.69× faster |
| where(condition): 1d | 8 elements | 390.0 | 230.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,000.0 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.0 | 3,700.0 | 1.70× faster |
| sign | 1,024 elements | 1,578.0 | 923.9 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 620.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,900.0 | 14,500.0 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 790.0 | 460.0 | 1.72× faster |
| nvarray | 3 elements | 193.5 | 112.6 | 1.72× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,725.0 | 1,000.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 13,500.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,230.0 | 3,560.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,037.4 | 2,306.9 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,890.0 | 1,650.0 | 1.75× faster |
| zeros | 3 elements | 185.2 | 105.3 | 1.76× faster |
| around.decimals | 1,024 elements | 4,132.0 | 2,348.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,650.0 | 14,500.0 | 1.77× faster |
| empty | 3 elements | 190.7 | 107.7 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,800.0 | 13,950.0 | 1.78× faster |
| flip | 3 elements | 501.0 | 281.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,100.0 | 14,100.0 | 1.78× faster |
| round.decimals | 1,024 elements | 4,216.0 | 2,367.0 | 1.78× faster |
| flip | 1,024 elements | 502.5 | 282.0 | 1.78× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 370.0 | 1.78× faster |
| trunc | 3 elements | 413.0 | 231.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 3,450.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 560.0 | 1.80× faster |
| fabs | 3 elements | 426.5 | 236.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,672.4 | 1,476.6 | 1.81× faster |
| isfinite | 1,024 elements | 812.0 | 448.5 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,670.4 | 3,679.2 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,450.0 | 1,900.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| zeros | 1,024 elements | 321.7 | 176.2 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 1,053.3 | 574.5 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,659.7 | 1,450.6 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 3,050.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,000.0 | 13,600.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,750.0 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,060.0 | 14,160.0 | 1.84× faster |
| ndim | 1,024 elements | 221.0 | 120.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,800.0 | 1.84× faster |
| Output reuse: isinf | 512 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,125.0 | 14,150.0 | 1.85× faster |
| logical and | 1,024 elements | 1,582.3 | 855.8 | 1.85× faster |
| true divide | 3 elements | 416.0 | 224.8 | 1.85× faster |
| floor divide | 3 elements | 469.4 | 253.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| fmin | 3 elements | 490.0 | 264.5 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,612.4 | 870.2 | 1.85× faster |
| interp.periodic | 1,024 elements | 51,692.5 | 27,862.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,100.0 | 1.86× faster |
| fmax | 3 elements | 490.5 | 264.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 465.0 | 250.0 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 670.0 | 360.0 | 1.86× faster |
| ndim | 3 elements | 223.0 | 119.5 | 1.87× faster |
| var | 1,024 elements | 12,893.5 | 6,908.0 | 1.87× faster |
| integer remainder | 1,024 elements, int64 | 8,194.3 | 4,387.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,800.0 | 1.87× faster |
| Output reuse: isfinite | 512 × 3, float64 | 710.0 | 380.0 | 1.87× faster |
| integer mod | 1,024 elements, int64 | 8,135.8 | 4,350.3 | 1.87× faster |
| divide | 3 elements | 418.3 | 223.3 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 430.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,047.9 | 555.8 | 1.89× faster |
| integer abs | 1,024 elements, int64 | 1,077.7 | 571.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,150.0 | 5,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| empty like | 3 elements | 333.5 | 176.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,722.8 | 1,431.7 | 1.90× faster |
| abs | 1,024 elements | 699.4 | 367.7 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 474.5 | 249.2 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Array method: min | 1,024 elements | 897.5 | 470.7 | 1.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,500.0 | 11,800.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,624.6 | 1,896.9 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,165.0 | 14,215.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,400.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 5,800.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,900.0 | 1.92× faster |
| size | 3 elements | 256.0 | 133.0 | 1.92× faster |
| size | 1,024 elements | 256.5 | 133.0 | 1.93× faster |
| square | 3 elements | 431.5 | 223.5 | 1.93× faster |
| mod | 1,024 elements | 14,964.5 | 7,740.2 | 1.93× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,465.0 | 6,960.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 475.3 | 245.5 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,030.0 | 14,400.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,500.0 | 13,100.0 | 1.95× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| 3D vector addition | pre-existing rows | 474.7 | 243.4 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,050.0 | 3,100.0 | 1.95× faster |
| isscalar | 1,024 elements | 658.5 | 337.0 | 1.95× faster |
| remainder | 1,024 elements | 14,957.0 | 7,647.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,350.0 | 12,950.0 | 1.96× faster |
| add | 1,024 elements | 797.2 | 406.4 | 1.96× faster |
| 2D vector addition | pre-existing rows | 475.1 | 241.8 | 1.96× faster |
| arcsinh | 3 elements | 464.0 | 236.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 3,000.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,550.0 | 1,800.0 | 1.97× faster |
| nvarray | 1,024 elements | 334.6 | 169.5 | 1.97× faster |
| isscalar | 3 elements | 661.5 | 335.0 | 1.97× faster |
| in-place mod | 1,024 elements | 8,700.0 | 4,400.0 | 1.98× faster |
| less | 1,024 elements | 736.2 | 371.9 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,750.0 | 12,500.0 | 1.98× faster |
| Array method: max | 1,024 elements | 899.7 | 453.5 | 1.98× faster |
| empty | 1,024 elements | 237.7 | 119.8 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,300.0 | 12,700.0 | 1.99× faster |
| not equal | 1,024 elements | 746.6 | 374.2 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 481.3 | 241.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 410.0 | 205.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| integer add | 3 elements, int64 | 419.2 | 208.4 | 2.01× faster |
| logical xor | 3 elements | 430.3 | 213.9 | 2.01× faster |
| signbit | 1,024 elements | 781.0 | 388.0 | 2.01× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,330.0 | 660.0 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,380.0 | 1,180.0 | 2.02× faster |
| less equal | 1,024 elements | 756.9 | 375.1 | 2.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 2,000.0 | 2.02× faster |
| multiply | 1,024 elements | 820.2 | 404.5 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 445.6 | 219.3 | 2.03× faster |
| sinh | 3 elements | 435.0 | 214.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,800.0 | 12,150.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 460.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.0 | 11,400.0 | 2.04× faster |
| fromiter | 3 elements | 666.0 | 325.5 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 2,150.0 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 481.3 | 235.1 | 2.05× faster |
| expm1 | 3 elements | 430.0 | 210.0 | 2.05× faster |
| fmin.different | 3 elements | 454.0 | 221.5 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| var | 3 elements | 10,685.0 | 5,196.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 2,650.0 | 2.06× faster |
| rint | 3 elements | 413.5 | 201.0 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 1,030.0 | 500.0 | 2.06× faster |
| subtract | 1,024 elements | 815.2 | 395.6 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,800.0 | 12,000.0 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,225.4 | 3,978.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,430.0 | 2,620.0 | 2.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,385.0 | 15,120.0 | 2.08× faster |
| arcsin | 3 elements | 432.0 | 208.0 | 2.08× faster |
| Arguments: fromiter count | 8 Python integers | 790.0 | 380.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 427.9 | 205.7 | 2.08× faster |
| log1p | 3 elements | 415.5 | 199.5 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| Array method: copy | 3 elements | 269.1 | 129.1 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,500.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| power | 1,024 elements | 18,050.0 | 8,627.8 | 2.09× faster |
| Array method: flatten | 3 elements | 280.5 | 134.0 | 2.09× faster |
| greater | 1,024 elements | 740.1 | 352.5 | 2.10× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,025.0 | 1,440.0 | 2.10× faster |
| exp | 3 elements | 431.0 | 205.0 | 2.10× faster |
| normalize | 1,024 elements | 3,442.5 | 1,637.0 | 2.10× faster |
| pow | 1,024 elements | 18,196.0 | 8,637.6 | 2.11× faster |
| logical or | 3 elements | 439.6 | 208.6 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,700.0 | 11,700.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,878.0 | 6,562.4 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,020.0 | 480.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,950.0 | 2.14× faster |
| left shift | 3 elements | 426.5 | 199.6 | 2.14× faster |
| greater equal | 1,024 elements | 740.9 | 346.7 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 431.5 | 201.6 | 2.14× faster |
| right shift | 3 elements | 424.3 | 198.1 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| log2 | 3 elements | 440.0 | 205.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| equal | 1,024 elements | 743.8 | 345.3 | 2.15× faster |
| array | 3 elements | 412.3 | 191.4 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 5,671.9 | 2,625.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 660.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,850.0 | 9,600.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,300.0 | 5,200.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| square | 1,024 elements | 809.5 | 370.5 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,880.0 | 2,230.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,750.0 | 9,000.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| log10 | 3 elements | 445.5 | 202.5 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,850.0 | 840.0 | 2.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,820.0 | 1,280.0 | 2.20× faster |
| isinf | 1,024 elements | 776.5 | 351.0 | 2.21× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.0 | 650.0 | 2.22× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| Output reuse: amin | 512 × 3, float64 | 15,670.0 | 7,060.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| arctan2 | 3 elements | 466.5 | 209.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 8,700.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,300.0 | 9,100.0 | 2.23× faster |
| deg2rad | 3 elements | 372.8 | 167.1 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 3,400.0 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| argmax | 1,024 elements | 1,324.5 | 592.5 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 3,300.0 | 2.24× faster |
| integer subtract | 3 elements, int64 | 430.6 | 192.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 12,200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,800.0 | 9,700.0 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,260.0 | 560.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 480.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 2,550.0 | 2.25× faster |
| atleast 2d | 3 elements | 614.0 | 272.0 | 2.26× faster |
| integer pow | 3 elements, int64 | 420.8 | 186.3 | 2.26× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| round.decimals | 3 elements | 2,534.5 | 1,121.5 | 2.26× faster |
| cumprod | 1,024 elements | 4,905.9 | 2,170.8 | 2.26× faster |
| Output reuse: amax | 512 × 3, float64 | 16,075.0 | 7,110.0 | 2.26× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| rad2deg | 3 elements | 393.4 | 173.9 | 2.26× faster |
| integer less | 1,024 elements, int64 | 810.0 | 358.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,400.0 | 9,000.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 806.5 | 355.6 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,300.0 | 12,000.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,150.0 | 4,900.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer power | 3 elements, int64 | 424.0 | 186.1 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,400.0 | 12,900.0 | 2.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,710.0 | 750.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| bitwise xor | 3 elements | 425.8 | 186.6 | 2.28× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| signbit | 3 elements | 428.0 | 187.0 | 2.29× faster |
| arctan | 3 elements | 439.5 | 192.0 | 2.29× faster |
| bincount | 3 elements | 510.0 | 222.5 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,350.0 | 12,800.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| floor divide | 1,024 elements | 15,091.0 | 6,567.5 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 440.7 | 191.6 | 2.30× faster |
| sqrt out | 8 elements | 380.0 | 165.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 441.0 | 191.4 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,300.0 | 4,900.0 | 2.31× faster |
| degrees | 3 elements | 373.5 | 161.7 | 2.31× faster |
| radians | 3 elements | 413.0 | 178.8 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,300.0 | 9,200.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| frombuffer | 3 elements | 289.5 | 125.0 | 2.32× faster |
| integer less equal | 1,024 elements, int64 | 822.1 | 354.6 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,550.0 | 12,300.0 | 2.32× faster |
| matmul | 1,024 elements | 1,129.1 | 486.1 | 2.32× faster |
| atleast 2d | 1,024 elements | 636.5 | 274.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,850.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,850.0 | 2.32× faster |
| isnan | 3 elements | 439.5 | 189.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,200.0 | 9,100.0 | 2.33× faster |
| dot | 1,024 elements | 871.3 | 373.9 | 2.33× faster |
| integer greater equal | 1,024 elements, int64 | 827.4 | 354.8 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Array method: astype | 1,024 elements | 1,025.4 | 438.5 | 2.34× faster |
| frombuffer | 1,024 elements | 285.5 | 122.0 | 2.34× faster |
| rint | 1,024 elements | 796.5 | 340.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,650.0 | 12,200.0 | 2.35× faster |
| integer pow | 1,024 elements, int64 | 2,185.9 | 930.6 | 2.35× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,950.0 | 12,300.0 | 2.35× faster |
| bitwise and | 3 elements | 435.9 | 184.9 | 2.36× faster |
| copy | 3 elements | 585.0 | 248.0 | 2.36× faster |
| integer negative | 1,024 elements, int64 | 671.4 | 284.5 | 2.36× faster |
| integer less | 3 elements, int64 | 427.0 | 180.7 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 473.2 | 200.2 | 2.36× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| isfinite | 3 elements | 441.0 | 186.5 | 2.36× faster |
| integer less equal | 3 elements, int64 | 428.3 | 180.9 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 433.8 | 183.2 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer not equal | 3 elements, int64 | 427.3 | 179.9 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,850.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 740.0 | 2.38× faster |
| integer greater | 3 elements, int64 | 431.3 | 180.9 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,194.9 | 920.5 | 2.38× faster |
| Array method: astype | 3 elements | 364.7 | 152.7 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,650.0 | 690.0 | 2.39× faster |
| integer equal | 3 elements, int64 | 427.4 | 178.7 | 2.39× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 280.0 | 2.39× faster |
| logical and | 3 elements | 433.3 | 180.9 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 469.5 | 195.8 | 2.40× faster |
| isinf | 3 elements | 447.5 | 186.5 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,300.0 | 4,700.0 | 2.40× faster |
| not equal | 3 elements | 444.6 | 184.7 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,670.0 | 1,940.0 | 2.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| less | 3 elements | 444.3 | 183.5 | 2.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 2,600.0 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| ceil | 3 elements | 381.4 | 157.2 | 2.43× faster |
| hypot | 3 elements | 431.9 | 177.9 | 2.43× faster |
| greater equal | 3 elements | 447.9 | 184.3 | 2.43× faster |
| column stack | 1,024 elements | 3,542.0 | 1,455.5 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| equal | 3 elements | 442.8 | 181.5 | 2.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| where(condition): 2d | 512 × 2 | 6,180.0 | 2,530.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 450.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| bitwise or | 3 elements | 458.5 | 187.5 | 2.45× faster |
| less equal | 3 elements | 445.2 | 181.7 | 2.45× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 610.0 | 2.46× faster |
| copysign | 3 elements | 462.5 | 188.0 | 2.46× faster |
| greater | 3 elements | 448.1 | 182.1 | 2.46× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| floor | 3 elements | 383.5 | 155.6 | 2.46× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: concatenate | 8 × 3, float64 | 990.0 | 400.0 | 2.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,950.0 | 2,800.0 | 2.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| around.decimals | 3 elements | 2,723.5 | 1,093.5 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 469.5 | 188.2 | 2.49× faster |
| logical or | 1,024 elements | 1,586.3 | 634.7 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,075.2 | 427.8 | 2.51× faster |
| operator.divmod | 3 elements | 1,111.6 | 442.1 | 2.51× faster |
| squeeze | 1 × 16 × 64 | 374.0 | 148.5 | 2.52× faster |
| Output reuse: less | 512 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| reshape | 1,024 elements | 726.5 | 287.5 | 2.53× faster |
| Output reuse: isinf | 8 × 3, float64 | 405.0 | 160.0 | 2.53× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 370.0 | 2.54× faster |
| integer operator.less | 1,024 elements, int64 | 823.3 | 323.9 | 2.54× faster |
| integer equal | 1,024 elements, int64 | 777.4 | 305.7 | 2.54× faster |
| operator.right shift | 3 elements | 455.1 | 178.5 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,212.1 | 865.8 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,900.0 | 2,700.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,900.0 | 2,700.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,700.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 4,600.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.0 | 230.0 | 2.57× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| interp.unordered | 1,024 elements | 38,007.0 | 14,734.5 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 799.5 | 309.1 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,890.0 | 1,500.0 | 2.59× faster |
| operator.floordiv | 3 elements | 475.8 | 183.3 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| operator.left shift | 3 elements | 466.7 | 179.5 | 2.60× faster |
| squared length | 1,024 elements | 931.8 | 358.2 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,250.0 | 2,400.0 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| arccos | 3 elements | 386.7 | 148.0 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,700.0 | 2.62× faster |
| minimum | 3 elements | 442.7 | 169.1 | 2.62× faster |
| Array method: flatten | 1,024 elements | 537.5 | 205.2 | 2.62× faster |
| sin | 3 elements | 396.2 | 151.0 | 2.62× faster |
| maximum | 3 elements | 443.5 | 169.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,800.0 | 7,900.0 | 2.63× faster |
| Array method: copy | 1,024 elements | 519.0 | 196.8 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,300.0 | 11,100.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,300.0 | 11,100.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| integer negative | 3 elements, int64 | 395.4 | 149.5 | 2.64× faster |
| nonzero | 3 elements | 586.5 | 221.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,400.0 | 11,100.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,700.0 | 9,700.0 | 2.65× faster |
| concatenate | 3 elements | 788.5 | 297.5 | 2.65× faster |
| nanmin | 1,024 elements, finite/NaN | 3,595.5 | 1,356.5 | 2.65× faster |
| logical xor | 1,024 elements | 2,156.8 | 813.4 | 2.65× faster |
| logical not | 3 elements | 374.8 | 141.2 | 2.65× faster |
| tan | 3 elements | 402.4 | 151.4 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,900.0 | 8,600.0 | 2.66× faster |
| count nonzero | 3 elements | 318.5 | 119.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 874.7 | 328.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,300.0 | 10,600.0 | 2.67× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,640.0 | 1,360.0 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 862.3 | 321.9 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 480.8 | 179.4 | 2.68× faster |
| bitwise invert | 1,024 elements | 997.3 | 371.9 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.negative | 1,024 elements, int64 | 744.4 | 277.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| invert | 1,024 elements | 995.6 | 370.3 | 2.69× faster |
| unravel index | 3 elements | 893.0 | 332.0 | 2.69× faster |
| integer minimum | 3 elements, int64 | 432.6 | 160.8 | 2.69× faster |
| bitwise invert | 3 elements | 372.9 | 138.6 | 2.69× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 420.0 | 2.69× faster |
| inner | 1,024 elements | 1,098.0 | 408.0 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 410.5 | 152.5 | 2.69× faster |
| bitwise not | 1,024 elements | 1,000.9 | 371.4 | 2.69× faster |
| bitwise not | 3 elements | 370.7 | 137.2 | 2.70× faster |
| result type | 1,024 elements | 216.8 | 80.2 | 2.70× faster |
| integer positive | 3 elements, int64 | 391.1 | 144.6 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,850.0 | 7,700.0 | 2.71× faster |
| positive | 3 elements | 389.8 | 143.8 | 2.71× faster |
| integer maximum | 3 elements, int64 | 433.2 | 159.8 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| shape | 1,024 elements | 246.0 | 90.5 | 2.72× faster |
| integer operator.power | 3 elements, int64 | 449.4 | 164.9 | 2.73× faster |
| result type | 3 elements | 219.4 | 80.5 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,450.0 | 8,600.0 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| invert | 3 elements | 373.8 | 137.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,650.0 | 10,500.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,650.0 | 2,800.0 | 2.73× faster |
| shape | 3 elements | 240.5 | 88.0 | 2.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 889.5 | 325.3 | 2.73× faster |
| cos | 3 elements | 373.2 | 136.4 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 4,450.0 | 2.74× faster |
| Arguments: interp period | 512 elements | 21,060.0 | 7,680.0 | 2.74× faster |
| integer abs | 3 elements, int64 | 388.8 | 141.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 200.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer absolute | 3 elements, int64 | 388.9 | 141.4 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 484.1 | 175.8 | 2.75× faster |
| transpose | 16 × 64 | 424.5 | 154.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,850.0 | 2.76× faster |
| sign | 3 elements | 407.2 | 147.7 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,650.0 | 8,200.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,400.0 | 8,100.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,300.0 | 3,000.0 | 2.77× faster |
| nanmax | 1,024 elements, finite/NaN | 3,677.0 | 1,324.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,900.0 | 10,400.0 | 2.78× faster |
| transpose | 1 × 3 | 425.5 | 153.0 | 2.78× faster |
| diagonal | 32 × 32 | 711.5 | 255.5 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,350.0 | 7,300.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,200.0 | 2.80× faster |
| diagonal | 1 × 3 | 713.5 | 255.0 | 2.80× faster |
| reshape | 3 elements | 730.5 | 261.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| operator.xor | 3 elements | 459.0 | 163.9 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,300.0 | 7,200.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,600.0 | 5,800.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 465.1 | 161.8 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,400.0 | 4,300.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 457.5 | 158.3 | 2.89× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 425.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 466.9 | 161.2 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,500.0 | 2.90× faster |
| integer subtract | 1,024 elements, int64 | 1,128.8 | 388.7 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 454.6 | 156.5 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 460.5 | 157.6 | 2.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,760.0 | 940.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 816.7 | 277.7 | 2.94× faster |
| empty like | 1,024 elements | 493.0 | 167.5 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.not equal | 3 elements, int64 | 464.3 | 157.3 | 2.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 945.0 | 320.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 407.5 | 137.9 | 2.96× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,520.0 | 1,190.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,000.0 | 5,400.0 | 2.96× faster |
| positive | 1,024 elements | 856.4 | 288.4 | 2.97× faster |
| 3D vector absolute value | pre-existing rows | 408.1 | 137.3 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.0 | 1,900.0 | 2.97× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,610.0 | 2,220.0 | 2.98× faster |
| abs | 3 elements | 381.9 | 128.1 | 2.98× faster |
| random.rand | 1,024 elements | 7,182.5 | 2,401.5 | 2.99× faster |
| integer operator.less equal | 3 elements, int64 | 468.7 | 156.7 | 2.99× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,050.0 | 5,700.0 | 2.99× faster |
| absolute | 3 elements | 383.0 | 128.0 | 2.99× faster |
| argmin | 1,024 elements | 1,325.0 | 442.0 | 3.00× faster |
| integer operator.equal | 1,024 elements, int64 | 830.5 | 276.9 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| squared distance | 1,024 elements | 2,074.9 | 691.1 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 471.6 | 157.0 | 3.00× faster |
| sqrt | 3 elements | 393.9 | 131.1 | 3.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,500.0 | 830.0 | 3.01× faster |
| Array protocol: contains | 1,024 int64 elements | 2,276.4 | 749.7 | 3.04× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| where | 1,024 elements | 2,291.6 | 752.1 | 3.05× faster |
| bitwise or | 1,024 elements | 1,082.2 | 355.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 413.1 | 134.9 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 601.5 | 196.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,300.0 | 3.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,401.5 | 455.3 | 3.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.0 | 480.0 | 3.08× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| array equiv | 1,024 elements | 2,678.5 | 865.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,550.0 | 500.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: clip | 8 × 3, float64 | 2,020.0 | 650.0 | 3.11× faster |
| concatenate | 1,024 elements | 1,529.0 | 492.0 | 3.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,044.9 | 335.8 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| negative | 3 elements | 387.5 | 124.0 | 3.12× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,035.0 | 4,810.0 | 3.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,150.0 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| array equiv | 3 elements | 2,091.0 | 667.5 | 3.13× faster |
| Array method: prod | 3 elements | 726.0 | 231.5 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,900.0 | 2,200.0 | 3.14× faster |
| bitwise and | 1,024 elements | 1,076.6 | 342.8 | 3.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 660.0 | 3.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| copy | 1,024 elements | 885.5 | 280.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| integer operator.positive | 3 elements, int64 | 398.3 | 125.8 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,850.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 3,350.0 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 424.8 | 132.9 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,490.0 | 465.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,440.0 | 1,070.0 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 965.0 | 3.22× faster |
| integer operator.invert | 3 elements, int64 | 408.6 | 126.6 | 3.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| bool | scalar 3 | 296.5 | 91.5 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,289.6 | 2,860.7 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 995.5 | 306.0 | 3.25× faster |
| take | 1,024 elements | 4,446.0 | 1,363.0 | 3.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 1,900.0 | 3.26× faster |
| indices | 32 × 32 | 4,482.0 | 1,372.5 | 3.27× faster |
| frombuffer.offset | 3 elements | 602.5 | 184.5 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,036.9 | 2,760.3 | 3.27× faster |
| Arguments: fromiter count | 512 Python integers | 8,665.0 | 2,645.0 | 3.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 7,560.0 | 2,300.0 | 3.29× faster |
| divmod | 1,024 elements | 14,577.0 | 4,434.4 | 3.29× faster |
| 3D vector unary plus | pre-existing rows | 431.2 | 131.1 | 3.29× faster |
| Array method: all | 1,024 elements | 2,471.0 | 750.4 | 3.29× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| bitwise xor | 1,024 elements | 1,128.6 | 341.9 | 3.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,750.0 | 530.0 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 290.0 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| bool | scalar 1,024 | 303.0 | 91.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| Arguments: index range | 512 × 3, float64 | 29,570.0 | 8,805.0 | 3.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,310.0 | 390.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| integer operator.absolute | 3 elements, int64 | 406.5 | 120.8 | 3.37× faster |
| Array method: min | 3 elements | 675.6 | 200.7 | 3.37× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.0 | 350.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| isclose | 1,024 elements | 20,280.5 | 5,994.5 | 3.38× faster |
| squeeze | 1 × 3 | 365.5 | 108.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| arange | 3 elements | 482.4 | 142.3 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,150.0 | 3.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| unique: return counts | 512 elements | 13,815.0 | 4,060.0 | 3.40× faster |
| Array method: max | 3 elements | 681.0 | 200.0 | 3.40× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 317.0 | 93.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,570.0 | 460.0 | 3.41× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 720.0 | 3.42× faster |
| count nonzero | 1,024 elements | 1,061.5 | 309.0 | 3.44× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,252.9 | 364.6 | 3.44× faster |
| vecdot | 1,024 elements | 1,032.0 | 300.0 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,275.0 | 660.0 | 3.45× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,475.0 | 2,745.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,950.0 | 2,300.0 | 3.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,425.0 | 700.0 | 3.46× faster |
| bincount | 1,024 elements | 1,656.0 | 477.5 | 3.47× faster |
| fromiter | 1,024 elements | 17,818.0 | 5,136.5 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 2,300.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,150.0 | 2,340.3 | 3.48× faster |
| eye | 32 × 32 | 1,668.5 | 479.0 | 3.48× faster |
| array equal | 3 elements | 1,598.5 | 458.5 | 3.49× faster |
| random.uniform | 1,024 elements | 9,184.5 | 2,633.5 | 3.49× faster |
| Array method: prod | 1,024 elements | 1,868.0 | 535.5 | 3.49× faster |
| array equal | 1,024 elements | 2,226.5 | 638.0 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| column stack | 3 elements | 2,321.5 | 661.0 | 3.51× faster |
| Array method: sum | 1,024 elements | 948.3 | 269.3 | 3.52× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 740.0 | 210.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,100.0 | 4,000.0 | 3.52× faster |
| linspace: dtype=bool | 512 samples | 8,645.0 | 2,450.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,600.0 | 4,400.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,550.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,862.0 | 8,692.3 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,740.0 | 490.0 | 3.55× faster |
| operator.floordiv | 1,024 elements | 7,895.0 | 2,223.1 | 3.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,055.0 | 860.0 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,650.0 | 4,400.0 | 3.56× faster |
| vstack | 3 elements | 2,509.5 | 705.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,300.0 | 4,300.0 | 3.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 560.0 | 3.57× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 610.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,950.0 | 3,900.0 | 3.58× faster |
| integer multiply | 1,024 elements, int64 | 1,167.4 | 326.2 | 3.58× faster |
| random.rand | 3 elements | 678.0 | 189.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 2,200.0 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,025.6 | 285.4 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| linspace: retstep=True | 512 samples | 7,005.0 | 1,945.0 | 3.60× faster |
| diag | 32 elements | 1,689.0 | 468.5 | 3.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,070.0 | 850.0 | 3.61× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,118.7 | 309.7 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,033.0 | 285.8 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,100.0 | 3,900.0 | 3.62× faster |
| 2D vector negation | pre-existing rows | 438.6 | 121.2 | 3.62× faster |
| vstack | 1,024 elements | 3,610.0 | 997.5 | 3.62× faster |
| integer add | 1,024 elements, int64 | 1,107.7 | 306.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 7,265.0 | 2,000.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| diff | 1,024 elements | 3,155.5 | 866.0 | 3.64× faster |
| 3D vector negation | pre-existing rows | 439.5 | 120.6 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,021.1 | 280.1 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| cumsum | 1,024 elements | 4,295.0 | 1,177.5 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 2,300.0 | 630.0 | 3.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,740.0 | 750.0 | 3.65× faster |
| divmod | 3 elements | 1,161.4 | 317.9 | 3.65× faster |
| fliplr | 3 elements | 442.5 | 121.0 | 3.66× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 440.0 | 3.66× faster |
| ix  | 1,024 elements | 2,238.3 | 611.5 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,019.1 | 278.0 | 3.67× faster |
| linspace: dtype=int64 | 512 samples | 9,550.0 | 2,605.0 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,020.4 | 276.9 | 3.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,320.0 | 1,170.0 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 30,578.0 | 8,272.4 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,017.6 | 275.0 | 3.70× faster |
| fliplr | 1,024 elements | 446.0 | 120.5 | 3.70× faster |
| diag | 3 elements | 1,304.0 | 351.5 | 3.71× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,190.0 | 320.0 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,081.1 | 289.6 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,053.7 | 281.9 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,061.1 | 283.7 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,076.5 | 287.4 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,049.0 | 279.8 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,400.0 | 3.75× faster |
| allclose | 1,024 elements | 22,638.5 | 6,026.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,069.4 | 283.8 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,450.0 | 650.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,640.0 | 700.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,079.5 | 285.8 | 3.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 1,400.0 | 3.79× faster |
| unique: return index | 512 elements | 15,735.0 | 4,155.0 | 3.79× faster |
| ptp | 1,024 elements | 3,086.5 | 815.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,450.0 | 3.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 844.1 | 222.5 | 3.79× faster |
| moveaxis | 1 × 3 | 2,457.0 | 647.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| operator.matmul | 1,024 elements | 1,603.0 | 421.5 | 3.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 48,300.0 | 12,700.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,245.0 | 2,430.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,069.5 | 281.1 | 3.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,560.0 | 410.0 | 3.80× faster |
| moveaxis | 16 × 64 | 2,517.0 | 660.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,400.0 | 4,300.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 3,800.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| trace | 32 × 32 | 1,268.5 | 332.0 | 3.82× faster |
| intp | scalar 3 | 344.0 | 90.0 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,385.0 | 885.0 | 3.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.0 | 1,180.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 4,300.0 | 3.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,840.0 | 740.0 | 3.84× faster |
| linspace: endpoint=False | 512 samples | 6,105.0 | 1,590.0 | 3.84× faster |
| amin | 1,024 elements | 1,638.9 | 426.5 | 3.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,470.0 | 900.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 1,400.0 | 3.86× faster |
| int64 | scalar 3 | 347.5 | 90.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,021.4 | 264.4 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,500.0 | 4,000.0 | 3.88× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,400.0 | 3.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,300.0 | 2,400.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 1,600.0 | 3.88× faster |
| operator.xor | 1,024 elements | 1,215.2 | 313.5 | 3.88× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,208.1 | 311.5 | 3.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 2,500.0 | 3.88× faster |
| round | 1,024 elements | 1,590.7 | 409.9 | 3.88× faster |
| trace | 1 × 3 | 1,269.0 | 327.0 | 3.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,005.0 | 1,805.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,865.0 | 3,310.0 | 3.89× faster |
| clip | 1,024 elements | 2,837.3 | 729.1 | 3.89× faster |
| ix  | 3 elements | 2,252.4 | 578.7 | 3.89× faster |
| int64 | scalar 1,024 | 349.0 | 89.5 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 2,000.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| flatnonzero | 3 elements | 1,193.0 | 305.5 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,600.0 | 4,250.0 | 3.91× faster |
| diff | 3 elements | 2,199.0 | 562.5 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,450.0 | 1,900.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,300.0 | 3,900.0 | 3.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,350.0 | 3.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,360.0 | 1,110.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,650.0 | 2,200.0 | 3.93× faster |
| amax | 1,024 elements | 1,616.6 | 411.1 | 3.93× faster |
| intp | scalar 1,024 | 350.0 | 89.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,500.0 | 3.93× faster |
| Arguments: take clip | 8 × 3, float64 | 1,220.0 | 310.0 | 3.94× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 1,900.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,066.0 | 269.2 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 573.0 | 144.6 | 3.96× faster |
| eye | 2 × 2 | 1,457.0 | 366.5 | 3.98× faster |
| Array method: any | 3 elements | 1,461.0 | 367.5 | 3.98× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 5,200.0 | 3.98× faster |
| distance | 1,024 elements | 2,981.6 | 748.2 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,400.0 | 2,100.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 300.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 300.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 360.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,125.0 | 280.0 | 4.02× faster |
| identity | 2 × 2 | 1,712.5 | 426.0 | 4.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,242.2 | 308.7 | 4.02× faster |
| integer operator.add | 1,024 elements, int64 | 1,172.4 | 290.4 | 4.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,100.0 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,750.0 | 3,400.0 | 4.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,470.0 | 1,350.0 | 4.05× faster |
| searchsorted | 1,024 elements | 15,897.5 | 3,923.5 | 4.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| arange | 1,024 elements | 839.8 | 206.9 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,200.0 | 4.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 5,200.0 | 4.07× faster |
| rad2deg | 1,024 elements | 2,083.9 | 512.3 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,900.0 | 3,900.0 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 5,200.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,600.0 | 2,100.0 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 2,000.0 | 4.10× faster |
| degrees | 1,024 elements | 1,966.6 | 479.2 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,800.0 | 1,900.0 | 4.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,600.0 | 3,800.0 | 4.11× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| integer operator.add | 3 elements, int64 | 864.6 | 210.6 | 4.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,400.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,000.0 | 3,400.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,050.0 | 5,100.0 | 4.13× faster |
| stack | 1,024 elements | 3,370.3 | 815.8 | 4.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,515.0 | 1,090.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,700.0 | 410.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 2,000.0 | 4.15× faster |
| identity | 32 × 32 | 2,252.5 | 542.5 | 4.15× faster |
| meshgrid | two 32-element vectors | 14,225.5 | 3,425.5 | 4.15× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 190.0 | 4.16× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 550.0 | 4.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.6 | 192.4 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D vector addition | existing row, tuple as left operand | 792.7 | 189.6 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 800.0 | 191.3 | 4.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,500.0 | 2,510.0 | 4.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,605.0 | 860.0 | 4.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 305.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,900.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,400.0 | 3,900.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,900.0 | 4.21× faster |
| cross | 1,024 × 3 | 27,248.0 | 6,468.2 | 4.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 798.3 | 188.4 | 4.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,230.0 | 1,700.0 | 4.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,855.0 | 670.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,280.0 | 300.0 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 834.9 | 195.5 | 4.27× faster |
| take | 3 elements | 1,095.5 | 256.5 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 837.6 | 196.1 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 824.0 | 192.8 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 1,800.0 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 310.0 | 4.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 792.7 | 183.9 | 4.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: left shift | 8 × 3, int64 | 800.0 | 185.0 | 4.32× faster |
| rollaxis | 1 × 3 | 813.0 | 188.0 | 4.32× faster |
| broadcast arrays | 1,024 elements | 1,460.0 | 337.5 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,450.0 | 3,800.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,450.0 | 3,800.0 | 4.33× faster |
| isneginf | 1,024 elements | 2,777.5 | 641.5 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 900.0 | 4.33× faster |
| rollaxis | 16 × 64 | 815.5 | 188.0 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 813.0 | 187.2 | 4.34× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| 3D vector addition | existing row, tuple as left operand | 837.1 | 192.4 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| broadcast arrays | 3 elements | 1,486.5 | 340.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,750.0 | 400.0 | 4.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 560.0 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,450.0 | 4,900.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,650.0 | 3,800.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,260.0 | 2,105.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,070.0 | 470.0 | 4.40× faster |
| 2D vector addition | existing row, tuple as right operand | 801.8 | 182.0 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 797.9 | 181.1 | 4.41× faster |
| outer | 1,024 elements | 16,352.5 | 3,701.0 | 4.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,725.0 | 390.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| integer positive | 1,024 elements, int64 | 930.5 | 209.9 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,150.0 | 4.43× faster |
| ravel multi index | 3 elements | 1,210.5 | 272.5 | 4.44× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,050.0 | 460.0 | 4.46× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,830.0 | 410.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 750.0 | 4.47× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,255.0 | 1,400.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,050.0 | 1,800.0 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,600.0 | 5,700.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 47,450.0 | 10,500.0 | 4.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,720.0 | 380.0 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,550.0 | 5,200.0 | 4.53× faster |
| 3D vector subtraction | existing row, tuple as right operand | 840.2 | 185.3 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,935.0 | 1,750.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as right operand | 839.1 | 184.8 | 4.54× faster |
| Arguments: take clip | 512 × 3, float64 | 6,320.0 | 1,390.0 | 4.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,100.0 | 3,100.0 | 4.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,940.0 | 1,740.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| all | 1,024 elements | 3,293.1 | 718.6 | 4.58× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 791.5 | 172.7 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,700.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,200.0 | 2,000.0 | 4.60× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 2,500.0 | 4.60× faster |
| integer true divide | 3 elements, int64 | 995.9 | 216.2 | 4.61× faster |
| full | 3 elements | 882.5 | 191.5 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,850.0 | 1,700.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 821.3 | 177.1 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| copysign | 1,024 elements | 3,052.5 | 657.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| expand dims | 3 elements | 1,586.0 | 339.5 | 4.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,870.0 | 400.0 | 4.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,800.0 | 2,950.0 | 4.68× faster |
| full like | 3 elements | 1,186.5 | 253.5 | 4.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,100.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,500.0 | 1,600.0 | 4.69× faster |
| vecdot | 3 elements | 898.0 | 191.5 | 4.69× faster |
| integer divide | 3 elements, int64 | 1,013.0 | 215.6 | 4.70× faster |
| linalg.det | 32 × 32 | 11,334.0 | 2,407.4 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,550.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| nonzero | 1,024 elements | 4,618.5 | 973.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| flatnonzero | 1,024 elements | 5,045.5 | 1,060.0 | 4.76× faster |
| prod | 1,024 elements | 2,534.0 | 532.0 | 4.76× faster |
| integer operator.positive | 1,024 elements, int64 | 913.7 | 191.7 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,300.0 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,145.0 | 655.0 | 4.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,700.0 | 560.0 | 4.82× faster |
| broadcast to | 1,024 elements | 2,406.0 | 498.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 3,000.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,750.0 | 1,600.0 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,500.0 | 4.84× faster |
| expand dims | 1,024 elements | 1,576.0 | 325.0 | 4.85× faster |
| broadcast to | 3 elements | 2,438.0 | 502.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 2,900.0 | 4.88× faster |
| matmul | 3 elements | 951.9 | 195.0 | 4.88× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,600.0 | 4.88× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,490.0 | 305.0 | 4.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,500.0 | 4.89× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,745.0 | 4,445.0 | 4.89× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,520.0 | 310.0 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,965.0 | 400.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| broadcast shapes | 3 elements | 1,396.0 | 282.5 | 4.94× faster |
| Output reuse: radians | 512 × 3, float64 | 2,570.0 | 520.0 | 4.94× faster |
| broadcast shapes | 1,024 elements | 1,435.5 | 290.0 | 4.95× faster |
| where | 3 elements | 995.9 | 200.6 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,450.0 | 1,500.0 | 4.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 650.0 | 4.97× faster |
| determinant | 32 × 32 | 11,328.5 | 2,279.3 | 4.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,950.0 | 1,800.0 | 4.97× faster |
| Output reuse: std | 512 × 3, float64 | 30,155.0 | 6,060.0 | 4.98× faster |
| interp.unordered | 3 elements | 980.5 | 197.0 | 4.98× faster |
| stack | 3 elements | 2,552.0 | 511.8 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 1,800.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,350.0 | 1,460.0 | 5.03× faster |
| around | 1,024 elements | 1,523.5 | 301.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,500.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| full like | 1,024 elements | 1,519.0 | 298.5 | 5.09× faster |
| radians | 1,024 elements | 2,078.4 | 407.8 | 5.10× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,900.0 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 210.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,415.0 | 660.0 | 5.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,190.0 | 615.0 | 5.19× faster |
| full | 1,024 elements | 1,232.5 | 237.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: var | 512 × 3, float64 | 28,855.0 | 5,545.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| interp | 3 elements | 1,081.0 | 207.0 | 5.22× faster |
| deg2rad | 1,024 elements | 1,959.6 | 374.6 | 5.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| isposinf | 1,024 elements | 3,509.5 | 668.0 | 5.25× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,950.0 | 5.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,910.0 | 5,480.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,600.0 | 5,600.0 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 874.2 | 164.8 | 5.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,290.0 | 620.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Output reuse: stack | 512 × 3, float64 | 7,815.0 | 1,470.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 3,000.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: mean | 512 × 3, float64 | 10,560.0 | 1,980.0 | 5.33× faster |
| hstack | 1,024 elements | 2,479.6 | 464.4 | 5.34× faster |
| fabs | 1,024 elements | 2,716.5 | 507.5 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,400.0 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 31,466.0 | 5,867.5 | 5.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,110.0 | 1,325.0 | 5.37× faster |
| integer operator.true divide | 3 elements, int64 | 1,038.7 | 193.2 | 5.38× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,100.0 | 2,800.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,100.0 | 5.41× faster |
| Arguments: var correction | 512 × 3, float64 | 28,190.0 | 5,205.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,355.0 | 5,230.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| searchsorted | 3 elements | 1,077.5 | 197.5 | 5.46× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,660.0 | 1,770.0 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,400.0 | 1,900.0 | 5.47× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,190.0 | 3,140.0 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 1,150.0 | 210.0 | 5.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 3,000.0 | 5.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,100.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,000.0 | 5.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 780.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| argmin | 3 elements | 1,062.5 | 193.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 3,900.0 | 5.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,430.0 | 5,155.0 | 5.52× faster |
| Arguments: std correction | 512 × 3, float64 | 29,340.0 | 5,320.0 | 5.52× faster |
| repeat | 1,024 elements | 7,018.0 | 1,272.5 | 5.52× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 270.0 | 5.52× faster |
| hypot | 1,024 elements | 5,465.0 | 990.2 | 5.52× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,325.5 | 4,575.0 | 5.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,770.0 | 500.0 | 5.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,000.0 | 5.60× faster |
| argmax | 3 elements | 1,064.5 | 189.5 | 5.62× faster |
| Array method: mean | 1,024 elements | 2,922.5 | 520.0 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,950.0 | 3,900.0 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,950.0 | 3,900.0 | 5.63× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,605.0 | 640.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,400.0 | 2,180.0 | 5.69× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,690.0 | 645.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,155.0 | 725.0 | 5.73× faster |
| right shift | 1,024 elements | 1,964.8 | 342.8 | 5.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| Arguments: unique equal nan | 512 elements | 14,100.0 | 2,450.0 | 5.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,145.0 | 720.0 | 5.76× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 2,900.0 | 5.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 2,900.0 | 5.76× faster |
| left shift | 1,024 elements | 1,630.9 | 283.1 | 5.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 900.0 | 5.78× faster |
| repeat | 3 elements | 1,155.5 | 199.5 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,850.0 | 1,700.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 3,000.0 | 5.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 2,900.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,500.0 | 1,800.0 | 5.83× faster |
| argsort | 3 elements, non-monotonic | 1,253.0 | 214.5 | 5.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,630.0 | 450.0 | 5.84× faster |
| Array method: sum | 3 elements | 635.3 | 108.7 | 5.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,000.0 | 3,400.0 | 5.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,720.0 | 3,350.0 | 5.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| std | 1,024 elements | 12,393.0 | 2,104.0 | 5.89× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,700.0 | 3,000.0 | 5.90× faster |
| 2D vector cross product | pre-existing rows | 487.0 | 82.4 | 5.91× faster |
| random.randint | 1,024 elements | 12,395.5 | 2,093.0 | 5.92× faster |
| interp | 1,024 elements | 8,121.5 | 1,371.0 | 5.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 710.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,600.0 | 5.94× faster |
| array split | 1,024 elements | 7,207.5 | 1,208.5 | 5.96× faster |
| sum | 1,024 elements | 1,759.2 | 294.5 | 5.97× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,170.0 | 195.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 360.0 | 6.00× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,400.0 | 1,230.0 | 6.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,890.0 | 11,930.0 | 6.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,100.0 | 3,000.0 | 6.03× faster |
| array | 1,024 elements | 36,678.0 | 6,063.3 | 6.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,700.0 | 6.06× faster |
| meshgrid | two 3-element vectors | 12,902.0 | 2,128.0 | 6.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,160.0 | 10,060.0 | 6.08× faster |
| Output reuse: amin | 8 × 3, float64 | 2,130.0 | 350.0 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,350.0 | 1,700.0 | 6.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| split | 1,024 elements | 8,033.5 | 1,315.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,400.0 | 1,700.0 | 6.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,080.0 | 11,775.0 | 6.12× faster |
| operator.right shift | 1,024 elements | 1,965.2 | 319.6 | 6.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,150.0 | 1,000.0 | 6.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,050.0 | 1,300.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| Output reuse: prod | 512 × 3, float64 | 6,450.0 | 1,035.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,600.0 | 1,700.0 | 6.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,343.0 | 3,415.5 | 6.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,500.0 | 2,800.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 3,100.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,700.0 | 1,700.0 | 6.29× faster |
| zeros like: dtype=bool | 512 elements | 1,260.0 | 200.0 | 6.30× faster |
| split | 3 elements | 7,006.5 | 1,100.5 | 6.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,070.0 | 480.0 | 6.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,650.0 | 4,000.0 | 6.41× faster |
| array split | 3 elements | 6,543.0 | 1,014.5 | 6.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| operator.left shift | 1,024 elements | 1,669.7 | 258.4 | 6.46× faster |
| Array method: all | 3 elements | 1,322.0 | 204.1 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| zeros like: dtype=int | 8 elements | 1,170.0 | 180.0 | 6.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,110.0 | 940.0 | 6.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.0 | 470.0 | 6.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 800.0 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,430.0 | 10,000.0 | 6.64× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,530.0 | 980.0 | 6.66× faster |
| operator.matmul | 3 elements | 943.5 | 141.5 | 6.67× faster |
| ravel multi index | 1,024 elements | 6,228.0 | 933.0 | 6.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,320.0 | 2,880.0 | 6.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,825.0 | 570.0 | 6.71× faster |
| argwhere | 1,024 elements | 7,588.3 | 1,130.8 | 6.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,380.0 | 950.0 | 6.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,230.0 | 480.0 | 6.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,650.0 | 4,100.0 | 6.74× faster |
| nansum | 1,024 elements, finite/NaN | 10,283.5 | 1,521.5 | 6.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 21,080.0 | 3,095.0 | 6.81× faster |
| Array method: mean | 3 elements | 2,447.5 | 356.5 | 6.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,185.0 | 4,685.0 | 6.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 900.0 | 6.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 3,400.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 33,000.0 | 4,770.0 | 6.92× faster |
| zeros like: dtype=float | 512 elements | 1,390.0 | 200.0 | 6.95× faster |
| zeros like: dtype=int | 512 elements | 1,395.0 | 200.0 | 6.98× faster |
| ones | 1,024 elements | 1,291.6 | 184.6 | 7.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,030.0 | 860.0 | 7.01× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,415.0 | 910.0 | 7.05× faster |
| Array method: any | 1,024 elements | 2,597.0 | 367.0 | 7.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 500.0 | 7.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 24,900.0 | 3,500.0 | 7.11× faster |
| around | 3 elements | 1,228.5 | 172.5 | 7.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 2,000.0 | 7.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,910.0 | 680.0 | 7.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,650.0 | 3,400.0 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 2,000.0 | 275.0 | 7.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,570.0 | 350.0 | 7.34× faster |
| prod | 3 elements | 1,401.5 | 188.0 | 7.45× faster |
| sin | 1,024 elements | 4,311.7 | 578.0 | 7.46× faster |
| cos | 1,024 elements | 4,010.3 | 537.1 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| round | 3 elements | 1,113.0 | 148.2 | 7.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,550.0 | 3,400.0 | 7.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,400.0 | 850.0 | 7.53× faster |
| zeros like | 1,024 elements | 1,358.2 | 179.6 | 7.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,260.0 | 430.0 | 7.58× faster |
| ones like | 3 elements | 1,418.0 | 186.0 | 7.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,690.0 | 220.0 | 7.68× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,855.0 | 240.0 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| inner | 3 elements | 983.5 | 126.0 | 7.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.0 | 1,900.0 | 7.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,300.0 | 420.0 | 7.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 900.0 | 7.89× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,255.0 | 410.0 | 7.94× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,000.0 | 250.0 | 8.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,130.0 | 640.0 | 8.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,090.0 | 260.0 | 8.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,940.0 | 610.0 | 8.10× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,580.0 | 39,380.0 | 8.12× faster |
| Arguments: interp period | 8 elements | 10,880.0 | 1,340.0 | 8.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,420.0 | 910.0 | 8.15× faster |
| ones | 3 elements | 990.7 | 121.3 | 8.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,750.0 | 580.0 | 8.19× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,940.0 | 600.0 | 8.23× faster |
| ones like | 1,024 elements | 1,902.0 | 231.0 | 8.23× faster |
| isneginf | 3 elements | 1,545.5 | 187.5 | 8.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| cumsum | 3 elements | 1,629.0 | 197.0 | 8.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 550.0 | 8.36× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| indices | 2 × 2 | 3,053.5 | 355.5 | 8.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 190.0 | 8.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,640.0 | 190.0 | 8.63× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,390.0 | 160.0 | 8.69× faster |
| any | 3 elements | 2,188.0 | 251.0 | 8.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,845.0 | 210.0 | 8.79× faster |
| mean | 1,024 elements | 3,490.0 | 397.0 | 8.79× faster |
| Output reuse: all | 8 × 3, float64 | 2,200.0 | 250.0 | 8.80× faster |
| zeros like | 3 elements | 1,079.4 | 122.6 | 8.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,850.0 | 210.0 | 8.81× faster |
| clip | 3 elements | 2,181.4 | 247.1 | 8.83× faster |
| linspace | 1,024 elements | 6,718.1 | 758.8 | 8.85× faster |
| Output reuse: any | 8 × 3, float64 | 2,245.0 | 250.0 | 8.98× faster |
| hstack | 3 elements | 1,782.9 | 197.8 | 9.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,600.0 | 615.0 | 9.11× faster |
| random.uniform | 3 elements | 2,131.0 | 231.5 | 9.21× faster |
| amin | 3 elements | 1,313.0 | 141.8 | 9.26× faster |
| 3D vector dot product | pre-existing rows | 770.7 | 83.1 | 9.27× faster |
| amax | 3 elements | 1,335.3 | 143.5 | 9.31× faster |
| unique: return index | 8 elements | 5,860.0 | 620.0 | 9.45× faster |
| dot | 3 elements | 782.0 | 82.7 | 9.46× faster |
| 2D vector dot product | pre-existing rows | 778.5 | 82.1 | 9.48× faster |
| diagflat | 32 elements | 5,098.0 | 536.5 | 9.50× faster |
| linspace: dtype=int64 | 8 samples | 7,610.0 | 800.0 | 9.51× faster |
| outer | 3 elements | 2,413.5 | 252.0 | 9.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,520.0 | 570.0 | 9.68× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| ptp | 3 elements | 2,505.0 | 256.5 | 9.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 9,345.0 | 950.0 | 9.84× faster |
| tile | 1,024 elements | 3,591.5 | 364.0 | 9.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,540.0 | 460.0 | 9.87× faster |
| interp.periodic | 3 elements | 12,105.0 | 1,220.5 | 9.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,605.0 | 560.0 | 10.01× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,400.0 | 2,400.0 | 10.17× faster |
| Output reuse: take | 512 × 3, float64 | 6,370.0 | 625.0 | 10.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,675.0 | 550.0 | 10.32× faster |
| cumprod | 3 elements | 1,475.1 | 141.3 | 10.44× faster |
| tan | 1,024 elements | 6,477.0 | 616.3 | 10.51× faster |
| linspace: dtype=float64 | 8 samples | 6,825.0 | 645.0 | 10.58× faster |
| sum | 3 elements | 1,407.0 | 132.2 | 10.64× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,130.0 | 200.0 | 10.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,305.0 | 2,000.0 | 10.65× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,300.0 | 4,900.0 | 10.67× faster |
| unique: axis=0, return counts | 512 × 2 | 230,545.0 | 21,525.0 | 10.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,530.0 | 1,910.0 | 10.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,530.0 | 1,910.0 | 10.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,700.0 | 4,900.0 | 10.76× faster |
| arccos | 1,024 elements | 6,279.6 | 582.7 | 10.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,280.0 | 210.0 | 10.86× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,565.0 | 5,025.0 | 10.86× faster |
| isposinf | 3 elements | 2,039.0 | 187.5 | 10.87× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,945.0 | 5,040.0 | 10.90× faster |
| diagflat | 3 elements | 4,656.0 | 427.0 | 10.90× faster |
| unique: axis=0, return index | 512 × 2 | 240,735.0 | 21,845.0 | 11.02× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,475.0 | 5,535.0 | 11.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,670.0 | 600.0 | 11.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 160.0 | 11.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,850.0 | 2,300.0 | 11.24× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,290.0 | 290.0 | 11.34× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,305.0 | 290.0 | 11.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,500.0 | 2,500.0 | 11.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,315.0 | 5,080.0 | 11.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,260.0 | 370.0 | 11.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,500.0 | 11.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,860.0 | 5,190.0 | 11.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,635.0 | 5,070.0 | 11.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,240.0 | 5,020.0 | 11.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,670.0 | 5,015.0 | 11.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,290.0 | 365.0 | 11.75× faster |
| squared length | 3 elements | 850.1 | 71.7 | 11.86× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,490.0 | 210.0 | 11.86× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 281,900.0 | 23,760.0 | 11.86× faster |
| 3D vector squared length | pre-existing rows | 863.1 | 72.5 | 11.90× faster |
| linspace: dtype=bool | 8 samples | 7,145.0 | 600.0 | 11.91× faster |
| linspace: endpoint=False | 8 samples | 5,150.0 | 425.0 | 12.12× faster |
| 2D vector squared length | pre-existing rows | 864.0 | 70.7 | 12.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,670.0 | 1,430.0 | 12.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,400.0 | 12.36× faster |
| mean | 3 elements | 2,855.0 | 225.5 | 12.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 300.0 | 12.67× faster |
| nansum | 3 elements, finite/NaN | 4,570.5 | 360.0 | 12.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,300.0 | 1,200.0 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,400.0 | 1,200.0 | 12.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| linspace: retstep=True | 8 samples | 5,985.0 | 460.0 | 13.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,350.0 | 1,100.0 | 13.05× faster |
| any | 1,024 elements | 3,299.0 | 251.5 | 13.12× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,350.0 | 1,700.0 | 13.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,900.0 | 900.0 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 1,100.0 | 13.55× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,200.0 | 1,700.0 | 13.65× faster |
| unravel index | 1,024 elements | 15,330.5 | 1,110.0 | 13.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,000.0 | 850.0 | 14.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 400.0 | 14.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,200.0 | 14.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,370.0 | 520.0 | 14.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,700.0 | 260.0 | 14.23× faster |
| all | 3 elements | 2,116.8 | 147.9 | 14.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 300.0 | 14.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,200.0 | 14.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| roll | 1,024 elements | 9,567.5 | 651.0 | 14.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,200.0 | 1,100.0 | 14.73× faster |
| random.seed | seed value | 1,431.5 | 96.5 | 14.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,350.0 | 1,100.0 | 14.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,440.0 | 3,840.0 | 15.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,345.0 | 3,810.0 | 15.31× faster |
| Output reuse: any | 512 × 3, float64 | 8,505.0 | 555.0 | 15.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,880.0 | 3,840.0 | 15.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,000.0 | 15.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,265.0 | 3,760.0 | 15.50× faster |
| tile | 3 elements | 3,039.5 | 195.5 | 15.55× faster |
| distance | 3 elements | 2,191.3 | 139.7 | 15.69× faster |
| linalg.norm | 3 elements | 1,491.1 | 94.8 | 15.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,498.1 | 95.1 | 15.75× faster |
| 3D vector distance | pre-existing rows | 2,195.6 | 139.3 | 15.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,850.0 | 180.0 | 15.83× faster |
| 2D vector length (norm) | pre-existing rows | 1,493.6 | 93.0 | 16.06× faster |
| unique | 1,024 elements | 13,627.0 | 835.5 | 16.31× faster |
| Output reuse: mean | 8 × 3, float64 | 4,590.0 | 280.0 | 16.39× faster |
| 2D vector distance | pre-existing rows | 2,244.0 | 136.8 | 16.40× faster |
| squared distance | 3 elements | 1,454.2 | 88.2 | 16.49× faster |
| argwhere | 3 elements | 2,597.5 | 156.8 | 16.57× faster |
| 3D vector squared distance | pre-existing rows | 1,480.7 | 88.9 | 16.66× faster |
| random.randint | 3 elements | 5,092.0 | 301.5 | 16.89× faster |
| linalg.det | 3 × 3 | 3,047.7 | 180.1 | 16.92× faster |
| 2D vector squared distance | pre-existing rows | 1,465.4 | 86.3 | 16.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,350.0 | 900.0 | 17.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,480.0 | 960.0 | 17.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,500.0 | 900.0 | 17.22× faster |
| Output reuse: std | 8 × 3, float64 | 11,460.0 | 650.0 | 17.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,900.0 | 900.0 | 17.67× faster |
| determinant | 3 × 3 | 3,235.0 | 181.0 | 17.87× faster |
| Output reuse: var | 8 × 3, float64 | 11,120.0 | 620.0 | 17.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,670.0 | 200.0 | 18.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 54,935.0 | 2,910.0 | 18.88× faster |
| nanmin | 3 elements, finite/NaN | 3,085.5 | 163.0 | 18.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,200.0 | 800.0 | 19.00× faster |
| normalize | 3 elements | 2,482.2 | 129.5 | 19.17× faster |
| 2D vector normalization | pre-existing rows | 2,504.3 | 130.6 | 19.18× faster |
| unique: return counts | 8 elements | 10,375.0 | 540.0 | 19.21× faster |
| nanmax | 3 elements, finite/NaN | 3,128.5 | 162.5 | 19.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,550.0 | 800.0 | 19.44× faster |
| 3D vector normalization | pre-existing rows | 2,535.8 | 129.2 | 19.63× faster |
| roll | 3 elements | 8,335.0 | 417.5 | 19.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,655.0 | 280.0 | 20.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,600.0 | 800.0 | 20.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,600.0 | 800.0 | 20.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,500.0 | 650.0 | 20.77× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,570.0 | 220.0 | 20.77× faster |
| linspace | 3 elements | 5,406.1 | 259.8 | 20.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,650.0 | 800.0 | 20.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,455.0 | 3,415.0 | 20.92× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,050.0 | 600.0 | 21.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,950.0 | 2,410.0 | 22.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,015.0 | 2,400.0 | 22.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 78,540.0 | 3,460.0 | 22.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 72,990.0 | 3,210.0 | 22.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,700.0 | 600.0 | 22.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.0 | 600.0 | 22.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,800.0 | 600.0 | 23.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,075.0 | 480.0 | 23.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,715.0 | 850.0 | 23.19× faster |
| Arguments: unique equal nan | 8 elements | 10,215.0 | 440.0 | 23.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,515.0 | 2,320.0 | 23.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,255.0 | 3,350.0 | 23.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 500.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,700.0 | 600.0 | 24.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,800.0 | 600.0 | 24.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,400.0 | 460.0 | 24.78× faster |
| Arguments: unique options | 8 elements | 19,115.0 | 760.0 | 25.15× faster |
| Arguments: var correction | 8 × 3, float64 | 10,795.0 | 420.0 | 25.70× faster |
| Array protocol: contains | 3 int64 elements | 1,703.9 | 64.2 | 26.54× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,050.0 | 410.0 | 26.95× faster |
| Arguments: std correction | 8 × 3, float64 | 11,285.0 | 400.0 | 28.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,470.0 | 400.0 | 28.68× faster |
| unique | 3 elements | 7,700.0 | 267.4 | 28.80× faster |
| isclose | 3 elements | 15,895.0 | 431.0 | 36.88× faster |
| std | 3 elements | 11,318.0 | 277.0 | 40.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,365.0 | 930.0 | 46.63× faster |
| unique: axis=0, return index | 8 × 2 | 33,435.0 | 630.0 | 53.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,035.0 | 890.0 | 56.22× faster |
| unique: axis=0, return counts | 8 × 2 | 39,950.0 | 630.0 | 63.41× faster |
| allclose | 3 elements | 18,476.5 | 263.0 | 70.25× faster |
| cross | 3 elements | 18,068.0 | 140.3 | 128.78× faster |
| 3D vector cross product | pre-existing rows | 18,380.0 | 137.5 | 133.67× faster |
| Array protocol: repr | 3 int64 elements | 21,081.0 | 98.5 | 214.02× faster |
| coplanar | 4 points | 24,087.0 | 69.0 | 349.09× faster |
| coplanar | 1,024 points | 1,553,792.0 | 2,134.0 | 728.11× faster |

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
