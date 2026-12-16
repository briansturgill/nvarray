# nvarray full benchmark (amd64, windows)

**2026-12-16 05:04 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.34× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 228.9 | 246.3 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| ascontiguousarray | 3 elements | 93.0 | 93.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.2 | 53.0 | 1.00× faster |
| Array method: tobytes | 3 elements | 97.1 | 96.6 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 54.3 | 52.9 | 1.03× faster |
| Output reuse: exp | 512 × 3, float64 | 7,310.0 | 6,940.0 | 1.05× faster |
| Array method: tolist | 3 elements | 132.8 | 125.3 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 12,720.0 | 11,930.0 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 26,540.0 | 24,830.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,630.0 | 7,040.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,340.0 | 9,530.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,870.0 | 24,700.0 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,940.0 | 8,180.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,480.0 | 8,655.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,862.5 | 17,131.0 | 1.10× faster |
| log10 | 1,024 elements | 6,031.5 | 5,470.5 | 1.10× faster |
| arcsin | 1,024 elements | 6,828.5 | 6,178.5 | 1.11× faster |
| log1p | 1,024 elements | 7,723.0 | 6,963.0 | 1.11× faster |
| exp | 1,024 elements | 5,460.0 | 4,920.5 | 1.11× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,085.0 | 18,075.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,098.5 | 80,583.5 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,140.0 | 5,480.0 | 1.12× faster |
| log2 | 1,024 elements | 9,227.5 | 8,213.5 | 1.12× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,280.0 | 7,360.0 | 1.12× faster |
| Output reuse: arccos | 512 × 3, float64 | 8,955.0 | 7,935.0 | 1.13× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,455.0 | 11,010.0 | 1.13× faster |
| log | 1,024 elements | 5,695.5 | 5,014.5 | 1.14× faster |
| expm1 | 1,024 elements | 6,456.5 | 5,683.5 | 1.14× faster |
| sin out | 512 elements | 2,950.0 | 2,590.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 16,690.0 | 14,647.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,760.0 | 6,780.0 | 1.14× faster |
| sinh | 1,024 elements | 8,878.0 | 7,738.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 338.4 | 293.4 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,687.9 | 2,321.2 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.5 | 175.5 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,387.0 | 62,359.0 | 1.21× faster |
| Array method: reshape | 1,024 elements | 211.7 | 173.7 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,875.0 | 11,380.0 | 1.22× faster |
| Array method: transpose | 3 elements | 257.0 | 210.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,855.0 | 11,300.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 3,000.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,565.0 | 3,680.0 | 1.24× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,939.5 | 46,684.5 | 1.24× faster |
| arctan | 1,024 elements | 6,101.0 | 4,890.5 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 257.0 | 203.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,590.0 | 1,250.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.0 | 120.0 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,900.0 | 1.31× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 95,097.5 | 71,957.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.5 | 129.5 | 1.36× faster |
| sign | 1,024 elements | 1,515.9 | 1,116.1 | 1.36× faster |
| Output reuse: sin | 512 × 3, float64 | 4,880.0 | 3,580.0 | 1.36× faster |
| Array method: reshape | 3 elements | 210.7 | 154.4 | 1.36× faster |
| fmax | 1,024 elements | 880.5 | 641.5 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| divide | 1,024 elements | 988.8 | 715.2 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 780.0 | 560.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 3,000.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,345.0 | 2,381.8 | 1.40× faster |
| power | 3 elements | 486.5 | 345.7 | 1.41× faster |
| fmin | 1,024 elements | 910.0 | 646.0 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 580.0 | 1.41× faster |
| pow | 3 elements | 493.8 | 347.8 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,600.0 | 1.42× faster |
| float64 | scalar 3 | 132.0 | 92.5 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| iterable | 3 elements | 131.5 | 92.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 860.0 | 1.43× faster |
| maximum | 1,024 elements | 854.1 | 592.2 | 1.44× faster |
| iterable | 1,024 elements | 130.0 | 90.0 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,400.0 | 1,655.0 | 1.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,360.0 | 18,810.0 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,160.0 | 2,850.0 | 1.46× faster |
| float64 | scalar 1,024 | 134.0 | 91.5 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| add | 3 elements | 407.6 | 277.2 | 1.47× faster |
| true divide | 1,024 elements | 1,041.8 | 708.4 | 1.47× faster |
| logical not | 1,024 elements | 1,178.8 | 797.4 | 1.48× faster |
| isnan | 1,024 elements | 741.0 | 501.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| fmin.different | 1,024 elements | 889.0 | 599.0 | 1.48× faster |
| minimum | 1,024 elements | 875.8 | 584.3 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,400.0 | 3,600.0 | 1.50× faster |
| sqrt | 1,024 elements | 1,135.6 | 756.1 | 1.50× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,865.0 | 1,900.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| integer maximum | 1,024 elements, int64 | 798.2 | 522.8 | 1.53× faster |
| multiply | 3 elements | 435.3 | 284.8 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,160.0 | 4,010.0 | 1.54× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| subtract | 3 elements | 426.4 | 273.7 | 1.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 815.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,400.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 365.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.0 | 890.0 | 1.56× faster |
| trunc | 1,024 elements | 805.5 | 515.5 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,555.0 | 19,475.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 830.0 | 518.8 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 545.0 | 340.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,050.0 | 1.61× faster |
| negative | 1,024 elements | 679.0 | 421.5 | 1.61× faster |
| Array method: ravel | 3 elements | 144.9 | 89.5 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,700.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 146.1 | 89.9 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 415.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 270.5 | 163.5 | 1.65× faster |
| ceil | 1,024 elements | 755.2 | 456.4 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| sqrt out | 512 elements | 850.0 | 510.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| atleast 1d | 1,024 elements | 306.0 | 183.5 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 730.0 | 1.67× faster |
| atleast 1d | 3 elements | 306.0 | 183.0 | 1.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 2,000.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,700.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 274.5 | 163.5 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| remainder | 3 elements | 467.5 | 278.2 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 880.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| nvarray | 3 elements | 189.3 | 111.7 | 1.69× faster |
| absolute | 1,024 elements | 758.7 | 447.4 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,760.0 | 1,620.0 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 495.0 | 290.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,050.0 | 13,500.0 | 1.71× faster |
| around.decimals | 1,024 elements | 4,141.0 | 2,406.5 | 1.72× faster |
| isfinite | 1,024 elements | 765.5 | 444.0 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| zeros | 3 elements | 183.4 | 106.3 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,357.7 | 2,519.4 | 1.73× faster |
| round.decimals | 1,024 elements | 4,191.0 | 2,419.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,685.0 | 970.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.0 | 13,400.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,750.0 | 3,300.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,950.0 | 1.74× faster |
| integer true divide | 1,024 elements, int64 | 2,595.1 | 1,487.2 | 1.74× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,625.0 | 930.0 | 1.75× faster |
| abs | 1,024 elements | 762.4 | 435.7 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| mod | 3 elements | 487.7 | 278.4 | 1.75× faster |
| 3D vector component-wise multiplication | pre-existing rows | 463.0 | 264.1 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,044.5 | 595.4 | 1.75× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| empty | 3 elements | 189.1 | 107.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,485.0 | 7,060.0 | 1.77× faster |
| zeros | 1,024 elements | 323.4 | 182.5 | 1.77× faster |
| true divide | 3 elements | 416.5 | 234.9 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,059.6 | 597.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 2,000.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,000.0 | 13,500.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,300.0 | 1.78× faster |
| 3D vector addition | pre-existing rows | 455.2 | 255.2 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,100.0 | 13,500.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 12,900.0 | 1.79× faster |
| flip | 1,024 elements | 506.0 | 282.5 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,400.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 12,900.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| divide | 3 elements | 400.0 | 222.2 | 1.80× faster |
| trunc | 3 elements | 424.0 | 235.5 | 1.80× faster |
| fabs | 3 elements | 423.0 | 234.5 | 1.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 457.1 | 253.1 | 1.81× faster |
| flip | 3 elements | 525.0 | 290.5 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,562.6 | 1,417.4 | 1.81× faster |
| 2D vector addition | pre-existing rows | 456.0 | 252.2 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,650.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: square | 512 × 3, float64 | 815.0 | 450.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.0 | 5,300.0 | 1.81× faster |
| floor | 1,024 elements | 764.2 | 420.9 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,450.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 3,000.0 | 1.83× faster |
| logical and | 1,024 elements | 1,581.9 | 859.6 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| var | 1,024 elements | 12,086.0 | 6,551.5 | 1.84× faster |
| floor divide | 3 elements | 450.7 | 244.3 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,245.0 | 14,760.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,700.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,450.0 | 4,017.6 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.0 | 3,100.0 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| fmin | 3 elements | 465.5 | 250.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 51,539.5 | 27,656.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,200.0 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,644.3 | 880.3 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,080.5 | 576.4 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 7,798.9 | 4,156.1 | 1.88× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 570.0 | 1.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,290.0 | 14,530.0 | 1.88× faster |
| fmax | 3 elements | 478.0 | 254.5 | 1.88× faster |
| ndim | 1,024 elements | 209.5 | 111.5 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| empty like | 3 elements | 332.0 | 176.5 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 466.9 | 248.2 | 1.88× faster |
| integer remainder | 1,024 elements, int64 | 7,807.8 | 4,141.3 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,600.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| ndim | 3 elements | 211.0 | 111.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,850.0 | 5,200.0 | 1.89× faster |
| size | 3 elements | 245.5 | 129.5 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,210.0 | 6,965.0 | 1.90× faster |
| signbit | 1,024 elements | 724.0 | 381.5 | 1.90× faster |
| size | 1,024 elements | 260.0 | 137.0 | 1.90× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,845.4 | 4,126.1 | 1.90× faster |
| Output reuse: rint | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,750.0 | 11,400.0 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,607.9 | 1,366.4 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| add | 1,024 elements | 795.4 | 416.2 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,290.0 | 675.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,858.5 | 2,017.9 | 1.91× faster |
| arcsinh | 3 elements | 472.5 | 247.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,055.0 | 1,590.0 | 1.92× faster |
| multiply | 1,024 elements | 798.2 | 415.4 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 467.3 | 243.1 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 12,350.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,123.1 | 1,098.2 | 1.93× faster |
| Array method: min | 1,024 elements | 917.0 | 474.3 | 1.93× faster |
| nvarray | 1,024 elements | 337.4 | 174.2 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| isscalar | 1,024 elements | 643.0 | 331.5 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,700.0 | 12,200.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| fromiter | 3 elements | 670.5 | 344.5 | 1.95× faster |
| isscalar | 3 elements | 660.0 | 338.0 | 1.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,905.0 | 14,285.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| in-place mod | 1,024 elements | 8,600.0 | 4,400.0 | 1.95× faster |
| not equal | 1,024 elements | 730.6 | 372.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,150.0 | 11,800.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| degrees | 3 elements | 386.2 | 196.4 | 1.97× faster |
| square | 3 elements | 434.0 | 220.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 3,500.0 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,950.0 | 2,000.0 | 1.97× faster |
| Output reuse: abs | 512 × 3, float64 | 790.0 | 400.0 | 1.97× faster |
| integer power | 1,024 elements, int64 | 2,170.6 | 1,094.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 3,300.0 | 1.98× faster |
| rad2deg | 3 elements | 373.2 | 187.8 | 1.99× faster |
| Array method: copy | 3 elements | 270.3 | 135.6 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,900.0 | 2,950.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| integer add | 3 elements, int64 | 405.1 | 202.3 | 2.00× faster |
| Array method: max | 1,024 elements | 898.7 | 447.8 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,390.0 | 1,190.0 | 2.01× faster |
| logical xor | 3 elements | 430.1 | 213.4 | 2.02× faster |
| less equal | 1,024 elements | 753.3 | 372.7 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.0 | 11,750.0 | 2.03× faster |
| empty | 1,024 elements | 240.7 | 118.8 | 2.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 730.0 | 360.0 | 2.03× faster |
| mod | 1,024 elements | 14,986.5 | 7,380.7 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,600.0 | 2.03× faster |
| remainder | 1,024 elements | 14,985.0 | 7,375.7 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 428.6 | 210.7 | 2.03× faster |
| deg2rad | 3 elements | 386.2 | 189.7 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,480.0 | 2,690.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,650.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,500.0 | 2.04× faster |
| power | 1,024 elements | 17,636.0 | 8,618.4 | 2.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,825.0 | 14,080.0 | 2.05× faster |
| arcsin | 3 elements | 428.0 | 209.0 | 2.05× faster |
| radians | 3 elements | 372.6 | 181.8 | 2.05× faster |
| sinh | 3 elements | 435.0 | 212.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.0 | 11,300.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,250.0 | 11,800.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,250.0 | 11,300.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,800.0 | 2.07× faster |
| subtract | 1,024 elements | 818.8 | 394.6 | 2.08× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,825.0 | 10,985.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 410.1 | 197.2 | 2.08× faster |
| rint | 3 elements | 400.5 | 192.5 | 2.08× faster |
| fmin.different | 3 elements | 437.5 | 210.0 | 2.08× faster |
| normalize | 1,024 elements | 3,318.7 | 1,591.9 | 2.08× faster |
| greater equal | 1,024 elements | 710.9 | 340.8 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,300.0 | 2,540.0 | 2.09× faster |
| array | 3 elements | 402.3 | 192.8 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| logical or | 3 elements | 432.3 | 206.8 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,600.0 | 2.09× faster |
| arctan | 3 elements | 408.0 | 194.5 | 2.10× faster |
| pow | 1,024 elements | 17,982.5 | 8,571.8 | 2.10× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,280.0 | 610.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,470.0 | 700.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 2,243.1 | 1,067.0 | 2.10× faster |
| log2 | 3 elements | 435.5 | 207.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,211.0 | 6,267.5 | 2.11× faster |
| equal | 1,024 elements | 699.5 | 331.7 | 2.11× faster |
| Array method: flatten | 3 elements | 272.7 | 129.1 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,250.0 | 9,100.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| log1p | 3 elements | 416.5 | 196.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 935.0 | 440.0 | 2.12× faster |
| Arguments: fromiter count | 8 Python integers | 790.0 | 370.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| rint | 1,024 elements | 797.5 | 373.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,800.0 | 2.14× faster |
| exp | 3 elements | 445.0 | 208.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,550.0 | 4,450.0 | 2.15× faster |
| greater | 1,024 elements | 714.0 | 332.6 | 2.15× faster |
| less | 1,024 elements | 734.4 | 342.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| log10 | 3 elements | 435.0 | 202.5 | 2.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,570.0 | 730.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 441.8 | 205.2 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,600.0 | 9,100.0 | 2.15× faster |
| left shift | 3 elements | 429.2 | 198.7 | 2.16× faster |
| log | 3 elements | 417.5 | 193.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| right shift | 3 elements | 436.5 | 201.1 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 408.1 | 187.8 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| expm1 | 3 elements | 442.0 | 203.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,450.0 | 2.18× faster |
| isinf | 1,024 elements | 767.0 | 351.5 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 215.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,550.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| atleast 2d | 1,024 elements | 620.5 | 281.5 | 2.20× faster |
| atleast 2d | 3 elements | 625.0 | 283.5 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| arctan2 | 3 elements | 466.8 | 211.1 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,400.0 | 9,200.0 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 660.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,950.0 | 8,500.0 | 2.23× faster |
| var | 3 elements | 10,841.0 | 4,851.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,500.0 | 2.24× faster |
| empty like | 1,024 elements | 381.0 | 170.0 | 2.24× faster |
| frombuffer | 1,024 elements | 283.0 | 126.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 880.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,050.0 | 12,000.0 | 2.25× faster |
| square | 1,024 elements | 812.0 | 359.5 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 6,377.3 | 2,815.1 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,175.0 | 2,280.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,850.0 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,000.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 790.3 | 347.2 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.0 | 8,500.0 | 2.28× faster |
| cumprod | 1,024 elements | 4,945.7 | 2,171.6 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| matmul | 1,024 elements | 1,036.2 | 454.9 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,450.0 | 12,050.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,350.0 | 12,000.0 | 2.28× faster |
| copy | 3 elements | 577.0 | 253.0 | 2.28× faster |
| bitwise and | 3 elements | 405.3 | 177.7 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,000.0 | 9,200.0 | 2.28× faster |
| frombuffer | 3 elements | 286.5 | 125.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| bitwise xor | 3 elements | 407.2 | 178.1 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,200.0 | 11,450.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 8,600.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 791.5 | 345.3 | 2.29× faster |
| where(condition): 2d | 512 × 2 | 6,510.0 | 2,840.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer less | 1,024 elements, int64 | 789.5 | 343.3 | 2.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,555.0 | 13,285.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,000.0 | 2.30× faster |
| integer less equal | 1,024 elements, int64 | 788.8 | 342.8 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 8,600.0 | 2.30× faster |
| integer power | 3 elements, int64 | 405.3 | 175.9 | 2.30× faster |
| Output reuse: amax | 512 × 3, float64 | 15,315.0 | 6,640.0 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: add | 512 × 3, float64 | 1,110.0 | 480.0 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 456.9 | 197.5 | 2.31× faster |
| signbit | 3 elements | 434.0 | 187.5 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,500.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 410.5 | 176.8 | 2.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 400.0 | 2.33× faster |
| nanmin | 1,024 elements, finite/NaN | 3,344.5 | 1,437.0 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 456.6 | 196.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 11,400.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 11,400.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,705.0 | 730.0 | 2.34× faster |
| integer remainder | 3 elements, int64 | 423.0 | 180.6 | 2.34× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,200.0 | 2.34× faster |
| nanmax | 1,024 elements, finite/NaN | 3,356.5 | 1,432.0 | 2.34× faster |
| around.decimals | 3 elements | 2,702.0 | 1,151.0 | 2.35× faster |
| isfinite | 3 elements | 440.0 | 187.0 | 2.35× faster |
| bitwise or | 3 elements | 422.7 | 179.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,350.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,450.0 | 2.37× faster |
| isnan | 3 elements | 446.0 | 188.0 | 2.37× faster |
| integer not equal | 3 elements, int64 | 413.3 | 174.2 | 2.37× faster |
| logical or | 1,024 elements | 1,582.2 | 666.7 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 410.7 | 172.7 | 2.38× faster |
| ceil | 3 elements | 400.8 | 168.5 | 2.38× faster |
| Array method: astype | 3 elements | 362.0 | 152.0 | 2.38× faster |
| floor | 3 elements | 398.8 | 167.4 | 2.38× faster |
| integer equal | 1,024 elements, int64 | 759.0 | 318.5 | 2.38× faster |
| dot | 1,024 elements | 881.0 | 369.5 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| sqrt out | 8 elements | 430.0 | 180.0 | 2.39× faster |
| Arguments: bincount weights | 8 elements | 645.0 | 270.0 | 2.39× faster |
| floor divide | 1,024 elements | 14,532.0 | 6,077.2 | 2.39× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,059.5 | 442.3 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 419.2 | 174.9 | 2.40× faster |
| isinf | 3 elements | 445.0 | 185.5 | 2.40× faster |
| integer greater | 3 elements, int64 | 416.6 | 173.6 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 250.0 | 2.40× faster |
| Output reuse: greater | 512 × 3, float64 | 960.0 | 400.0 | 2.40× faster |
| copysign | 3 elements | 451.0 | 187.5 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,980.0 | 2,070.0 | 2.41× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 390.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| hypot | 3 elements | 430.7 | 178.3 | 2.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,740.0 | 720.0 | 2.42× faster |
| equal | 3 elements | 419.8 | 173.7 | 2.42× faster |
| integer less | 3 elements, int64 | 419.7 | 173.2 | 2.42× faster |
| argmax | 1,024 elements | 1,325.5 | 547.0 | 2.42× faster |
| integer equal | 3 elements, int64 | 420.5 | 173.3 | 2.43× faster |
| round.decimals | 3 elements | 2,726.5 | 1,123.5 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| integer positive | 3 elements, int64 | 375.9 | 154.2 | 2.44× faster |
| greater | 3 elements | 425.7 | 174.6 | 2.44× faster |
| operator.right shift | 3 elements | 461.7 | 189.1 | 2.44× faster |
| logical and | 3 elements | 435.2 | 178.2 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 682.5 | 279.3 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,250.0 | 2.44× faster |
| less equal | 3 elements | 442.6 | 180.2 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,400.0 | 2.46× faster |
| greater equal | 3 elements | 420.9 | 171.1 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,900.0 | 1,175.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,950.0 | 1,600.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer mod | 3 elements, int64 | 444.0 | 179.2 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 451.0 | 181.8 | 2.48× faster |
| concatenate | 3 elements | 736.0 | 296.5 | 2.48× faster |
| not equal | 3 elements | 444.3 | 178.9 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 479.2 | 192.7 | 2.49× faster |
| less | 3 elements | 442.0 | 177.4 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| reshape | 1,024 elements | 733.5 | 293.0 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 389.0 | 155.0 | 2.51× faster |
| column stack | 1,024 elements | 3,679.0 | 1,458.0 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,895.0 | 1,540.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,950.0 | 10,650.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| bincount | 3 elements | 510.5 | 201.5 | 2.53× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 940.0 | 370.0 | 2.54× faster |
| integer divmod | 3 elements, int64 | 1,051.0 | 411.9 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,600.0 | 8,450.0 | 2.56× faster |
| operator.left shift | 3 elements | 459.5 | 179.7 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| minimum | 3 elements | 442.4 | 172.5 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,300.0 | 7,500.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,600.0 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 766.1 | 296.9 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,900.0 | 10,400.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,600.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,400.0 | 10,550.0 | 2.60× faster |
| arccos | 3 elements | 409.1 | 157.5 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: amin | 512 × 3, float64 | 15,455.0 | 5,940.0 | 2.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,510.0 | 580.0 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| result type | 1,024 elements | 218.1 | 83.4 | 2.62× faster |
| bitwise not | 3 elements | 388.9 | 148.6 | 2.62× faster |
| maximum | 3 elements | 442.4 | 169.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,450.0 | 10,100.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| shape | 3 elements | 233.5 | 89.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,600.0 | 2.62× faster |
| Array method: flatten | 1,024 elements | 520.5 | 198.2 | 2.63× faster |
| take | 1,024 elements | 4,580.0 | 1,744.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 10,050.0 | 2.63× faster |
| tan | 3 elements | 381.8 | 145.3 | 2.63× faster |
| integer operator.less | 1,024 elements, int64 | 856.8 | 325.8 | 2.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| count nonzero | 3 elements | 297.5 | 113.0 | 2.63× faster |
| shape | 1,024 elements | 233.0 | 88.5 | 2.63× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,700.0 | 8,200.0 | 2.65× faster |
| result type | 3 elements | 218.6 | 82.6 | 2.65× faster |
| logical xor | 1,024 elements | 2,150.3 | 812.4 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,350.0 | 9,950.0 | 2.65× faster |
| logical not | 3 elements | 385.4 | 145.4 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,350.0 | 10,300.0 | 2.66× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,600.0 | 2.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 380.0 | 2.66× faster |
| integer operator.greater | 1,024 elements, int64 | 869.2 | 326.9 | 2.66× faster |
| interp.unordered | 1,024 elements | 38,150.5 | 14,334.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 150.0 | 2.67× faster |
| invert | 3 elements | 370.2 | 138.8 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 460.9 | 172.8 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 871.9 | 326.5 | 2.67× faster |
| nonzero | 3 elements | 604.0 | 225.5 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 461.0 | 172.0 | 2.68× faster |
| Arguments: interp period | 512 elements | 20,915.0 | 7,795.0 | 2.68× faster |
| bitwise invert | 3 elements | 390.6 | 145.5 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,600.0 | 7,300.0 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 381.5 | 141.6 | 2.69× faster |
| positive | 3 elements | 377.6 | 140.0 | 2.70× faster |
| Array method: copy | 1,024 elements | 565.2 | 209.5 | 2.70× faster |
| operator.matmul | 1,024 elements | 1,113.0 | 412.5 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 7,700.0 | 2.70× faster |
| sin | 3 elements | 379.6 | 140.5 | 2.70× faster |
| cos | 3 elements | 398.1 | 147.3 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 879.3 | 325.2 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,500.0 | 9,800.0 | 2.70× faster |
| sign | 3 elements | 385.3 | 142.3 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,850.0 | 7,700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| operator.floordiv | 3 elements | 496.7 | 182.7 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 4,300.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,060.0 | 1,490.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,550.0 | 6,800.0 | 2.73× faster |
| transpose | 1 × 3 | 435.5 | 159.5 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| integer minimum | 3 elements, int64 | 417.7 | 152.7 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 420.0 | 2.74× faster |
| integer operator.negative | 1,024 elements, int64 | 726.6 | 265.0 | 2.74× faster |
| operator.divmod | 3 elements | 1,210.2 | 440.6 | 2.75× faster |
| integer maximum | 3 elements, int64 | 420.2 | 152.9 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 466.9 | 169.5 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.0 | 1,900.0 | 2.76× faster |
| squared length | 1,024 elements | 967.9 | 350.1 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 650.0 | 2.77× faster |
| bitwise not | 1,024 elements | 1,057.3 | 381.8 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 450.9 | 162.8 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| reshape | 3 elements | 764.0 | 275.0 | 2.78× faster |
| integer absolute | 3 elements, int64 | 375.7 | 135.1 | 2.78× faster |
| bitwise invert | 1,024 elements | 1,071.3 | 385.1 | 2.78× faster |
| diagonal | 1 × 3 | 715.0 | 257.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 6,800.0 | 2.79× faster |
| invert | 1,024 elements | 1,005.9 | 359.9 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| unravel index | 3 elements | 922.5 | 329.0 | 2.80× faster |
| transpose | 16 × 64 | 437.5 | 156.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 375.8 | 133.7 | 2.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 800.0 | 2.81× faster |
| integer subtract | 1,024 elements, int64 | 1,045.5 | 371.7 | 2.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 390.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,373.4 | 485.3 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 950.0 | 2.84× faster |
| concatenate | 1,024 elements | 1,347.5 | 473.5 | 2.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| diagonal | 32 × 32 | 738.5 | 257.5 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 465.4 | 162.1 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| inner | 1,024 elements | 1,179.5 | 410.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 468.2 | 162.3 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 450.0 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| random.rand | 3 elements | 940.5 | 325.5 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,570.0 | 2,260.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,800.0 | 5,400.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 395.1 | 134.5 | 2.94× faster |
| abs | 3 elements | 408.4 | 138.1 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,500.0 | 840.0 | 2.98× faster |
| integer operator.greater | 3 elements, int64 | 463.1 | 155.5 | 2.98× faster |
| absolute | 3 elements | 410.8 | 137.9 | 2.98× faster |
| integer operator.not equal | 1,024 elements, int64 | 831.4 | 278.9 | 2.98× faster |
| integer operator.equal | 1,024 elements, int64 | 830.4 | 278.4 | 2.98× faster |
| 3D vector absolute value | pre-existing rows | 398.9 | 133.7 | 2.98× faster |
| integer operator.less | 3 elements, int64 | 460.4 | 153.9 | 2.99× faster |
| negative | 3 elements | 387.8 | 129.4 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 464.0 | 154.7 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 464.9 | 154.9 | 3.00× faster |
| Output reuse: invert | 512 × 3, int64 | 1,235.0 | 410.0 | 3.01× faster |
| integer operator.equal | 3 elements, int64 | 467.7 | 155.1 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,300.0 | 5,400.0 | 3.02× faster |
| integer operator.less equal | 3 elements, int64 | 469.5 | 155.3 | 3.02× faster |
| operator.xor | 3 elements | 461.5 | 152.6 | 3.02× faster |
| sqrt | 3 elements | 376.4 | 124.3 | 3.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,820.0 | 930.0 | 3.03× faster |
| Array protocol: contains | 1,024 int64 elements | 2,437.1 | 802.4 | 3.04× faster |
| argmin | 1,024 elements | 1,328.5 | 436.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,250.0 | 5,000.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,950.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| where | 1,024 elements | 2,111.2 | 689.3 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| integer operator.invert | 1,024 elements, int64 | 1,067.3 | 346.8 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| squared distance | 1,024 elements | 2,121.3 | 685.8 | 3.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,890.0 | 930.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,465.0 | 470.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,750.0 | 1,200.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| Array method: prod | 3 elements | 695.0 | 221.5 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,040.0 | 650.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: argmax | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,715.0 | 4,640.0 | 3.17× faster |
| integer operator.positive | 3 elements, int64 | 404.5 | 127.4 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| integer multiply | 1,024 elements, int64 | 1,018.7 | 319.2 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,800.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 2,000.0 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 404.6 | 126.2 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 970.0 | 3.21× faster |
| bool | scalar 3 | 279.5 | 87.0 | 3.21× faster |
| linspace: dtype=float64 | 512 samples | 7,100.0 | 2,210.0 | 3.21× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 305.0 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 2,090.0 | 650.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,150.0 | 3.22× faster |
| array equiv | 3 elements | 2,042.5 | 634.5 | 3.22× faster |
| operator.divmod | 1,024 elements | 8,902.7 | 2,765.3 | 3.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 205.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 984.5 | 305.5 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,950.0 | 3.23× faster |
| indices | 32 × 32 | 4,265.0 | 1,318.0 | 3.24× faster |
| 3D vector unary plus | pre-existing rows | 409.0 | 126.2 | 3.24× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,525.0 | 470.0 | 3.24× faster |
| Arguments: index range | 512 × 3, float64 | 29,095.0 | 8,955.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,550.0 | 1,400.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Array method: all | 1,024 elements | 2,463.5 | 757.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 8,917.7 | 2,740.2 | 3.25× faster |
| divmod | 1,024 elements | 13,888.0 | 4,261.7 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| vecdot | 1,024 elements | 978.5 | 300.0 | 3.26× faster |
| random.rand | 1,024 elements | 8,189.5 | 2,508.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| integer operator.negative | 3 elements, int64 | 417.1 | 127.4 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,600.0 | 3.28× faster |
| frombuffer.offset | 1,024 elements | 548.5 | 167.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 1,500.0 | 3.30× faster |
| copy | 1,024 elements | 916.5 | 277.5 | 3.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 360.0 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,600.0 | 1,085.0 | 3.32× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.0 | 440.0 | 3.32× faster |
| 2D vector unary plus | pre-existing rows | 420.2 | 126.4 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| bitwise xor | 1,024 elements | 1,085.5 | 325.4 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 977.7 | 293.0 | 3.34× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,460.0 | 2,830.0 | 3.34× faster |
| bool | scalar 1,024 | 292.5 | 87.5 | 3.34× faster |
| squeeze | 1 × 3 | 375.0 | 112.0 | 3.35× faster |
| bincount | 1,024 elements | 1,600.5 | 477.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,495.0 | 1,040.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| unique: return counts | 512 elements | 15,670.0 | 4,650.0 | 3.37× faster |
| arange | 3 elements | 478.7 | 142.0 | 3.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,485.0 | 440.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,400.0 | 710.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,800.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,223.8 | 361.8 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| integer operator.absolute | 3 elements, int64 | 406.1 | 119.9 | 3.39× faster |
| Arguments: fromiter count | 512 Python integers | 8,815.0 | 2,600.0 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,006.9 | 296.3 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,420.0 | 710.0 | 3.41× faster |
| trace | 32 × 32 | 1,256.5 | 368.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,300.0 | 3.42× faster |
| bitwise or | 1,024 elements | 1,121.1 | 327.7 | 3.42× faster |
| eye | 32 × 32 | 1,659.5 | 484.5 | 3.43× faster |
| count nonzero | 1,024 elements | 1,031.5 | 301.0 | 3.43× faster |
| vstack | 3 elements | 2,477.0 | 722.5 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,230.0 | 650.0 | 3.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,460.0 | 425.0 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,790.0 | 520.0 | 3.44× faster |
| vstack | 1,024 elements | 3,321.0 | 964.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| array equal | 3 elements | 1,604.5 | 465.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| isclose | 1,024 elements | 20,605.5 | 5,963.5 | 3.46× faster |
| Array method: min | 3 elements | 679.8 | 196.7 | 3.46× faster |
| linspace: dtype=bool | 512 samples | 8,070.0 | 2,330.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,550.0 | 4,200.0 | 3.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 710.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,700.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,800.0 | 3.47× faster |
| bitwise and | 1,024 elements | 1,128.5 | 324.8 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 975.8 | 280.8 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,883.5 | 541.0 | 3.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,960.0 | 850.0 | 3.48× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,290.0 | 370.0 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 984.3 | 281.8 | 3.49× faster |
| integer floor divide | 1,024 elements, int64 | 8,544.5 | 2,446.1 | 3.49× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| linspace: retstep=True | 512 samples | 6,490.0 | 1,850.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 991.7 | 282.3 | 3.51× faster |
| moveaxis | 1 × 3 | 2,478.5 | 704.0 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,090.0 | 590.0 | 3.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,720.0 | 485.0 | 3.55× faster |
| column stack | 3 elements | 2,369.0 | 666.5 | 3.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Array method: sum | 1,024 elements | 969.0 | 272.5 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,023.9 | 287.9 | 3.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,565.0 | 440.0 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| operator.floordiv | 1,024 elements | 7,909.4 | 2,218.1 | 3.57× faster |
| divmod | 3 elements | 1,115.1 | 312.7 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,500.0 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,033.4 | 289.4 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 974.5 | 272.9 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| operator.xor | 1,024 elements | 1,114.8 | 312.1 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,850.0 | 4,150.0 | 3.58× faster |
| diag | 3 elements | 1,345.5 | 375.5 | 3.58× faster |
| Arguments: index range | 8 × 3, float64 | 2,330.0 | 650.0 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,016.7 | 283.3 | 3.59× faster |
| trace | 1 × 3 | 1,228.5 | 341.5 | 3.60× faster |
| linspace: dtype=int64 | 512 samples | 8,850.0 | 2,460.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,065.0 | 9,180.4 | 3.60× faster |
| Output reuse: minimum | 8 × 3, float64 | 685.0 | 190.0 | 3.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| frombuffer.offset | 3 elements | 611.0 | 168.5 | 3.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,550.0 | 700.0 | 3.64× faster |
| random.uniform | 1,024 elements | 10,129.0 | 2,776.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 986.3 | 270.3 | 3.65× faster |
| fliplr | 1,024 elements | 436.5 | 119.5 | 3.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,760.0 | 755.0 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 987.7 | 270.1 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| flatnonzero | 3 elements | 1,133.5 | 308.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,600.0 | 3,700.0 | 3.68× faster |
| arange | 1,024 elements | 780.3 | 211.8 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,640.0 | 1,255.0 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,230.0 | 3.70× faster |
| fliplr | 3 elements | 444.0 | 120.0 | 3.70× faster |
| outer | 1,024 elements | 17,112.0 | 4,612.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,200.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 5,620.0 | 1,510.0 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 33,152.0 | 8,901.3 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,025.9 | 274.8 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 750.0 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| allclose | 1,024 elements | 22,337.0 | 5,969.0 | 3.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,250.0 | 3.74× faster |
| 3D vector negation | pre-existing rows | 430.2 | 114.9 | 3.74× faster |
| cumsum | 1,024 elements | 4,406.0 | 1,175.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 750.0 | 200.0 | 3.75× faster |
| ptp | 1,024 elements | 3,041.5 | 810.5 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,250.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 3,800.0 | 3.76× faster |
| diff | 3 elements | 2,214.0 | 588.0 | 3.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,650.0 | 1,500.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 4,100.0 | 3.77× faster |
| integer add | 1,024 elements, int64 | 1,142.9 | 302.5 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,041.1 | 275.2 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,038.3 | 274.3 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,485.0 | 920.0 | 3.79× faster |
| ix  | 1,024 elements | 2,250.6 | 593.3 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 260.0 | 3.81× faster |
| 2D vector negation | pre-existing rows | 436.0 | 114.2 | 3.82× faster |
| copysign | 1,024 elements | 2,842.0 | 741.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 381.5 | 99.5 | 3.83× faster |
| Output reuse: sum | 512 × 3, float64 | 7,060.0 | 1,840.0 | 3.84× faster |
| moveaxis | 16 × 64 | 2,544.0 | 663.0 | 3.84× faster |
| int64 | scalar 3 | 330.0 | 86.0 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,630.0 | 685.0 | 3.84× faster |
| amin | 1,024 elements | 1,626.6 | 422.7 | 3.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,810.0 | 730.0 | 3.85× faster |
| diag | 32 elements | 1,784.0 | 463.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,665.0 | 950.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,002.0 | 259.4 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,300.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.0 | 3,400.0 | 3.87× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,280.0 | 3,430.0 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,590.0 | 410.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,450.0 | 1,400.0 | 3.89× faster |
| int64 | scalar 1,024 | 331.5 | 85.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,300.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,400.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| intp | scalar 3 | 345.0 | 88.0 | 3.92× faster |
| fromiter | 1,024 elements | 24,195.0 | 6,167.5 | 3.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| rad2deg | 1,024 elements | 2,014.6 | 512.8 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 760.7 | 193.4 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,243.7 | 316.1 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,350.0 | 3.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,235.4 | 313.3 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 764.0 | 193.7 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.0 | 360.0 | 3.94× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 1,105.0 | 280.0 | 3.95× faster |
| eye | 2 × 2 | 1,432.5 | 362.5 | 3.95× faster |
| Array method: max | 3 elements | 737.0 | 186.5 | 3.95× faster |
| degrees | 1,024 elements | 2,087.6 | 528.1 | 3.95× faster |
| Array method: any | 3 elements | 1,433.5 | 362.5 | 3.95× faster |
| ix  | 3 elements | 2,276.0 | 574.6 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,850.0 | 4,000.0 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 805.0 | 203.1 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 1,600.0 | 3.97× faster |
| clip | 1,024 elements | 2,934.0 | 738.8 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,600.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,700.0 | 3,700.0 | 3.97× faster |
| positive | 1,024 elements | 827.7 | 208.1 | 3.98× faster |
| distance | 1,024 elements | 2,958.6 | 742.5 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,250.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,750.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 300.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,850.0 | 3,700.0 | 4.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,245.0 | 310.0 | 4.02× faster |
| amax | 1,024 elements | 1,625.8 | 404.8 | 4.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,265.2 | 314.5 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 874.8 | 217.2 | 4.03× faster |
| unique: return index | 512 elements | 17,885.0 | 4,440.0 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,895.0 | 1,710.0 | 4.03× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 300.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 793.5 | 196.5 | 4.04× faster |
| Array protocol: iter | 3 int64 elements | 624.0 | 154.4 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,080.2 | 267.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| stack | 1,024 elements | 3,321.6 | 819.0 | 4.06× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,260.0 | 310.0 | 4.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 5,800.0 | 4.07× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 580.0 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| integer operator.add | 1,024 elements, int64 | 1,178.8 | 289.5 | 4.07× faster |
| array equiv | 1,024 elements | 2,972.5 | 730.0 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,170.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,305.0 | 320.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as right operand | 796.9 | 195.0 | 4.09× faster |
| searchsorted | 1,024 elements | 15,872.5 | 3,878.5 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,200.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,000.0 | 4.10× faster |
| intp | scalar 1,024 | 351.5 | 85.5 | 4.11× faster |
| array equal | 1,024 elements | 2,661.0 | 646.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,450.0 | 1,800.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 785.0 | 189.6 | 4.14× faster |
| identity | 2 × 2 | 1,659.0 | 400.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,150.0 | 1,000.0 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,100.0 | 5,800.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,600.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| isneginf | 1,024 elements | 2,850.5 | 684.0 | 4.17× faster |
| take | 3 elements | 1,119.0 | 268.0 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 3,700.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 3,700.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.0 | 3,700.0 | 4.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,600.0 | 4.22× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,520.0 | 360.0 | 4.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,310.0 | 310.0 | 4.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,525.0 | 360.0 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| all | 1,024 elements | 3,135.0 | 737.2 | 4.25× faster |
| meshgrid | two 32-element vectors | 14,376.5 | 3,380.0 | 4.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,750.0 | 880.0 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 767.1 | 179.8 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,580.0 | 370.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| identity | 32 × 32 | 2,226.5 | 521.0 | 4.27× faster |
| broadcast arrays | 3 elements | 1,487.5 | 348.0 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 1,800.0 | 4.28× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 180.0 | 4.28× faster |
| broadcast arrays | 1,024 elements | 1,487.0 | 347.5 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,100.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| cross | 1,024 × 3 | 27,369.0 | 6,378.4 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| rollaxis | 1 × 3 | 810.5 | 188.0 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 794.8 | 184.3 | 4.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,170.0 | 1,430.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,750.0 | 1,100.0 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 802.0 | 185.6 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 759.8 | 175.4 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 753.2 | 173.5 | 4.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,050.0 | 3,000.0 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,345.0 | 2,140.0 | 4.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,870.0 | 1,570.0 | 4.38× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| integer positive | 1,024 elements, int64 | 895.5 | 204.3 | 4.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| Arguments: take clip | 512 × 3, float64 | 6,290.0 | 1,430.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,855.0 | 1,785.0 | 4.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,880.0 | 2,470.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,545.0 | 350.0 | 4.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,815.0 | 410.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| ravel multi index | 3 elements | 1,178.5 | 266.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 900.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| diff | 1,024 elements | 3,088.0 | 692.0 | 4.46× faster |
| determinant | 32 × 32 | 10,652.0 | 2,383.9 | 4.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 2,900.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 180.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 810.0 | 179.3 | 4.52× faster |
| broadcast to | 3 elements | 2,331.0 | 515.0 | 4.53× faster |
| 2D vector addition | existing row, tuple as left operand | 818.0 | 180.3 | 4.54× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,490.0 | 2,090.0 | 4.54× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,385.0 | 1,625.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,865.0 | 630.0 | 4.55× faster |
| around | 1,024 elements | 1,533.5 | 337.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 4,500.0 | 4.56× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 180.0 | 4.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,800.0 | 395.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,800.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,600.0 | 2,100.0 | 4.57× faster |
| integer divide | 3 elements, int64 | 951.4 | 207.9 | 4.58× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,060.0 | 450.0 | 4.58× faster |
| linalg.det | 32 × 32 | 10,885.0 | 2,376.3 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| integer true divide | 3 elements, int64 | 951.7 | 207.0 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,650.0 | 4,700.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,600.0 | 4.61× faster |
| rollaxis | 16 × 64 | 823.0 | 178.5 | 4.61× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 814.8 | 176.6 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,550.0 | 4.62× faster |
| isposinf | 1,024 elements | 3,476.5 | 752.5 | 4.62× faster |
| full like | 3 elements | 1,190.0 | 257.5 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,520.0 | 2,055.0 | 4.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,485.0 | 535.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 4,800.0 | 4.65× faster |
| 3D vector addition | existing row, tuple as left operand | 856.5 | 184.2 | 4.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,230.0 | 690.0 | 4.68× faster |
| expand dims | 3 elements | 1,555.0 | 331.5 | 4.69× faster |
| full | 3 elements | 903.0 | 192.0 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,550.0 | 4.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 845.4 | 179.5 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 4,600.0 | 4.72× faster |
| Output reuse: stack | 8 × 3, float64 | 2,880.0 | 610.0 | 4.72× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,520.0 | 320.0 | 4.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 1,700.0 | 4.76× faster |
| Output reuse: std | 512 × 3, float64 | 29,235.0 | 6,135.0 | 4.77× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 3,000.0 | 4.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,195.0 | 670.0 | 4.77× faster |
| round | 1,024 elements | 1,560.9 | 326.9 | 4.77× faster |
| vecdot | 3 elements | 870.5 | 182.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,900.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: var | 512 × 3, float64 | 28,230.0 | 5,880.0 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 927.5 | 192.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| prod | 1,024 elements | 2,588.0 | 535.0 | 4.84× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,130.0 | 440.0 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,800.0 | 4,500.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| matmul | 3 elements | 874.7 | 180.3 | 4.85× faster |
| broadcast shapes | 1,024 elements | 1,415.0 | 291.5 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,995.0 | 410.0 | 4.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,650.0 | 750.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: var correction | 512 × 3, float64 | 28,140.0 | 5,755.0 | 4.89× faster |
| broadcast to | 1,024 elements | 2,582.0 | 527.5 | 4.89× faster |
| interp.unordered | 3 elements | 1,029.5 | 210.0 | 4.90× faster |
| stack | 3 elements | 2,557.2 | 521.2 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,150.0 | 4,300.0 | 4.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,150.0 | 4,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| broadcast shapes | 3 elements | 1,429.5 | 290.0 | 4.93× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,265.0 | 1,470.0 | 4.94× faster |
| nonzero | 1,024 elements | 4,597.5 | 930.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 1,300.0 | 4.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,450.0 | 1,900.0 | 4.97× faster |
| right shift | 1,024 elements | 1,940.3 | 389.8 | 4.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,945.0 | 5,810.0 | 4.98× faster |
| flatnonzero | 1,024 elements | 5,088.5 | 1,019.5 | 4.99× faster |
| interp | 3 elements | 1,072.0 | 214.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,400.0 | 5.01× faster |
| where | 3 elements | 919.8 | 183.0 | 5.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,425.0 | 5,845.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 2,300.0 | 5.04× faster |
| full | 1,024 elements | 1,200.5 | 237.5 | 5.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 1,800.0 | 5.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 2,800.0 | 5.07× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,300.0 | 5.08× faster |
| Arguments: std correction | 512 × 3, float64 | 29,145.0 | 5,740.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,620.0 | 515.0 | 5.09× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,460.0 | 5,750.0 | 5.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,900.0 | 5.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,800.0 | 2,100.0 | 5.14× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,555.0 | 5,740.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,750.0 | 1,500.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,750.0 | 4,400.0 | 5.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,150.0 | 800.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 3,000.0 | 5.20× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,100.0 | 2,900.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,300.0 | 5.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,200.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| full like | 1,024 elements | 1,568.0 | 298.5 | 5.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| hstack | 1,024 elements | 2,485.9 | 471.3 | 5.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 830.0 | 5.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,485.0 | 660.0 | 5.28× faster |
| hypot | 1,024 elements | 5,351.9 | 1,011.3 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,900.0 | 5.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,390.0 | 820.0 | 5.35× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,520.0 | 470.0 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 33,795.0 | 6,281.9 | 5.38× faster |
| Array method: mean | 1,024 elements | 2,917.5 | 541.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| fabs | 1,024 elements | 2,714.5 | 501.5 | 5.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,745.0 | 690.0 | 5.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 630.0 | 5.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 200.0 | 5.45× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 220.0 | 5.45× faster |
| left shift | 1,024 elements | 1,640.3 | 300.4 | 5.46× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,900.0 | 530.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 950.0 | 5.47× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,300.0 | 5.48× faster |
| Output reuse: stack | 512 × 3, float64 | 7,630.0 | 1,390.0 | 5.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.true divide | 3 elements, int64 | 1,015.7 | 184.5 | 5.51× faster |
| searchsorted | 3 elements | 1,096.5 | 199.0 | 5.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| integer operator.matmul | 3 elements, int64 | 907.7 | 163.1 | 5.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 3,000.0 | 5.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,355.0 | 780.0 | 5.58× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,890.0 | 3,200.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| array | 1,024 elements | 36,730.5 | 6,551.9 | 5.61× faster |
| deg2rad | 1,024 elements | 2,043.4 | 363.2 | 5.63× faster |
| argsort | 3 elements, non-monotonic | 1,269.0 | 224.0 | 5.67× faster |
| 2D vector cross product | pre-existing rows | 466.7 | 82.3 | 5.67× faster |
| Output reuse: mean | 512 × 3, float64 | 10,465.0 | 1,845.0 | 5.67× faster |
| argmin | 3 elements | 1,083.0 | 190.5 | 5.69× faster |
| repeat | 3 elements | 1,130.5 | 198.5 | 5.70× faster |
| Array method: sum | 3 elements | 628.9 | 110.2 | 5.71× faster |
| argmax | 3 elements | 1,068.5 | 187.0 | 5.71× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,055.0 | 3,630.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 1,600.0 | 5.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,585.0 | 2,165.0 | 5.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,485.0 | 770.0 | 5.82× faster |
| operator.right shift | 1,024 elements | 2,206.7 | 378.8 | 5.83× faster |
| sum | 1,024 elements | 1,734.3 | 297.7 | 5.83× faster |
| interp | 1,024 elements | 8,058.0 | 1,381.5 | 5.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 3,300.0 | 5.85× faster |
| Arguments: unique equal nan | 512 elements | 14,195.0 | 2,420.0 | 5.87× faster |
| radians | 1,024 elements | 2,045.3 | 348.3 | 5.87× faster |
| Output reuse: prod | 512 × 3, float64 | 6,410.0 | 1,090.0 | 5.88× faster |
| meshgrid | two 3-element vectors | 12,774.0 | 2,168.5 | 5.89× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,400.0 | 12,615.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,450.0 | 1,600.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 1,200.0 | 5.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,124.5 | 3,525.5 | 5.99× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,000.0 | 1,500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 240.0 | 6.00× faster |
| repeat | 1,024 elements | 7,172.0 | 1,190.5 | 6.02× faster |
| ravel multi index | 1,024 elements | 6,314.0 | 1,038.0 | 6.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,400.0 | 4,000.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,965.0 | 1,135.0 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,250.0 | 1,500.0 | 6.17× faster |
| random.randint | 1,024 elements | 14,621.5 | 2,369.0 | 6.17× faster |
| Output reuse: round | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,085.0 | 12,140.0 | 6.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,425.0 | 1,200.0 | 6.19× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 200.0 | 6.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,345.0 | 10,695.0 | 6.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,124.0 | 4,193.5 | 6.23× faster |
| array split | 1,024 elements | 7,384.0 | 1,185.0 | 6.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,500.0 | 240.0 | 6.25× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,700.0 | 6.30× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,200.0 | 1,600.0 | 6.38× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,400.0 | 3,200.0 | 6.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,060.0 | 480.0 | 6.38× faster |
| array split | 3 elements | 6,470.0 | 1,010.0 | 6.41× faster |
| around | 3 elements | 1,112.5 | 173.5 | 6.41× faster |
| split | 1,024 elements | 8,311.5 | 1,292.0 | 6.43× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,700.0 | 6.44× faster |
| split | 3 elements | 7,195.0 | 1,116.0 | 6.45× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,260.0 | 970.0 | 6.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,100.0 | 480.0 | 6.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,820.0 | 10,770.0 | 6.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,290.0 | 970.0 | 6.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 2,115.0 | 325.0 | 6.51× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 330.0 | 6.55× faster |
| Array method: all | 3 elements | 1,315.6 | 200.6 | 6.56× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,900.0 | 4,100.0 | 6.56× faster |
| operator.left shift | 1,024 elements | 1,707.3 | 259.2 | 6.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,890.0 | 590.0 | 6.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,800.0 | 6.61× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,075.0 | 2,885.0 | 6.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,800.0 | 2,835.0 | 6.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,550.0 | 6.67× faster |
| zeros like: dtype=int | 512 elements | 1,470.0 | 220.0 | 6.68× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,700.0 | 6.70× faster |
| ones | 1,024 elements | 1,216.7 | 180.6 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,860.0 | 860.0 | 6.81× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,850.0 | 1,000.0 | 6.85× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,100.0 | 890.0 | 6.85× faster |
| operator.matmul | 3 elements | 962.0 | 140.0 | 6.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,895.0 | 710.0 | 6.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,450.0 | 500.0 | 6.90× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,950.0 | 2,600.0 | 6.90× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,135.0 | 880.0 | 6.97× faster |
| Array method: any | 1,024 elements | 2,544.0 | 363.5 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| std | 1,024 elements | 12,684.5 | 1,811.5 | 7.00× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,115.0 | 3,300.0 | 7.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,945.0 | 560.0 | 7.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,470.0 | 350.0 | 7.06× faster |
| Array method: mean | 3 elements | 2,540.5 | 357.5 | 7.11× faster |
| argwhere | 1,024 elements | 7,932.7 | 1,113.6 | 7.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| nansum | 1,024 elements, finite/NaN | 10,440.0 | 1,460.5 | 7.15× faster |
| Arguments: unique options | 512 elements | 33,215.0 | 4,640.0 | 7.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,955.0 | 5,080.0 | 7.27× faster |
| zeros like | 1,024 elements | 1,352.7 | 185.1 | 7.31× faster |
| prod | 3 elements | 1,419.5 | 193.0 | 7.35× faster |
| cos | 1,024 elements | 4,350.0 | 587.6 | 7.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,000.0 | 3,500.0 | 7.43× faster |
| sin | 1,024 elements | 4,131.7 | 556.1 | 7.43× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,300.0 | 3,400.0 | 7.44× faster |
| ones like | 1,024 elements | 1,776.0 | 237.5 | 7.48× faster |
| Output reuse: prod | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| round | 3 elements | 1,050.1 | 139.8 | 7.51× faster |
| Output reuse: sum | 8 × 3, float64 | 1,970.0 | 260.0 | 7.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,230.0 | 820.0 | 7.60× faster |
| ones like | 3 elements | 1,410.5 | 184.5 | 7.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 310,475.0 | 40,585.0 | 7.65× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,760.0 | 230.0 | 7.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,000.0 | 3,000.0 | 7.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,500.0 | 2,000.0 | 7.75× faster |
| inner | 3 elements | 1,012.5 | 130.0 | 7.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,220.0 | 670.0 | 7.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 550.0 | 7.82× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,285.0 | 420.0 | 7.82× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,130.0 | 400.0 | 7.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,015.0 | 640.0 | 7.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,130.0 | 650.0 | 7.89× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,450.0 | 940.0 | 7.93× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,265.0 | 410.0 | 7.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 3,100.0 | 7.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,165.0 | 270.0 | 8.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,800.0 | 8.06× faster |
| ones | 3 elements | 955.2 | 118.3 | 8.07× faster |
| Arguments: interp period | 8 elements | 10,930.0 | 1,340.0 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 550.0 | 8.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,260.0 | 6,960.0 | 8.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,615.0 | 6,950.0 | 8.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,770.0 | 7,175.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| isneginf | 3 elements | 1,520.0 | 182.0 | 8.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,360.0 | 7,340.0 | 8.36× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| cumsum | 3 elements | 1,649.5 | 197.0 | 8.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,820.0 | 7,130.0 | 8.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,060.0 | 245.0 | 8.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,710.0 | 560.0 | 8.41× faster |
| unique: return index | 8 elements | 6,030.0 | 710.0 | 8.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,915.0 | 7,040.0 | 8.51× faster |
| mean | 1,024 elements | 3,414.0 | 400.0 | 8.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,450.0 | 400.0 | 8.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,860.0 | 215.0 | 8.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,400.0 | 6,970.0 | 8.67× faster |
| zeros like | 3 elements | 1,077.0 | 123.7 | 8.71× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 200.0 | 8.75× faster |
| hstack | 3 elements | 1,741.2 | 198.4 | 8.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,715.0 | 650.0 | 8.79× faster |
| indices | 2 × 2 | 3,013.0 | 342.0 | 8.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,760.0 | 6,890.0 | 8.82× faster |
| clip | 3 elements | 2,141.1 | 241.8 | 8.85× faster |
| random.uniform | 3 elements | 2,259.0 | 251.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| linspace | 1,024 elements | 6,238.0 | 684.2 | 9.12× faster |
| Output reuse: all | 8 × 3, float64 | 2,100.0 | 230.0 | 9.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,375.0 | 150.0 | 9.17× faster |
| any | 3 elements | 2,202.5 | 240.0 | 9.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,800.0 | 630.0 | 9.21× faster |
| Output reuse: take | 8 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 200.0 | 9.30× faster |
| amin | 3 elements | 1,321.6 | 142.1 | 9.30× faster |
| outer | 3 elements | 2,106.0 | 226.0 | 9.32× faster |
| dot | 3 elements | 781.7 | 83.8 | 9.33× faster |
| 2D vector dot product | pre-existing rows | 752.4 | 79.5 | 9.46× faster |
| amax | 3 elements | 1,340.7 | 140.5 | 9.54× faster |
| Output reuse: any | 8 × 3, float64 | 2,195.0 | 230.0 | 9.54× faster |
| interp.periodic | 3 elements | 11,992.5 | 1,245.5 | 9.63× faster |
| 3D vector dot product | pre-existing rows | 777.2 | 80.0 | 9.71× faster |
| diagflat | 32 elements | 5,238.5 | 535.0 | 9.79× faster |
| ptp | 3 elements | 2,507.5 | 255.5 | 9.81× faster |
| linspace: dtype=int64 | 8 samples | 7,120.0 | 720.0 | 9.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,560.0 | 460.0 | 9.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,600.0 | 9.96× faster |
| tile | 1,024 elements | 3,528.0 | 353.5 | 9.98× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,535.0 | 650.0 | 10.05× faster |
| tan | 1,024 elements | 6,111.0 | 605.1 | 10.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,920.0 | 585.0 | 10.12× faster |
| sum | 3 elements | 1,356.2 | 134.0 | 10.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,140.0 | 2,075.0 | 10.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,990.0 | 2,060.0 | 10.19× faster |
| Output reuse: take | 512 × 3, float64 | 6,165.0 | 605.0 | 10.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,500.0 | 2,600.0 | 10.19× faster |
| cumprod | 3 elements | 1,456.8 | 140.7 | 10.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,215.0 | 2,040.0 | 10.40× faster |
| Output reuse: all | 512 × 3, float64 | 9,530.0 | 910.0 | 10.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,300.0 | 2,500.0 | 10.52× faster |
| arccos | 1,024 elements | 6,709.0 | 633.2 | 10.60× faster |
| linspace: dtype=float64 | 8 samples | 6,200.0 | 585.0 | 10.60× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,240.0 | 210.0 | 10.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,000.0 | 4,700.0 | 10.85× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,450.0 | 2,250.0 | 10.87× faster |
| isposinf | 3 elements | 1,998.0 | 183.0 | 10.92× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,185.0 | 200.0 | 10.93× faster |
| diagflat | 3 elements | 4,790.0 | 438.0 | 10.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,910.0 | 540.0 | 10.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,760.0 | 160.0 | 11.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,650.0 | 4,800.0 | 11.39× faster |
| squared length | 3 elements | 856.0 | 73.4 | 11.66× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,690.0 | 400.0 | 11.72× faster |
| unique: axis=0, return counts | 512 × 2 | 228,925.0 | 19,410.0 | 11.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,730.0 | 400.0 | 11.82× faster |
| 3D vector squared length | pre-existing rows | 835.3 | 70.5 | 11.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,450.0 | 1,200.0 | 12.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D vector squared length | pre-existing rows | 848.8 | 69.6 | 12.20× faster |
| linspace: dtype=bool | 8 samples | 6,785.0 | 550.0 | 12.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,400.0 | 12.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,370.0 | 270.0 | 12.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.0 | 300.0 | 12.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 1,900.0 | 12.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,760.0 | 220.0 | 12.55× faster |
| nansum | 3 elements, finite/NaN | 4,534.0 | 361.0 | 12.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,400.0 | 12.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,985.0 | 1,510.0 | 12.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,440.0 | 270.0 | 12.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 1,000.0 | 12.80× faster |
| mean | 3 elements | 2,942.0 | 229.0 | 12.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 400.0 | 13.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,450.0 | 1,100.0 | 13.14× faster |
| unique: axis=0, return index | 512 × 2 | 254,945.0 | 19,370.0 | 13.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| linspace: retstep=True | 8 samples | 5,720.0 | 430.0 | 13.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,345.0 | 545.0 | 13.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 273,870.0 | 20,155.0 | 13.59× faster |
| linspace: endpoint=False | 8 samples | 5,045.0 | 370.0 | 13.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,870.0 | 4,370.0 | 13.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,295.0 | 4,340.0 | 13.89× faster |
| unravel index | 1,024 elements | 15,430.5 | 1,109.5 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 1,100.0 | 14.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 300.0 | 14.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,200.0 | 1,800.0 | 14.00× faster |
| any | 1,024 elements | 3,357.5 | 239.5 | 14.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,500.0 | 1,100.0 | 14.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 900.0 | 14.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 1,100.0 | 14.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,130.0 | 4,290.0 | 14.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,200.0 | 14.25× faster |
| all | 3 elements | 2,093.9 | 146.0 | 14.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,000.0 | 14.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,710.0 | 250.0 | 14.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,850.0 | 1,200.0 | 14.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,465.0 | 4,040.0 | 14.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,545.0 | 300.0 | 15.15× faster |
| tile | 3 elements | 2,995.5 | 197.5 | 15.17× faster |
| distance | 3 elements | 2,211.0 | 140.8 | 15.70× faster |
| linalg.norm | 3 elements | 1,480.5 | 92.7 | 15.97× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,065.0 | 190.0 | 16.13× faster |
| 3D vector distance | pre-existing rows | 2,184.5 | 134.3 | 16.27× faster |
| squared distance | 3 elements | 1,459.8 | 89.6 | 16.29× faster |
| determinant | 3 × 3 | 2,828.9 | 173.0 | 16.35× faster |
| 2D vector distance | pre-existing rows | 2,163.8 | 132.3 | 16.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,750.0 | 900.0 | 16.39× faster |
| argwhere | 3 elements | 2,581.2 | 156.6 | 16.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,340.0 | 1,050.0 | 16.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,550.0 | 3,480.0 | 16.54× faster |
| random.seed | seed value | 1,787.0 | 107.5 | 16.62× faster |
| 2D vector length (norm) | pre-existing rows | 1,463.1 | 87.7 | 16.68× faster |
| linalg.det | 3 × 3 | 2,883.3 | 172.7 | 16.70× faster |
| roll | 1,024 elements | 9,619.5 | 575.0 | 16.73× faster |
| 3D vector squared distance | pre-existing rows | 1,451.7 | 85.6 | 16.96× faster |
| 3D vector length (norm) | pre-existing rows | 1,503.2 | 88.5 | 16.99× faster |
| 2D vector squared distance | pre-existing rows | 1,428.4 | 83.4 | 17.13× faster |
| random.randint | 3 elements | 5,596.0 | 325.0 | 17.22× faster |
| unique | 1,024 elements | 13,617.0 | 779.7 | 17.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,350.0 | 800.0 | 17.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,450.0 | 800.0 | 18.06× faster |
| nanmin | 3 elements, finite/NaN | 3,025.5 | 165.5 | 18.28× faster |
| Output reuse: var | 8 × 3, float64 | 10,850.0 | 590.0 | 18.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,880.0 | 210.0 | 18.48× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,640.0 | 3,925.0 | 18.76× faster |
| normalize | 3 elements | 2,390.5 | 126.9 | 18.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,200.0 | 800.0 | 19.00× faster |
| Output reuse: any | 512 × 3, float64 | 9,120.0 | 480.0 | 19.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 800.0 | 19.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 800.0 | 19.38× faster |
| nanmax | 3 elements, finite/NaN | 2,985.0 | 153.5 | 19.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,905.0 | 2,840.0 | 19.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,275.0 | 2,820.0 | 19.96× faster |
| unique: return counts | 8 elements | 11,910.0 | 590.0 | 20.19× faster |
| 2D vector normalization | pre-existing rows | 2,463.0 | 122.0 | 20.19× faster |
| Output reuse: std | 8 × 3, float64 | 11,410.0 | 560.0 | 20.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,485.0 | 220.0 | 20.39× faster |
| 3D vector normalization | pre-existing rows | 2,528.7 | 124.0 | 20.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 750.0 | 20.40× faster |
| roll | 3 elements | 8,572.0 | 414.0 | 20.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,930.0 | 2,790.0 | 20.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.0 | 600.0 | 21.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,650.0 | 600.0 | 21.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,705.0 | 3,865.0 | 21.40× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,570.0 | 260.0 | 21.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,900.0 | 600.0 | 21.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,195.0 | 3,520.0 | 21.65× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.0 | 600.0 | 21.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,200.0 | 970.0 | 22.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,475.0 | 3,605.0 | 23.16× faster |
| Arguments: unique equal nan | 8 elements | 10,315.0 | 440.0 | 23.44× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,150.0 | 600.0 | 23.58× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,120.0 | 470.0 | 23.66× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,250.0 | 600.0 | 23.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,100.0 | 550.0 | 23.82× faster |
| Arguments: unique options | 8 elements | 18,950.0 | 790.0 | 23.99× faster |
| Arguments: var correction | 8 × 3, float64 | 10,765.0 | 440.0 | 24.47× faster |
| linspace | 3 elements | 5,467.0 | 223.4 | 24.47× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,835.0 | 470.0 | 25.18× faster |
| Array protocol: contains | 3 int64 elements | 1,823.3 | 68.9 | 26.46× faster |
| Arguments: std correction | 8 × 3, float64 | 11,300.0 | 420.0 | 26.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,950.0 | 400.0 | 27.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,410.0 | 410.0 | 27.83× faster |
| unique | 3 elements | 7,700.0 | 256.9 | 29.97× faster |
| std | 3 elements | 10,753.0 | 312.5 | 34.41× faster |
| isclose | 3 elements | 15,788.0 | 446.0 | 35.40× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,665.0 | 955.0 | 44.68× faster |
| unique: axis=0, return index | 8 × 2 | 37,810.0 | 755.0 | 50.08× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,935.0 | 950.0 | 55.72× faster |
| unique: axis=0, return counts | 8 × 2 | 40,875.0 | 650.0 | 62.88× faster |
| allclose | 3 elements | 18,060.0 | 262.0 | 68.93× faster |
| cross | 3 elements | 17,878.0 | 139.9 | 127.79× faster |
| 3D vector cross product | pre-existing rows | 17,865.0 | 133.7 | 133.62× faster |
| Array protocol: repr | 3 int64 elements | 22,256.0 | 106.2 | 209.57× faster |
| coplanar | 4 points | 27,144.0 | 77.0 | 352.52× faster |
| coplanar | 1,024 points | 1,526,285.0 | 2,097.5 | 727.67× faster |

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
