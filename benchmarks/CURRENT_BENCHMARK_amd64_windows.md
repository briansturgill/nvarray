# nvarray full benchmark (amd64, windows)

**2026-12-16 04:49 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.32× faster** · Average nvarray vs NumPy: **5.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 95.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.5 | 53.1 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 94.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.6 | 52.8 | 1.00× slower |
| asarray | 3 elements | 93.0 | 93.0 | same speed |
| Array method: tobytes | 1,024 elements | 231.3 | 230.7 | 1.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,140.0 | 8,750.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,440.0 | 19,330.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,485.0 | 25,945.0 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,545.0 | 9,870.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 101.1 | 94.4 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,680.0 | 12,740.0 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,840.0 | 25,670.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,331.0 | 5,837.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,495.0 | 11,510.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,030.0 | 9,215.0 | 1.09× faster |
| sinh | 1,024 elements | 9,021.5 | 8,123.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 8,500.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,779.0 | 77,725.5 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,445.0 | 5,760.0 | 1.12× faster |
| Array method: tolist | 3 elements | 134.5 | 120.1 | 1.12× faster |
| sin out | 512 elements | 2,970.0 | 2,635.0 | 1.13× faster |
| log10 | 1,024 elements | 6,048.0 | 5,338.5 | 1.13× faster |
| log2 | 1,024 elements | 9,291.5 | 8,199.0 | 1.13× faster |
| arcsin | 1,024 elements | 7,211.0 | 6,363.0 | 1.13× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,730.0 | 7,680.0 | 1.14× faster |
| Output reuse: trunc | 512 × 3, float64 | 890.0 | 780.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 340.1 | 297.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,240.0 | 7,170.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,477.0 | 64,527.0 | 1.15× faster |
| Output reuse: log | 512 × 3, float64 | 8,610.0 | 7,360.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,138.0 | 14,624.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,996.0 | 57,895.5 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,783.0 | 47,213.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 257.5 | 216.5 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,760.2 | 2,304.3 | 1.20× faster |
| arcsinh | 1,024 elements | 20,534.0 | 17,115.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| log | 1,024 elements | 6,016.5 | 4,993.0 | 1.20× faster |
| exp | 1,024 elements | 5,783.5 | 4,798.5 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| arctan | 1,024 elements | 6,055.5 | 4,995.0 | 1.21× faster |
| Array method: transpose | 3 elements | 238.5 | 195.5 | 1.22× faster |
| Array method: reshape | 1,024 elements | 216.3 | 177.1 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.0 | 171.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,780.0 | 3,860.0 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,410.0 | 11,420.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,300.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,300.0 | 11,055.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| log1p | 1,024 elements | 9,194.0 | 7,005.5 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.0 | 129.5 | 1.31× faster |
| trunc | 1,024 elements | 817.0 | 616.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| floor | 1,024 elements | 723.2 | 538.1 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,500.0 | 1.36× faster |
| Array method: reshape | 3 elements | 214.9 | 157.4 | 1.37× faster |
| Output reuse: sin | 512 × 3, float64 | 5,155.0 | 3,760.0 | 1.37× faster |
| fmin | 1,024 elements | 890.0 | 645.0 | 1.38× faster |
| logical not | 1,024 elements | 1,177.2 | 851.9 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,950.0 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| fmax | 1,024 elements | 883.0 | 629.5 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 920.0 | 1.41× faster |
| fmin.different | 1,024 elements | 885.0 | 626.0 | 1.41× faster |
| float64 | scalar 1,024 | 131.0 | 92.5 | 1.42× faster |
| float64 | scalar 3 | 132.5 | 93.5 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: exp | 512 × 3, float64 | 10,390.0 | 7,225.0 | 1.44× faster |
| minimum | 1,024 elements | 860.6 | 597.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,275.0 | 2,960.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,700.0 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,380.0 | 1,630.0 | 1.46× faster |
| ceil | 1,024 elements | 767.1 | 525.0 | 1.46× faster |
| divide | 1,024 elements | 1,035.7 | 708.6 | 1.46× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,460.2 | 2,359.2 | 1.47× faster |
| iterable | 1,024 elements | 133.5 | 91.0 | 1.47× faster |
| iterable | 3 elements | 134.0 | 91.0 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 570.0 | 1.47× faster |
| maximum | 1,024 elements | 865.9 | 584.3 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| isnan | 1,024 elements | 746.0 | 503.0 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 390.0 | 1.49× faster |
| Arguments: bincount weights | 512 elements | 1,220.0 | 820.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,470.0 | 18,450.0 | 1.49× faster |
| pow | 3 elements | 482.7 | 324.1 | 1.49× faster |
| power | 3 elements | 482.8 | 323.8 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 580.0 | 1.50× faster |
| add | 3 elements | 426.0 | 282.9 | 1.51× faster |
| multiply | 3 elements | 425.3 | 280.7 | 1.52× faster |
| integer minimum | 1,024 elements, int64 | 811.6 | 530.7 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 2,900.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,600.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,935.0 | 1,860.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 380.0 | 1.58× faster |
| sqrt | 1,024 elements | 1,190.4 | 753.8 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 695.0 | 440.0 | 1.58× faster |
| atleast 1d | 3 elements | 301.0 | 190.5 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,655.0 | 19,395.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 301.0 | 190.0 | 1.58× faster |
| frombuffer.writable | 3 elements | 240.5 | 150.5 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 852.5 | 531.4 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| sqrt out | 512 elements | 820.0 | 510.0 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 555.0 | 345.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,500.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 3,000.0 | 1.63× faster |
| true divide | 1,024 elements | 1,107.9 | 678.3 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 525.0 | 320.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,480.0 | 900.0 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 760.0 | 1.64× faster |
| Array method: ravel | 3 elements | 152.5 | 92.4 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 920.0 | 1.65× faster |
| Array method: ravel | 1,024 elements | 152.8 | 92.4 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 515.0 | 310.0 | 1.66× faster |
| mod | 3 elements | 460.4 | 277.1 | 1.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,290.0 | 3,770.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 244.5 | 146.5 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,050.0 | 13,800.0 | 1.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,060.0 | 7,790.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| remainder | 3 elements | 466.0 | 277.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| zeros | 3 elements | 176.3 | 104.5 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 13,700.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,680.0 | 990.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 2,000.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,166.8 | 4,148.7 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 13,300.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 630.0 | 1.73× faster |
| sign | 1,024 elements | 1,511.1 | 873.1 | 1.73× faster |
| isfinite | 1,024 elements | 776.0 | 447.5 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,050.0 | 13,850.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,050.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,100.0 | 13,850.0 | 1.74× faster |
| round.decimals | 1,024 elements | 3,934.5 | 2,252.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| true divide | 3 elements | 416.3 | 237.8 | 1.75× faster |
| logical or | 1,024 elements | 1,585.5 | 903.0 | 1.76× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| empty | 3 elements | 183.5 | 104.1 | 1.76× faster |
| trunc | 3 elements | 442.5 | 250.5 | 1.77× faster |
| negative | 1,024 elements | 709.6 | 401.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,550.0 | 15,510.0 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,750.0 | 985.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,200.0 | 1.78× faster |
| nvarray | 3 elements | 184.7 | 103.6 | 1.78× faster |
| around.decimals | 1,024 elements | 3,963.0 | 2,220.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 3,300.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,770.0 | 15,520.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| flip | 1,024 elements | 524.0 | 292.0 | 1.79× faster |
| divide | 3 elements | 416.5 | 231.9 | 1.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,015.0 | 7,790.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,618.5 | 1,451.2 | 1.80× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,445.5 | 2,462.4 | 1.81× faster |
| flip | 3 elements | 525.0 | 290.5 | 1.81× faster |
| fmin | 3 elements | 465.0 | 256.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| floor divide | 3 elements | 466.1 | 256.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,650.0 | 2,000.0 | 1.83× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,275.0 | 2,890.0 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,647.4 | 1,446.1 | 1.83× faster |
| subtract | 3 elements | 442.5 | 241.5 | 1.83× faster |
| var | 1,024 elements | 11,878.0 | 6,482.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 560.0 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 3,080.0 | 1,670.0 | 1.84× faster |
| greater | 1,024 elements | 750.3 | 406.8 | 1.84× faster |
| Array method: min | 1,024 elements | 930.4 | 504.3 | 1.84× faster |
| fabs | 3 elements | 430.0 | 233.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.0 | 5,200.0 | 1.85× faster |
| logical and | 1,024 elements | 1,586.2 | 858.4 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,850.0 | 12,900.0 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,554.7 | 838.8 | 1.85× faster |
| zeros | 1,024 elements | 328.6 | 176.9 | 1.86× faster |
| greater equal | 1,024 elements | 753.2 | 404.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| signbit | 1,024 elements | 741.0 | 396.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,600.0 | 12,600.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| fmax | 3 elements | 478.5 | 255.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,650.0 | 12,600.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,720.0 | 15,275.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,800.0 | 5,200.0 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| subtract | 1,024 elements | 752.4 | 398.9 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,650.0 | 12,000.0 | 1.89× faster |
| abs | 1,024 elements | 746.4 | 394.9 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,355.0 | 15,475.0 | 1.90× faster |
| ndim | 3 elements | 222.0 | 117.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,000.0 | 1.90× faster |
| ndim | 1,024 elements | 220.5 | 116.0 | 1.90× faster |
| sinh | 3 elements | 443.0 | 233.0 | 1.90× faster |
| absolute | 1,024 elements | 748.4 | 393.6 | 1.90× faster |
| size | 3 elements | 259.0 | 136.0 | 1.90× faster |
| integer absolute | 1,024 elements, int64 | 1,084.5 | 569.4 | 1.90× faster |
| empty like | 3 elements | 334.5 | 175.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,709.4 | 1,421.0 | 1.91× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,600.0 | 12,350.0 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 480.2 | 251.1 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 11,950.0 | 1.92× faster |
| isscalar | 3 elements | 643.0 | 335.5 | 1.92× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,200.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.0 | 12,100.0 | 1.93× faster |
| 3D vector addition | pre-existing rows | 479.3 | 248.9 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 476.5 | 247.3 | 1.93× faster |
| interp.periodic | 1,024 elements | 51,749.0 | 26,855.5 | 1.93× faster |
| integer abs | 1,024 elements, int64 | 1,080.9 | 559.8 | 1.93× faster |
| isscalar | 1,024 elements | 644.5 | 333.5 | 1.93× faster |
| equal | 1,024 elements | 724.4 | 374.4 | 1.93× faster |
| size | 1,024 elements | 260.5 | 134.5 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| Array protocol: unpickle | 3 int64 elements | 3,853.0 | 1,985.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| add | 1,024 elements | 802.6 | 413.2 | 1.94× faster |
| 2D vector addition | pre-existing rows | 477.4 | 245.3 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 380.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| square | 3 elements | 436.5 | 223.5 | 1.95× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,120.4 | 572.7 | 1.96× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 260.0 | 1.96× faster |
| Array method: max | 1,024 elements | 922.9 | 470.2 | 1.96× faster |
| less | 1,024 elements | 733.8 | 373.8 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 11,450.0 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 11,500.0 | 1.97× faster |
| 2D vector subtraction | pre-existing rows | 483.6 | 244.7 | 1.98× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,780.0 | 900.0 | 1.98× faster |
| log1p | 3 elements | 407.5 | 205.0 | 1.99× faster |
| arctan | 3 elements | 400.0 | 201.0 | 1.99× faster |
| arcsinh | 3 elements | 468.5 | 235.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| var | 3 elements | 9,943.5 | 4,969.0 | 2.00× faster |
| integer remainder | 1,024 elements, int64 | 7,967.5 | 3,975.5 | 2.00× faster |
| mod | 1,024 elements | 14,890.5 | 7,417.8 | 2.01× faster |
| integer add | 3 elements, int64 | 417.2 | 206.9 | 2.02× faster |
| integer mod | 1,024 elements, int64 | 7,975.6 | 3,948.1 | 2.02× faster |
| Output reuse: square | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| empty | 1,024 elements | 228.3 | 112.5 | 2.03× faster |
| remainder | 1,024 elements | 14,925.5 | 7,351.1 | 2.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,967.1 | 3,919.9 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 417.0 | 204.5 | 2.04× faster |
| nvarray | 1,024 elements | 328.9 | 161.0 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,735.0 | 2,800.0 | 2.05× faster |
| rint | 3 elements | 413.0 | 201.5 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,450.0 | 1,195.0 | 2.05× faster |
| Array method: flatten | 3 elements | 281.0 | 136.9 | 2.05× faster |
| argmax | 1,024 elements | 1,302.5 | 633.5 | 2.06× faster |
| power | 1,024 elements | 17,634.5 | 8,563.8 | 2.06× faster |
| arcsin | 3 elements | 426.5 | 207.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 475.0 | 2.06× faster |
| normalize | 1,024 elements | 3,278.0 | 1,587.5 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| not equal | 1,024 elements | 718.7 | 347.7 | 2.07× faster |
| multiply | 1,024 elements | 822.4 | 397.3 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| pow | 1,024 elements | 17,909.5 | 8,592.3 | 2.08× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| logical xor | 3 elements | 452.5 | 216.6 | 2.09× faster |
| expm1 | 3 elements | 429.5 | 205.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,560.0 | 11,230.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| logical or | 3 elements | 434.8 | 207.0 | 2.10× faster |
| exp | 3 elements | 433.5 | 205.5 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 437.0 | 207.1 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| left shift | 3 elements | 424.2 | 200.7 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,750.0 | 2.11× faster |
| Array method: copy | 3 elements | 276.9 | 130.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,600.0 | 2.12× faster |
| fmin.different | 3 elements | 436.0 | 206.0 | 2.12× faster |
| integer subtract | 3 elements, int64 | 415.2 | 196.1 | 2.12× faster |
| degrees | 3 elements | 364.0 | 171.7 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,100.0 | 2.12× faster |
| rad2deg | 3 elements | 372.3 | 175.4 | 2.12× faster |
| arctan2 | 1,024 elements | 13,871.0 | 6,530.1 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 400.0 | 2.12× faster |
| log2 | 3 elements | 442.0 | 207.5 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,950.0 | 2.14× faster |
| right shift | 3 elements | 425.1 | 199.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,450.0 | 9,100.0 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,570.0 | 2,600.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| array | 3 elements | 391.6 | 182.3 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| log | 3 elements | 435.0 | 202.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 375.0 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,535.0 | 710.0 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 440.5 | 203.6 | 2.16× faster |
| log10 | 3 elements | 429.5 | 198.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 2,600.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| radians | 3 elements | 369.6 | 169.8 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,500.0 | 2.18× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| Output reuse: negative | 512 × 3, float64 | 830.0 | 380.0 | 2.18× faster |
| less equal | 1,024 elements | 751.3 | 343.9 | 2.18× faster |
| deg2rad | 3 elements | 389.9 | 178.3 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,350.0 | 2,900.0 | 2.19× faster |
| fromiter | 3 elements | 715.0 | 326.5 | 2.19× faster |
| arctan2 | 3 elements | 464.1 | 211.7 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,950.0 | 1,800.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.0 | 750.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,700.0 | 4,400.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,400.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 3,400.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,600.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,600.0 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 12,250.0 | 2.22× faster |
| atleast 2d | 3 elements | 608.5 | 274.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,100.0 | 12,200.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| integer pow | 3 elements, int64 | 412.8 | 185.5 | 2.23× faster |
| isinf | 1,024 elements | 773.5 | 347.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 611.5 | 274.0 | 2.23× faster |
| square | 1,024 elements | 797.5 | 357.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,610.0 | 720.0 | 2.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,320.0 | 590.0 | 2.24× faster |
| integer power | 3 elements, int64 | 416.3 | 186.0 | 2.24× faster |
| matmul | 1,024 elements | 1,049.3 | 468.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,350.0 | 12,200.0 | 2.24× faster |
| isnan | 3 elements | 438.5 | 195.5 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 12,200.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 610.0 | 2.25× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,935.0 | 14,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,500.0 | 9,100.0 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 6,343.3 | 2,811.9 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 11,700.0 | 2.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,140.0 | 1,380.0 | 2.28× faster |
| frombuffer | 3 elements | 263.0 | 115.5 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 8,800.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,550.0 | 11,650.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,000.0 | 9,200.0 | 2.28× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 11,500.0 | 2.29× faster |
| signbit | 3 elements | 431.5 | 188.5 | 2.29× faster |
| integer remainder | 3 elements, int64 | 436.8 | 190.5 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| integer greater | 1,024 elements, int64 | 816.4 | 355.8 | 2.29× faster |
| around.decimals | 3 elements | 2,566.0 | 1,118.0 | 2.30× faster |
| integer less equal | 1,024 elements, int64 | 816.9 | 355.9 | 2.30× faster |
| greater | 3 elements | 443.7 | 193.3 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,650.0 | 11,600.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| in-place mod | 1,024 elements | 9,200.0 | 4,000.0 | 2.30× faster |
| integer less | 1,024 elements, int64 | 818.9 | 356.0 | 2.30× faster |
| bitwise xor | 3 elements | 428.7 | 186.3 | 2.30× faster |
| cumprod | 1,024 elements | 5,026.2 | 2,183.4 | 2.30× faster |
| isfinite | 3 elements | 436.5 | 189.5 | 2.30× faster |
| frombuffer | 1,024 elements | 263.5 | 114.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| bitwise and | 3 elements | 430.4 | 186.1 | 2.31× faster |
| integer equal | 3 elements, int64 | 424.7 | 183.6 | 2.31× faster |
| integer mod | 3 elements, int64 | 437.9 | 189.3 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,600.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 424.1 | 183.2 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,970.0 | 850.0 | 2.32× faster |
| integer less equal | 3 elements, int64 | 426.5 | 183.8 | 2.32× faster |
| integer pow | 1,024 elements, int64 | 2,158.1 | 929.5 | 2.32× faster |
| not equal | 3 elements | 438.4 | 188.8 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,700.0 | 2.32× faster |
| integer power | 1,024 elements, int64 | 2,163.2 | 930.3 | 2.33× faster |
| integer greater equal | 1,024 elements, int64 | 819.5 | 352.1 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: greater equal | 512 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| integer less | 3 elements, int64 | 420.3 | 179.4 | 2.34× faster |
| floor divide | 1,024 elements | 14,983.0 | 6,394.6 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| greater equal | 3 elements | 445.1 | 189.4 | 2.35× faster |
| integer greater equal | 3 elements, int64 | 424.2 | 180.4 | 2.35× faster |
| integer greater | 3 elements, int64 | 427.5 | 181.8 | 2.35× faster |
| Output reuse: amax | 512 × 3, float64 | 16,275.0 | 6,915.0 | 2.35× faster |
| isinf | 3 elements | 441.5 | 187.0 | 2.36× faster |
| bitwise or | 3 elements | 442.6 | 187.1 | 2.37× faster |
| logical and | 3 elements | 432.6 | 182.8 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,500.0 | 2.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| rint | 1,024 elements | 807.5 | 339.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| copysign | 3 elements | 450.5 | 188.5 | 2.39× faster |
| ceil | 3 elements | 400.3 | 167.3 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 479.1 | 199.6 | 2.40× faster |
| round.decimals | 3 elements | 2,540.0 | 1,057.0 | 2.40× faster |
| hypot | 3 elements | 432.6 | 179.9 | 2.40× faster |
| less | 3 elements | 442.5 | 183.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 459.1 | 189.6 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: greater | 512 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| Output reuse: amin | 512 × 3, float64 | 16,025.0 | 6,595.0 | 2.43× faster |
| equal | 3 elements | 446.7 | 183.8 | 2.43× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| Array method: astype | 3 elements | 378.6 | 155.4 | 2.44× faster |
| column stack | 1,024 elements | 3,584.0 | 1,471.0 | 2.44× faster |
| operator.matmul | 1,024 elements | 1,028.5 | 422.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: positive | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,790.0 | 1,550.0 | 2.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,010.0 | 1,230.0 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 464.0 | 189.4 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 480.9 | 196.0 | 2.45× faster |
| Array method: astype | 1,024 elements | 1,099.1 | 447.3 | 2.46× faster |
| less equal | 3 elements | 450.7 | 183.4 | 2.46× faster |
| floor | 3 elements | 388.3 | 157.7 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,268.2 | 920.8 | 2.46× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| bincount | 3 elements | 518.0 | 210.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| interp.unordered | 1,024 elements | 37,657.5 | 15,226.0 | 2.47× faster |
| integer negative | 1,024 elements, int64 | 689.7 | 278.6 | 2.48× faster |
| dot | 1,024 elements | 889.2 | 358.9 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 270.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.0 | 10,800.0 | 2.49× faster |
| integer equal | 1,024 elements, int64 | 763.9 | 306.4 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,100.0 | 10,850.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,000.0 | 10,800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,150.0 | 460.0 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,910.0 | 1,960.0 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,950.0 | 2.51× faster |
| integer divmod | 3 elements, int64 | 1,056.6 | 420.1 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,800.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 790.7 | 312.4 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 405.0 | 160.0 | 2.53× faster |
| reshape | 1,024 elements | 762.5 | 300.5 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,600.0 | 2.54× faster |
| concatenate | 3 elements | 770.5 | 303.5 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,650.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 6,530.0 | 2,560.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.0 | 8,200.0 | 2.55× faster |
| operator.divmod | 3 elements | 1,148.6 | 448.9 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 7,400.0 | 2.57× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| operator.left shift | 3 elements | 471.7 | 183.6 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| operator.right shift | 3 elements | 469.0 | 182.1 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| arccos | 3 elements | 407.3 | 157.5 | 2.59× faster |
| 3D vector subtraction | pre-existing rows | 625.4 | 241.8 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,150.0 | 7,400.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| squeeze | 1 × 16 × 64 | 395.0 | 152.5 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 1,600.0 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 468.1 | 180.2 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| operator.floordiv | 3 elements | 493.6 | 189.3 | 2.61× faster |
| minimum | 3 elements | 442.3 | 169.6 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,100.0 | 10,000.0 | 2.61× faster |
| tan | 3 elements | 400.6 | 153.3 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| maximum | 3 elements | 443.7 | 169.5 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,550.0 | 10,500.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| copy | 3 elements | 591.0 | 224.5 | 2.63× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 580.0 | 2.64× faster |
| integer operator.less | 1,024 elements, int64 | 883.8 | 335.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,200.0 | 8,400.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| logical xor | 1,024 elements | 2,208.2 | 832.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,550.0 | 10,000.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.0 | 9,900.0 | 2.66× faster |
| cos | 3 elements | 397.4 | 149.3 | 2.66× faster |
| integer positive | 3 elements, int64 | 383.9 | 144.2 | 2.66× faster |
| Array method: flatten | 1,024 elements | 535.5 | 201.1 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 9,900.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| invert | 3 elements | 389.7 | 145.8 | 2.67× faster |
| logical not | 3 elements | 378.5 | 141.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 7,700.0 | 2.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 914.7 | 340.9 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,750.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| nanmin | 1,024 elements, finite/NaN | 3,413.0 | 1,267.0 | 2.69× faster |
| nonzero | 3 elements | 594.0 | 220.5 | 2.69× faster |
| integer operator.negative | 1,024 elements, int64 | 731.0 | 271.3 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 437.0 | 162.0 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 957.6 | 354.7 | 2.70× faster |
| integer negative | 3 elements, int64 | 390.0 | 144.4 | 2.70× faster |
| bitwise not | 3 elements | 392.0 | 145.1 | 2.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,700.0 | 2.70× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 440.0 | 2.70× faster |
| integer minimum | 3 elements, int64 | 426.0 | 157.5 | 2.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 916.2 | 338.7 | 2.71× faster |
| positive | 3 elements | 397.3 | 146.8 | 2.71× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| integer maximum | 3 elements, int64 | 427.2 | 157.4 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,200.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,400.0 | 2.71× faster |
| indices | 32 × 32 | 4,261.5 | 1,570.0 | 2.71× faster |
| nanmax | 1,024 elements, finite/NaN | 3,402.5 | 1,252.5 | 2.72× faster |
| transpose | 1 × 3 | 444.5 | 163.5 | 2.72× faster |
| bitwise invert | 3 elements | 394.1 | 144.9 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| operator.xor | 3 elements | 470.0 | 172.6 | 2.72× faster |
| result type | 3 elements | 221.9 | 81.4 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| result type | 1,024 elements | 222.0 | 81.2 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,750.0 | 6,850.0 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 478.2 | 174.7 | 2.74× faster |
| reshape | 3 elements | 773.5 | 282.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,350.0 | 2.74× faster |
| sign | 3 elements | 384.1 | 140.1 | 2.74× faster |
| unravel index | 3 elements | 901.0 | 328.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.bitwise and | 3 elements, int64 | 474.5 | 171.9 | 2.76× faster |
| integer subtract | 1,024 elements, int64 | 1,052.3 | 380.7 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 6,800.0 | 2.76× faster |
| squared length | 1,024 elements | 944.9 | 340.8 | 2.77× faster |
| Array method: copy | 1,024 elements | 549.3 | 197.7 | 2.78× faster |
| shape | 3 elements | 254.5 | 91.5 | 2.78× faster |
| integer absolute | 3 elements, int64 | 383.5 | 137.8 | 2.78× faster |
| count nonzero | 3 elements | 319.0 | 114.5 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 470.6 | 168.9 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,100.0 | 2,900.0 | 2.79× faster |
| integer abs | 3 elements, int64 | 381.9 | 136.5 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| shape | 1,024 elements | 255.0 | 91.0 | 2.80× faster |
| Arguments: interp period | 512 elements | 22,075.0 | 7,875.0 | 2.80× faster |
| inner | 1,024 elements | 1,152.0 | 410.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,900.0 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 472.6 | 167.6 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,300.0 | 7,550.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| bitwise invert | 1,024 elements | 1,057.4 | 372.3 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 481.4 | 169.2 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 4,600.0 | 2.85× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 235.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 474.0 | 166.1 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 472.1 | 165.4 | 2.85× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,800.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,665.0 | 930.0 | 2.87× faster |
| diagonal | 32 × 32 | 736.5 | 257.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| sin | 3 elements | 381.4 | 132.9 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,190.0 | 1,460.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,446.8 | 502.7 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 471.4 | 163.7 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 483.1 | 167.7 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| concatenate | 1,024 elements | 1,386.5 | 479.5 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| bitwise not | 1,024 elements | 1,076.4 | 368.2 | 2.92× faster |
| sqrt | 3 elements | 384.7 | 131.2 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 862.0 | 290.5 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,750.0 | 2.97× faster |
| Output reuse: invert | 512 × 3, int64 | 1,250.0 | 420.0 | 2.98× faster |
| random.rand | 1,024 elements | 7,048.5 | 2,363.0 | 2.98× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,695.0 | 2,240.0 | 2.99× faster |
| integer operator.equal | 1,024 elements, int64 | 854.0 | 285.6 | 2.99× faster |
| absolute | 3 elements | 406.1 | 135.4 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| abs | 3 elements | 407.7 | 135.6 | 3.01× faster |
| empty like | 1,024 elements | 507.5 | 168.5 | 3.01× faster |
| where | 1,024 elements | 2,219.9 | 736.2 | 3.02× faster |
| argmin | 1,024 elements | 1,323.5 | 438.5 | 3.02× faster |
| integer operator.equal | 3 elements, int64 | 487.5 | 161.1 | 3.03× faster |
| squared distance | 1,024 elements | 2,005.4 | 662.0 | 3.03× faster |
| array equiv | 3 elements | 1,814.5 | 596.5 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,440.0 | 800.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,200.0 | 1,700.0 | 3.06× faster |
| 3D vector unary plus | pre-existing rows | 428.0 | 139.2 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.0 | 4,600.0 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,130.0 | 2,300.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| negative | 3 elements | 397.5 | 127.5 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| Array method: prod | 3 elements | 721.0 | 230.5 | 3.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 360.0 | 3.14× faster |
| bitwise or | 1,024 elements | 1,071.8 | 341.2 | 3.14× faster |
| integer operator.invert | 1,024 elements, int64 | 1,085.4 | 345.2 | 3.14× faster |
| invert | 1,024 elements | 1,075.7 | 341.6 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 431.5 | 136.9 | 3.15× faster |
| Arguments: index range | 512 × 3, float64 | 30,375.0 | 9,635.0 | 3.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,550.0 | 4,600.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| squeeze | 1 × 3 | 385.0 | 121.5 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| vecdot | 1,024 elements | 960.0 | 302.0 | 3.18× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,900.0 | 5,000.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 2,100.0 | 660.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 420.5 | 132.0 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 690.0 | 3.19× faster |
| bool | scalar 3 | 285.5 | 89.5 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 425.6 | 133.4 | 3.19× faster |
| integer operator.invert | 3 elements, int64 | 415.2 | 129.9 | 3.20× faster |
| frombuffer.offset | 3 elements | 537.5 | 168.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,680.0 | 1,150.0 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 7,400.0 | 2,310.0 | 3.20× faster |
| bool | scalar 1,024 | 287.0 | 89.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,500.0 | 4,200.0 | 3.21× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,810.0 | 3,050.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,150.0 | 3.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| 2D vector absolute value | pre-existing rows | 406.8 | 126.4 | 3.22× faster |
| sort | 3 elements, non-monotonic | 975.5 | 303.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 4,500.0 | 3.22× faster |
| copy | 1,024 elements | 935.5 | 290.0 | 3.23× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 3D vector absolute value | pre-existing rows | 409.8 | 126.5 | 3.24× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,560.0 | 790.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 538.5 | 166.0 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,054.5 | 2,790.3 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| take | 1,024 elements | 4,537.0 | 1,396.0 | 3.25× faster |
| operator.divmod | 1,024 elements | 9,193.2 | 2,819.2 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,900.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,610.0 | 490.0 | 3.29× faster |
| Array method: all | 1,024 elements | 2,514.7 | 764.1 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,650.0 | 4,450.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 4,100.0 | 3.29× faster |
| bincount | 1,024 elements | 1,579.5 | 479.5 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 7,090.0 | 2,150.0 | 3.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,730.0 | 1,130.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,150.0 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 480.0 | 3.31× faster |
| divmod | 1,024 elements | 14,518.0 | 4,380.1 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,250.0 | 980.0 | 3.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,305.0 | 4,610.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,900.0 | 3.32× faster |
| bitwise and | 1,024 elements | 1,138.8 | 342.9 | 3.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,075.0 | 2,130.0 | 3.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,700.0 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 421.4 | 126.7 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| column stack | 3 elements | 2,280.5 | 684.0 | 3.33× faster |
| vstack | 1,024 elements | 3,281.5 | 983.5 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,505.0 | 750.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,247.4 | 373.0 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,296.0 | 9,954.3 | 3.34× faster |
| Array method: min | 3 elements | 691.9 | 206.6 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| diagonal | 1 × 3 | 919.0 | 273.5 | 3.36× faster |
| bitwise xor | 1,024 elements | 1,148.5 | 341.4 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,500.0 | 4,000.0 | 3.38× faster |
| isclose | 1,024 elements | 20,166.0 | 5,974.5 | 3.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,600.0 | 770.0 | 3.38× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 450.0 | 3.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,320.0 | 390.0 | 3.38× faster |
| unique: return counts | 512 elements | 14,405.0 | 4,255.0 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,819.5 | 536.5 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,450.0 | 1,900.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,350.0 | 4,500.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 4,500.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: fromiter count | 512 Python integers | 9,250.0 | 2,695.0 | 3.43× faster |
| integer multiply | 1,024 elements, int64 | 1,118.7 | 325.6 | 3.44× faster |
| arange | 3 elements | 461.8 | 134.4 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 965.9 | 280.9 | 3.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 725.0 | 210.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,450.0 | 3.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,980.0 | 860.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| Array method: max | 3 elements | 712.8 | 205.5 | 3.47× faster |
| count nonzero | 1,024 elements | 1,060.5 | 305.5 | 3.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 4,400.0 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,011.7 | 290.2 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,500.0 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 992.6 | 284.4 | 3.49× faster |
| random.uniform | 1,024 elements | 9,280.5 | 2,658.0 | 3.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,010.3 | 289.3 | 3.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 440.0 | 3.50× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 382.0 | 109.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 968.2 | 276.2 | 3.51× faster |
| integer floor divide | 1,024 elements, int64 | 7,992.9 | 2,277.8 | 3.51× faster |
| Array method: sum | 1,024 elements | 973.7 | 277.4 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 978.9 | 278.4 | 3.52× faster |
| eye | 32 × 32 | 1,677.0 | 476.5 | 3.52× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,010.8 | 287.2 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| Array protocol: iter | 1,024 int64 elements | 33,154.0 | 9,385.4 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,950.0 | 3.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,265.0 | 640.0 | 3.54× faster |
| fromiter | 1,024 elements | 17,829.0 | 5,035.0 | 3.54× faster |
| moveaxis | 1 × 3 | 2,509.0 | 708.0 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,009.4 | 284.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| random.rand | 3 elements | 668.0 | 187.5 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 3,950.0 | 3.57× faster |
| Output reuse: minimum | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| array equal | 3 elements | 1,447.5 | 404.5 | 3.58× faster |
| operator.floordiv | 1,024 elements | 8,128.5 | 2,268.7 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,005.0 | 280.3 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 973.9 | 271.6 | 3.59× faster |
| vstack | 3 elements | 2,532.5 | 706.0 | 3.59× faster |
| fliplr | 3 elements | 460.0 | 128.0 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 979.9 | 272.4 | 3.60× faster |
| moveaxis | 16 × 64 | 2,574.0 | 715.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 8,160.0 | 2,265.0 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 955.8 | 265.2 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,010.4 | 280.0 | 3.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 1,800.0 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 8,780.0 | 2,430.0 | 3.61× faster |
| fliplr | 1,024 elements | 459.5 | 127.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as left operand | 980.8 | 270.6 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 270.0 | 3.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,525.0 | 420.0 | 3.63× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 2,500.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,860.0 | 510.0 | 3.65× faster |
| operator.xor | 1,024 elements | 1,181.8 | 323.8 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.0 | 3,600.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,500.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 450.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| cumsum | 1,024 elements | 4,333.5 | 1,178.0 | 3.68× faster |
| diag | 3 elements | 1,324.5 | 360.0 | 3.68× faster |
| divmod | 3 elements | 1,165.2 | 316.4 | 3.68× faster |
| diag | 32 elements | 1,716.0 | 465.0 | 3.69× faster |
| unique: return index | 512 elements | 15,935.0 | 4,305.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 3,900.0 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 976.9 | 263.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,400.0 | 3,600.0 | 3.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,830.0 | 760.0 | 3.72× faster |
| integer add | 1,024 elements, int64 | 1,150.4 | 308.7 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| allclose | 1,024 elements | 22,497.5 | 6,019.0 | 3.74× faster |
| flatnonzero | 3 elements | 1,149.5 | 307.5 | 3.74× faster |
| ptp | 1,024 elements | 3,054.5 | 817.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,650.0 | 3,900.0 | 3.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 330.0 | 3.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 210.0 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,700.0 | 3.76× faster |
| linspace: retstep=True | 512 samples | 6,590.0 | 1,750.0 | 3.77× faster |
| ix  | 1,024 elements | 2,153.7 | 571.1 | 3.77× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| diff | 3 elements | 2,200.5 | 581.0 | 3.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,224.8 | 323.3 | 3.79× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| linspace: endpoint=False | 512 samples | 5,575.0 | 1,470.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| int64 | scalar 3 | 330.0 | 86.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 1,400.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,710.0 | 1,230.0 | 3.83× faster |
| intp | scalar 3 | 329.5 | 86.0 | 3.83× faster |
| integer operator.add | 1,024 elements, int64 | 1,137.9 | 296.9 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,050.0 | 3,400.0 | 3.84× faster |
| trace | 32 × 32 | 1,282.5 | 334.0 | 3.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 940.0 | 3.84× faster |
| amin | 1,024 elements | 1,556.6 | 405.2 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,550.0 | 1,700.0 | 3.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 935.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,450.0 | 4,000.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,450.0 | 4,000.0 | 3.86× faster |
| 2D vector negation | pre-existing rows | 441.5 | 114.2 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 3D vector negation | pre-existing rows | 442.6 | 114.4 | 3.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,880.0 | 485.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,230.0 | 830.0 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,250.0 | 3,400.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,031.3 | 264.5 | 3.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 759.3 | 194.5 | 3.90× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 320.0 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 760.3 | 194.6 | 3.91× faster |
| arange | 1,024 elements | 789.1 | 201.7 | 3.91× faster |
| ix  | 3 elements | 2,150.9 | 549.4 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| intp | scalar 1,024 | 333.0 | 85.0 | 3.92× faster |
| eye | 2 × 2 | 1,434.0 | 366.0 | 3.92× faster |
| Arguments: index range | 8 × 3, float64 | 2,510.0 | 640.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 3,900.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| int64 | scalar 1,024 | 332.5 | 84.5 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,261.7 | 319.9 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,630.0 | 3,455.0 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 621.9 | 157.6 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 3,900.0 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,500.0 | 3.96× faster |
| Array method: any | 3 elements | 1,516.0 | 381.0 | 3.98× faster |
| clip | 1,024 elements | 2,748.4 | 690.4 | 3.98× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 690.0 | 3.99× faster |
| array equiv | 1,024 elements | 2,887.0 | 724.0 | 3.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,140.0 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,450.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,165.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| array equal | 1,024 elements | 2,296.0 | 574.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 754.2 | 188.2 | 4.01× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,246.2 | 310.7 | 4.01× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| take | 3 elements | 1,059.5 | 262.5 | 4.04× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,615.0 | 400.0 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 797.5 | 197.4 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| distance | 1,024 elements | 2,904.8 | 715.3 | 4.06× faster |
| 3D vector addition | existing row, tuple as left operand | 797.3 | 195.7 | 4.07× faster |
| Output reuse: right shift | 8 × 3, int64 | 815.0 | 200.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 762.0 | 186.9 | 4.08× faster |
| copysign | 1,024 elements | 2,848.5 | 698.5 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 3,800.0 | 4.08× faster |
| stack | 1,024 elements | 3,238.8 | 793.6 | 4.08× faster |
| transpose | 16 × 64 | 653.0 | 160.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 761.5 | 186.2 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 330.0 | 4.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| amax | 1,024 elements | 1,598.3 | 389.6 | 4.10× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,580.0 | 385.0 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,890.0 | 460.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,260.0 | 790.0 | 4.13× faster |
| 2D vector addition | existing row, tuple as left operand | 761.0 | 184.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 887.3 | 214.1 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 797.4 | 191.9 | 4.16× faster |
| determinant | 32 × 32 | 10,795.0 | 2,592.5 | 4.16× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,790.0 | 910.0 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: searchsorted right | 8 elements | 1,170.0 | 280.0 | 4.18× faster |
| identity | 2 × 2 | 1,710.0 | 409.0 | 4.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 560.0 | 4.20× faster |
| cross | 1,024 × 3 | 26,014.5 | 6,185.5 | 4.21× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,010.0 | 715.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| trace | 1 × 3 | 1,246.5 | 295.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 754.3 | 178.4 | 4.23× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,565.0 | 370.0 | 4.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 805.0 | 190.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 799.5 | 188.1 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 800.7 | 188.2 | 4.25× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| linalg.det | 32 × 32 | 11,177.0 | 2,613.9 | 4.28× faster |
| broadcast arrays | 3 elements | 1,525.5 | 356.5 | 4.28× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 320.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 794.6 | 185.2 | 4.29× faster |
| identity | 32 × 32 | 2,239.0 | 521.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 1,500.0 | 4.30× faster |
| ravel multi index | 3 elements | 1,140.5 | 265.0 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,830.0 | 1,120.0 | 4.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| isneginf | 1,024 elements | 2,773.0 | 642.5 | 4.32× faster |
| broadcast arrays | 1,024 elements | 1,537.0 | 356.0 | 4.32× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,800.0 | 2,500.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,240.0 | 1,670.0 | 4.34× faster |
| Array protocol: contains | 1,024 int64 elements | 2,402.5 | 553.6 | 4.34× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 756.7 | 174.2 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,450.0 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.8 | 182.2 | 4.36× faster |
| positive | 1,024 elements | 885.3 | 203.2 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| rollaxis | 1 × 3 | 826.5 | 189.5 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 1,500.0 | 4.37× faster |
| integer positive | 1,024 elements, int64 | 916.4 | 209.5 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,800.0 | 4.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,495.0 | 340.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 250.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,730.0 | 1,755.0 | 4.40× faster |
| rollaxis | 16 × 64 | 843.5 | 191.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,000.0 | 4.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,950.0 | 5,400.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 550.0 | 4.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,850.0 | 5,350.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,800.0 | 4.48× faster |
| rad2deg | 1,024 elements | 1,997.2 | 444.2 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: stack | 8 × 3, float64 | 2,970.0 | 660.0 | 4.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,965.0 | 435.0 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 797.0 | 176.3 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,800.0 | 4.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,170.0 | 480.0 | 4.52× faster |
| degrees | 1,024 elements | 1,994.8 | 439.2 | 4.54× faster |
| integer true divide | 3 elements, int64 | 973.5 | 214.2 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,000.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 4,500.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| full | 3 elements | 886.0 | 194.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,195.0 | 480.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,100.0 | 1,770.0 | 4.58× faster |
| meshgrid | two 32-element vectors | 14,139.0 | 3,086.5 | 4.58× faster |
| diff | 1,024 elements | 3,064.0 | 668.5 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 1,100.0 | 4.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| integer divide | 3 elements, int64 | 988.6 | 214.0 | 4.62× faster |
| full like | 3 elements | 1,174.5 | 253.5 | 4.63× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,550.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,500.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,500.0 | 4.64× faster |
| vecdot | 3 elements | 878.5 | 188.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 900.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: mean | 512 × 3, float64 | 10,645.0 | 2,280.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,400.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 4,700.0 | 4.68× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,920.0 | 410.0 | 4.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,400.0 | 4.70× faster |
| Output reuse: var | 512 × 3, float64 | 29,475.0 | 6,265.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| expand dims | 1,024 elements | 1,644.5 | 348.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| expand dims | 3 elements | 1,646.5 | 347.5 | 4.74× faster |
| searchsorted | 1,024 elements | 15,796.0 | 3,328.5 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 29,125.0 | 6,130.0 | 4.75× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,050.0 | 430.0 | 4.77× faster |
| all | 1,024 elements | 3,273.4 | 685.2 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: std | 512 × 3, float64 | 29,840.0 | 6,220.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,905.0 | 2,050.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 900.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,750.0 | 4,500.0 | 4.83× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,685.0 | 6,120.0 | 4.85× faster |
| interp.unordered | 3 elements | 983.0 | 202.5 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 400.0 | 4.88× faster |
| interp | 3 elements | 1,060.5 | 217.5 | 4.88× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,405.0 | 4,590.0 | 4.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,840.0 | 6,110.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 3,000.0 | 4.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,200.0 | 3,100.0 | 4.90× faster |
| matmul | 3 elements | 913.5 | 186.1 | 4.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,240.0 | 660.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| flatnonzero | 1,024 elements | 5,045.0 | 1,017.5 | 4.96× faster |
| nonzero | 1,024 elements | 4,624.5 | 932.0 | 4.96× faster |
| broadcast shapes | 3 elements | 1,468.0 | 295.0 | 4.98× faster |
| broadcast shapes | 1,024 elements | 1,472.0 | 295.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 300.0 | 5.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 2,600.0 | 5.00× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 2,600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,100.0 | 2,220.0 | 5.00× faster |
| prod | 1,024 elements | 2,669.5 | 533.5 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,810.0 | 1,560.0 | 5.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,250.0 | 5.01× faster |
| isposinf | 1,024 elements | 3,385.0 | 675.0 | 5.01× faster |
| stack | 3 elements | 2,494.7 | 495.6 | 5.03× faster |
| Arguments: std correction | 512 × 3, float64 | 30,175.0 | 5,985.0 | 5.04× faster |
| full | 1,024 elements | 1,195.0 | 237.0 | 5.04× faster |
| integer operator.positive | 1,024 elements, int64 | 988.3 | 195.9 | 5.04× faster |
| right shift | 1,024 elements | 1,945.2 | 384.8 | 5.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,875.0 | 6,100.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| argmax | 3 elements | 1,046.5 | 206.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| full like | 1,024 elements | 1,528.0 | 299.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 1,800.0 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,250.0 | 5.13× faster |
| outer | 1,024 elements | 17,180.0 | 3,348.0 | 5.13× faster |
| broadcast to | 3 elements | 2,514.0 | 489.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,635.0 | 5,950.0 | 5.15× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,790.0 | 1,900.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,200.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,200.0 | 5.17× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,515.0 | 680.0 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,100.0 | 5.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 520.0 | 5.17× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,100.0 | 3,100.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,250.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| where | 3 elements | 962.8 | 184.9 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,300.0 | 5.23× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| Output reuse: stack | 512 × 3, float64 | 7,920.0 | 1,500.0 | 5.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,700.0 | 700.0 | 5.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 3,100.0 | 5.29× faster |
| around | 1,024 elements | 1,627.0 | 306.0 | 5.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,510.0 | 660.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 3,000.0 | 5.33× faster |
| broadcast to | 1,024 elements | 2,650.0 | 496.5 | 5.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,475.0 | 650.0 | 5.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,450.0 | 3,450.0 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 1,700.0 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 33,787.0 | 6,307.7 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,700.0 | 5.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,140.0 | 210.0 | 5.43× faster |
| Array method: mean | 1,024 elements | 2,716.5 | 500.0 | 5.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 3,000.0 | 5.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,585.0 | 1,760.0 | 5.45× faster |
| integer operator.matmul | 3 elements, int64 | 935.4 | 171.7 | 5.45× faster |
| hstack | 1,024 elements | 2,337.3 | 429.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,000.0 | 5.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 3,100.0 | 5.45× faster |
| integer operator.true divide | 3 elements, int64 | 1,051.9 | 192.8 | 5.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,395.0 | 13,625.0 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,700.0 | 5.47× faster |
| hypot | 1,024 elements | 5,459.4 | 994.6 | 5.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,540.0 | 460.0 | 5.52× faster |
| searchsorted | 3 elements | 1,124.5 | 203.5 | 5.53× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 3,000.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,550.0 | 1,000.0 | 5.55× faster |
| round | 1,024 elements | 1,572.1 | 283.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| Arguments: take clip | 512 × 3, float64 | 6,470.0 | 1,155.0 | 5.60× faster |
| Array method: sum | 3 elements | 643.7 | 114.9 | 5.60× faster |
| argmin | 3 elements | 1,088.5 | 194.0 | 5.61× faster |
| operator.right shift | 1,024 elements | 2,076.7 | 369.5 | 5.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,550.0 | 3,300.0 | 5.62× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| repeat | 3 elements | 1,200.0 | 211.0 | 5.69× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,265.0 | 13,165.0 | 5.72× faster |
| argsort | 3 elements, non-monotonic | 1,258.0 | 220.0 | 5.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,520.0 | 790.0 | 5.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,040.0 | 530.0 | 5.74× faster |
| std | 1,024 elements | 12,631.5 | 2,192.0 | 5.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,580.0 | 790.0 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,710.0 | 2,190.0 | 5.80× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,260.0 | 11,575.0 | 5.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,400.0 | 3,500.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 3,200.0 | 5.84× faster |
| interp | 1,024 elements | 8,059.0 | 1,376.5 | 5.85× faster |
| left shift | 1,024 elements | 1,631.1 | 278.4 | 5.86× faster |
| sum | 1,024 elements | 1,676.5 | 285.9 | 5.86× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,720.0 | 1,145.0 | 5.87× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,250.0 | 3,100.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,000.0 | 5.90× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,850.0 | 3,360.0 | 5.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 3,000.0 | 5.93× faster |
| repeat | 1,024 elements | 7,286.0 | 1,227.5 | 5.94× faster |
| random.randint | 1,024 elements | 12,451.5 | 2,096.5 | 5.94× faster |
| Arguments: unique equal nan | 512 elements | 14,835.0 | 2,490.0 | 5.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,085.0 | 4,372.0 | 5.97× faster |
| fabs | 1,024 elements | 2,725.0 | 456.0 | 5.98× faster |
| zeros like: dtype=bool | 8 elements | 1,255.0 | 210.0 | 5.98× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,900.0 | 11,690.0 | 5.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,000.0 | 1,500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,100.0 | 6.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,510.0 | 750.0 | 6.01× faster |
| Output reuse: round | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| around | 3 elements | 1,090.5 | 180.0 | 6.06× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,057.5 | 3,471.0 | 6.07× faster |
| array split | 3 elements | 6,064.0 | 999.0 | 6.07× faster |
| array | 1,024 elements | 35,233.0 | 5,798.6 | 6.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,200.0 | 1,500.0 | 6.13× faster |
| 2D vector cross product | pre-existing rows | 478.6 | 78.0 | 6.14× faster |
| array split | 1,024 elements | 7,216.0 | 1,176.0 | 6.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,835.0 | 620.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,900.0 | 6.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,580.0 | 1,220.0 | 6.21× faster |
| meshgrid | two 3-element vectors | 12,867.5 | 2,069.0 | 6.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| ravel multi index | 1,024 elements | 6,313.0 | 1,009.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| split | 3 elements | 7,430.5 | 1,176.5 | 6.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 210.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 240.0 | 6.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,555.0 | 705.0 | 6.46× faster |
| zeros like: dtype=int | 8 elements | 1,295.0 | 200.0 | 6.48× faster |
| operator.left shift | 1,024 elements | 1,706.2 | 262.8 | 6.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,450.0 | 3,300.0 | 6.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| Array method: all | 3 elements | 1,380.5 | 210.9 | 6.55× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 340.0 | 6.56× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,220.0 | 490.0 | 6.57× faster |
| radians | 1,024 elements | 1,957.0 | 296.1 | 6.61× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| Output reuse: amax | 8 × 3, float64 | 2,260.0 | 340.0 | 6.65× faster |
| Output reuse: prod | 512 × 3, float64 | 6,525.0 | 980.0 | 6.66× faster |
| Array method: mean | 3 elements | 2,303.0 | 344.5 | 6.69× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,360.0 | 500.0 | 6.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,765.0 | 1,000.0 | 6.76× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 220.0 | 6.77× faster |
| argwhere | 1,024 elements | 7,414.2 | 1,094.5 | 6.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,100.0 | 900.0 | 6.78× faster |
| ones | 1,024 elements | 1,244.7 | 182.9 | 6.81× faster |
| nansum | 1,024 elements, finite/NaN | 10,243.5 | 1,505.0 | 6.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,700.0 | 6.81× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,085.0 | 1,040.0 | 6.81× faster |
| split | 1,024 elements | 8,546.5 | 1,239.0 | 6.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,680.0 | 820.0 | 6.93× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,040.0 | 3,175.0 | 6.94× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,200.0 | 460.0 | 6.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,555.0 | 940.0 | 6.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,200.0 | 3,900.0 | 6.97× faster |
| operator.matmul | 3 elements | 995.0 | 142.5 | 6.98× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,500.0 | 7.03× faster |
| deg2rad | 1,024 elements | 2,060.0 | 291.2 | 7.07× faster |
| Arguments: unique options | 512 elements | 34,895.0 | 4,925.0 | 7.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 860.0 | 7.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,630.0 | 4,850.0 | 7.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,000.0 | 560.0 | 7.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 2,030.0 | 280.0 | 7.25× faster |
| sin | 1,024 elements | 4,184.2 | 573.0 | 7.30× faster |
| zeros like | 1,024 elements | 1,388.0 | 188.6 | 7.36× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,250.0 | 440.0 | 7.39× faster |
| prod | 3 elements | 1,390.5 | 188.0 | 7.40× faster |
| cos | 1,024 elements | 4,357.0 | 588.1 | 7.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,390.0 | 860.0 | 7.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,995.0 | 670.0 | 7.46× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,620.0 | 350.0 | 7.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| Array method: any | 1,024 elements | 2,706.5 | 360.0 | 7.52× faster |
| ones like | 3 elements | 1,414.0 | 188.0 | 7.52× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,785.0 | 900.0 | 7.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 3,500.0 | 7.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,600.0 | 3,500.0 | 7.60× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 329,465.0 | 43,300.0 | 7.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,490.0 | 850.0 | 7.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,920.0 | 250.0 | 7.68× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 230.0 | 7.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| round | 3 elements | 1,079.5 | 139.9 | 7.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,100.0 | 3,900.0 | 7.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| inner | 3 elements | 1,006.0 | 128.0 | 7.86× faster |
| isneginf | 3 elements | 1,514.0 | 189.5 | 7.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,955.0 | 620.0 | 7.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,920.0 | 240.0 | 8.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,605.0 | 950.0 | 8.01× faster |
| ones like | 1,024 elements | 1,891.5 | 235.5 | 8.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,380.0 | 420.0 | 8.05× faster |
| cumsum | 3 elements | 1,598.5 | 198.5 | 8.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,155.0 | 640.0 | 8.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 600.0 | 8.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,800.0 | 8.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,230.0 | 270.0 | 8.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 410.0 | 8.27× faster |
| ones | 3 elements | 959.9 | 115.3 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,855.0 | 580.0 | 8.37× faster |
| mean | 1,024 elements | 3,340.0 | 399.0 | 8.37× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,095.0 | 250.0 | 8.38× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,485.0 | 2,920.0 | 8.39× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,680.0 | 200.0 | 8.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| indices | 2 × 2 | 2,913.5 | 342.0 | 8.52× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,460.0 | 170.0 | 8.59× faster |
| Output reuse: all | 8 × 3, float64 | 2,160.0 | 250.0 | 8.64× faster |
| random.uniform | 3 elements | 2,118.0 | 245.0 | 8.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| clip | 3 elements | 2,076.1 | 235.1 | 8.83× faster |
| Output reuse: any | 8 × 3, float64 | 2,210.0 | 250.0 | 8.84× faster |
| zeros like | 3 elements | 1,118.6 | 125.7 | 8.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,970.0 | 220.0 | 8.95× faster |
| Arguments: interp period | 8 elements | 11,475.0 | 1,280.0 | 8.96× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| any | 3 elements | 2,231.5 | 244.0 | 9.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,510.0 | 600.0 | 9.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,710.0 | 620.0 | 9.21× faster |
| hstack | 3 elements | 1,753.7 | 190.3 | 9.22× faster |
| unique: return index | 8 elements | 5,820.0 | 630.0 | 9.24× faster |
| dot | 3 elements | 747.0 | 80.8 | 9.25× faster |
| linspace | 1,024 elements | 6,485.9 | 698.2 | 9.29× faster |
| outer | 3 elements | 2,276.0 | 242.0 | 9.40× faster |
| 3D vector dot product | pre-existing rows | 747.9 | 79.4 | 9.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,600.0 | 9.44× faster |
| 2D vector dot product | pre-existing rows | 744.0 | 78.6 | 9.47× faster |
| amin | 3 elements | 1,289.9 | 135.5 | 9.52× faster |
| amax | 3 elements | 1,307.8 | 137.1 | 9.54× faster |
| tile | 1,024 elements | 3,729.5 | 388.5 | 9.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| interp.periodic | 3 elements | 11,895.0 | 1,230.0 | 9.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,645.0 | 480.0 | 9.68× faster |
| diagflat | 32 elements | 5,159.0 | 531.5 | 9.71× faster |
| ptp | 3 elements | 2,507.5 | 256.0 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 9,950.0 | 1,010.0 | 9.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,000.0 | 1,700.0 | 10.00× faster |
| Output reuse: take | 512 × 3, float64 | 6,405.0 | 640.0 | 10.01× faster |
| linspace: dtype=int64 | 8 samples | 7,110.0 | 695.0 | 10.23× faster |
| cumprod | 3 elements | 1,484.0 | 144.1 | 10.30× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,500.0 | 10.36× faster |
| tan | 1,024 elements | 6,437.5 | 620.0 | 10.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,300.0 | 220.0 | 10.45× faster |
| sum | 3 elements | 1,334.5 | 127.2 | 10.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 300.0 | 10.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,900.0 | 1,700.0 | 10.53× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,950.0 | 5,300.0 | 10.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,220.0 | 210.0 | 10.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,910.0 | 5,180.0 | 10.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,600.0 | 10.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,325.0 | 1,990.0 | 10.72× faster |
| arccos | 1,024 elements | 6,693.3 | 624.2 | 10.72× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,450.0 | 2,080.0 | 10.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,940.0 | 550.0 | 10.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,400.0 | 10.83× faster |
| linspace: dtype=float64 | 8 samples | 6,185.0 | 570.0 | 10.85× faster |
| isposinf | 3 elements | 1,995.5 | 183.5 | 10.87× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 170.0 | 10.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,505.0 | 5,280.0 | 10.89× faster |
| diagflat | 3 elements | 4,670.5 | 427.5 | 10.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,600.0 | 10.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,750.0 | 525.0 | 10.95× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,570.0 | 5,580.0 | 11.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,955.0 | 630.0 | 11.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,200.0 | 5,000.0 | 11.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,870.0 | 1,960.0 | 11.16× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,950.0 | 2,500.0 | 11.18× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,375.0 | 5,220.0 | 11.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 350.0 | 11.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,795.0 | 5,195.0 | 11.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,000.0 | 2,600.0 | 11.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,640.0 | 400.0 | 11.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,135.0 | 5,255.0 | 11.63× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,475.0 | 295.0 | 11.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,385.0 | 5,190.0 | 11.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,470.0 | 290.0 | 11.97× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,605.0 | 380.0 | 12.12× faster |
| mean | 3 elements | 2,780.5 | 228.5 | 12.17× faster |
| linspace: dtype=bool | 8 samples | 6,720.0 | 550.0 | 12.22× faster |
| squared length | 3 elements | 833.8 | 68.2 | 12.23× faster |
| unique: axis=0, return counts | 512 × 2 | 249,315.0 | 20,340.0 | 12.26× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,710.0 | 220.0 | 12.32× faster |
| nansum | 3 elements, finite/NaN | 4,485.5 | 363.0 | 12.36× faster |
| linspace: endpoint=False | 8 samples | 4,960.0 | 390.0 | 12.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,295.0 | 570.0 | 12.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,595.0 | 1,440.0 | 12.91× faster |
| unique: axis=0, return index | 512 × 2 | 263,235.0 | 20,245.0 | 13.00× faster |
| 3D vector squared length | pre-existing rows | 893.1 | 68.5 | 13.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,500.0 | 1,800.0 | 13.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 400.0 | 13.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,450.0 | 1,100.0 | 13.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,550.0 | 1,100.0 | 13.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,000.0 | 900.0 | 13.33× faster |
| 2D vector squared length | pre-existing rows | 908.8 | 67.7 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| unravel index | 1,024 elements | 15,367.0 | 1,129.0 | 13.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,650.0 | 1,000.0 | 13.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| linspace: retstep=True | 8 samples | 5,790.0 | 420.0 | 13.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| all | 3 elements | 1,958.6 | 139.6 | 14.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 295,515.0 | 20,965.0 | 14.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 1,100.0 | 14.14× faster |
| any | 1,024 elements | 3,488.5 | 245.5 | 14.21× faster |
| tile | 3 elements | 3,058.0 | 210.0 | 14.56× faster |
| random.seed | seed value | 1,432.5 | 98.0 | 14.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,650.0 | 1,000.0 | 14.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,340.0 | 4,100.0 | 14.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,155.0 | 4,000.0 | 15.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 1,000.0 | 15.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 3D vector distance | pre-existing rows | 2,079.0 | 133.8 | 15.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,890.0 | 250.0 | 15.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,990.0 | 3,915.0 | 15.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,255.0 | 3,900.0 | 15.71× faster |
| 2D vector distance | pre-existing rows | 2,067.5 | 131.2 | 15.76× faster |
| roll | 1,024 elements | 9,491.0 | 600.0 | 15.82× faster |
| distance | 3 elements | 2,129.0 | 134.5 | 15.83× faster |
| 3D vector length (norm) | pre-existing rows | 1,442.2 | 89.8 | 16.06× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 96,240.0 | 5,970.0 | 16.12× faster |
| Output reuse: mean | 8 × 3, float64 | 4,675.0 | 290.0 | 16.12× faster |
| linalg.det | 3 × 3 | 2,933.2 | 180.8 | 16.22× faster |
| 2D vector length (norm) | pre-existing rows | 1,438.2 | 88.2 | 16.31× faster |
| determinant | 3 × 3 | 2,929.7 | 179.4 | 16.33× faster |
| linalg.norm | 3 elements | 1,473.7 | 89.9 | 16.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| squared distance | 3 elements | 1,408.8 | 84.7 | 16.63× faster |
| argwhere | 3 elements | 2,478.3 | 147.9 | 16.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,190.0 | 190.0 | 16.79× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,555.0 | 1,040.0 | 16.88× faster |
| unique | 1,024 elements | 14,105.5 | 806.3 | 17.49× faster |
| random.randint | 3 elements | 5,127.0 | 292.0 | 17.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| Output reuse: var | 8 × 3, float64 | 11,310.0 | 640.0 | 17.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,790.0 | 210.0 | 18.05× faster |
| Output reuse: any | 512 × 3, float64 | 9,475.0 | 520.0 | 18.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,650.0 | 800.0 | 18.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 3D vector squared distance | pre-existing rows | 1,558.4 | 84.2 | 18.51× faster |
| nanmin | 3 elements, finite/NaN | 2,976.0 | 159.5 | 18.66× faster |
| normalize | 3 elements | 2,372.0 | 126.6 | 18.74× faster |
| 2D vector squared distance | pre-existing rows | 1,544.5 | 82.0 | 18.84× faster |
| Output reuse: std | 8 × 3, float64 | 11,805.0 | 620.0 | 19.04× faster |
| nanmax | 3 elements, finite/NaN | 2,967.0 | 155.0 | 19.14× faster |
| roll | 3 elements | 8,543.0 | 445.5 | 19.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 800.0 | 19.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,100.0 | 700.0 | 20.14× faster |
| 3D vector normalization | pre-existing rows | 2,488.0 | 123.0 | 20.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,200.0 | 700.0 | 20.29× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,670.0 | 230.0 | 20.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,165.0 | 2,845.0 | 20.44× faster |
| 2D vector normalization | pre-existing rows | 2,474.2 | 121.0 | 20.45× faster |
| unique: return counts | 8 elements | 10,700.0 | 520.0 | 20.58× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,950.0 | 3,615.0 | 20.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,920.0 | 280.0 | 21.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| linspace | 3 elements | 5,155.9 | 239.3 | 21.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,350.0 | 700.0 | 21.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 700.0 | 22.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,650.0 | 700.0 | 22.36× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,245.0 | 3,380.0 | 22.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,240.0 | 2,530.0 | 22.62× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,335.0 | 3,670.0 | 22.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,575.0 | 900.0 | 22.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,050.0 | 700.0 | 22.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,900.0 | 3,570.0 | 23.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,350.0 | 2,500.0 | 23.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,310.0 | 2,490.0 | 23.42× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,290.0 | 480.0 | 23.52× faster |
| Arguments: var correction | 8 × 3, float64 | 11,170.0 | 470.0 | 23.77× faster |
| Arguments: unique equal nan | 8 elements | 10,895.0 | 445.0 | 24.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 500.0 | 25.80× faster |
| Array protocol: contains | 3 int64 elements | 1,841.8 | 70.5 | 26.12× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,490.0 | 430.0 | 26.72× faster |
| Arguments: unique options | 8 elements | 19,790.0 | 730.0 | 27.11× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,975.0 | 440.0 | 27.22× faster |
| Arguments: std correction | 8 × 3, float64 | 11,880.0 | 430.0 | 27.63× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,920.0 | 415.0 | 28.72× faster |
| unique | 3 elements | 7,700.0 | 265.2 | 29.03× faster |
| std | 3 elements | 10,697.5 | 304.5 | 35.13× faster |
| isclose | 3 elements | 15,668.0 | 418.5 | 37.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,165.0 | 940.0 | 48.05× faster |
| unique: axis=0, return index | 8 × 2 | 36,110.0 | 650.0 | 55.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,255.0 | 900.0 | 59.17× faster |
| unique: axis=0, return counts | 8 × 2 | 41,850.0 | 660.0 | 63.41× faster |
| allclose | 3 elements | 17,722.5 | 261.0 | 67.90× faster |
| cross | 3 elements | 17,193.0 | 134.1 | 128.21× faster |
| 3D vector cross product | pre-existing rows | 19,076.0 | 131.8 | 144.73× faster |
| Array protocol: repr | 3 int64 elements | 22,505.0 | 104.1 | 216.19× faster |
| coplanar | 4 points | 23,994.0 | 71.0 | 337.94× faster |
| coplanar | 1,024 points | 1,525,508.0 | 2,058.5 | 741.08× faster |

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
