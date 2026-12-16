# nvarray full benchmark (amd64, windows)

**2026-12-16 05:38 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 81.5 | 91.0 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 83.5 | 93.0 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.5 | 91.0 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 84.0 | 92.5 | 1.10× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 246.6 | 256.8 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.7 | 52.8 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.3 | 52.9 | 1.01× faster |
| Array method: tobytes | 3 elements | 100.5 | 96.9 | 1.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,625.0 | 25,090.0 | 1.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 1,600.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 336.3 | 315.2 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 7,620.0 | 7,070.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,440.0 | 6,895.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,030.0 | 9,190.0 | 1.09× faster |
| sin out | 512 elements | 2,900.0 | 2,640.0 | 1.10× faster |
| log2 | 1,024 elements | 9,753.0 | 8,809.5 | 1.11× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,465.0 | 8,530.0 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,240.0 | 11,020.0 | 1.11× faster |
| sinh | 1,024 elements | 8,836.0 | 7,943.0 | 1.11× faster |
| Array method: tolist | 3 elements | 137.7 | 123.2 | 1.12× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,120.0 | 11,650.0 | 1.13× faster |
| arcsinh | 1,024 elements | 18,982.5 | 16,837.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,428.0 | 5,694.5 | 1.13× faster |
| arcsin | 1,024 elements | 6,834.5 | 6,037.5 | 1.13× faster |
| log10 | 1,024 elements | 6,213.5 | 5,488.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,469.0 | 80,709.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,307.0 | 15,160.0 | 1.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,140.0 | 7,995.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log1p | 1,024 elements | 8,097.5 | 7,015.5 | 1.15× faster |
| Output reuse: power | 512 × 3, float64 | 28,760.0 | 24,850.0 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,458.5 | 68,622.5 | 1.16× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,620.0 | 7,420.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,390.5 | 60,395.5 | 1.17× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,850.0 | 17,810.0 | 1.17× faster |
| log | 1,024 elements | 6,021.0 | 5,140.5 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,000.0 | 6,800.0 | 1.18× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,050.0 | 7,660.0 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,690.0 | 11,520.0 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,150.0 | 1,800.0 | 1.19× faster |
| exp | 1,024 elements | 5,777.0 | 4,836.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,777.2 | 2,316.1 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,094.0 | 46,386.0 | 1.21× faster |
| Output reuse: tan | 512 × 3, float64 | 6,420.0 | 5,240.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 219.5 | 179.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 3 elements | 251.5 | 203.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 221.2 | 178.7 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,265.0 | 11,420.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| arctan | 1,024 elements | 6,121.5 | 4,891.5 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 645.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 251.5 | 200.0 | 1.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,465.0 | 3,510.0 | 1.27× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 840.0 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,710.0 | 2,110.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,280.0 | 1,740.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.5 | 129.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 630.0 | 1.33× faster |
| fmin | 1,024 elements | 858.0 | 641.0 | 1.34× faster |
| fmin.different | 1,024 elements | 861.0 | 631.5 | 1.36× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,600.0 | 1,170.0 | 1.37× faster |
| fmax | 1,024 elements | 922.5 | 672.5 | 1.37× faster |
| Array method: reshape | 3 elements | 220.9 | 159.7 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,850.0 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 420.0 | 1.43× faster |
| float64 | scalar 1,024 | 135.0 | 94.5 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 262.0 | 182.5 | 1.44× faster |
| Output reuse: sin | 512 × 3, float64 | 4,950.0 | 3,440.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| iterable | 1,024 elements | 130.0 | 90.0 | 1.44× faster |
| trunc | 1,024 elements | 769.5 | 532.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 800.0 | 550.0 | 1.45× faster |
| float64 | scalar 3 | 137.5 | 94.5 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,472.9 | 2,372.1 | 1.46× faster |
| divide | 1,024 elements | 989.6 | 674.4 | 1.47× faster |
| maximum | 1,024 elements | 862.7 | 585.9 | 1.47× faster |
| logical not | 1,024 elements | 1,234.6 | 838.2 | 1.47× faster |
| iterable | 3 elements | 131.5 | 89.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,300.0 | 1.48× faster |
| sqrt | 1,024 elements | 1,117.5 | 754.1 | 1.48× faster |
| true divide | 1,024 elements | 1,039.9 | 701.1 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,100.0 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| pow | 3 elements | 483.8 | 325.3 | 1.49× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 550.0 | 1.49× faster |
| isnan | 1,024 elements | 747.0 | 500.5 | 1.49× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,090.0 | 730.0 | 1.49× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| minimum | 1,024 elements | 823.7 | 547.8 | 1.50× faster |
| ceil | 1,024 elements | 723.6 | 480.1 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,720.0 | 1,140.0 | 1.51× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,850.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| integer minimum | 1,024 elements, int64 | 909.6 | 584.4 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.0 | 890.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| power | 3 elements | 495.7 | 312.4 | 1.59× faster |
| frombuffer.writable | 3 elements | 265.0 | 166.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| multiply | 3 elements | 425.5 | 264.9 | 1.61× faster |
| flip | 3 elements | 475.0 | 295.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,800.0 | 4,200.0 | 1.62× faster |
| flip | 1,024 elements | 477.0 | 294.0 | 1.62× faster |
| add | 3 elements | 422.9 | 259.7 | 1.63× faster |
| sqrt out | 512 elements | 850.0 | 520.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| remainder | 3 elements | 466.2 | 284.8 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 670.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,135.5 | 2,515.3 | 1.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,040.0 | 3,670.0 | 1.65× faster |
| Array method: ravel | 1,024 elements | 152.7 | 92.5 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,300.0 | 13,500.0 | 1.65× faster |
| subtract | 3 elements | 426.8 | 257.8 | 1.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 1,900.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,050.0 | 1.66× faster |
| floor | 1,024 elements | 741.9 | 447.3 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,900.0 | 13,200.0 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 295.0 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 450.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Array method: ravel | 3 elements | 153.0 | 91.7 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,950.0 | 13,700.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 13,700.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 325.0 | 1.69× faster |
| isfinite | 1,024 elements | 759.5 | 448.5 | 1.69× faster |
| mod | 3 elements | 465.9 | 274.9 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 13,200.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 605.0 | 1.72× faster |
| var | 1,024 elements | 11,673.5 | 6,778.0 | 1.72× faster |
| integer absolute | 1,024 elements, int64 | 1,140.8 | 661.2 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,499.0 | 868.6 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| sign | 1,024 elements | 1,577.6 | 911.9 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,650.0 | 2,100.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,850.0 | 13,100.0 | 1.74× faster |
| nvarray | 3 elements | 188.9 | 108.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| fromiter | 3 elements | 607.5 | 347.0 | 1.75× faster |
| zeros | 3 elements | 191.9 | 109.4 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,020.0 | 15,390.0 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,974.7 | 3,965.2 | 1.76× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 3,630.1 | 2,038.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,200.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,780.0 | 7,170.0 | 1.78× faster |
| bitwise not | 3 elements | 399.3 | 223.5 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,840.0 | 15,530.0 | 1.79× faster |
| trunc | 3 elements | 429.5 | 239.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 12,700.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| empty | 3 elements | 188.3 | 104.4 | 1.80× faster |
| integer abs | 1,024 elements, int64 | 1,196.9 | 663.1 | 1.81× faster |
| size | 1,024 elements | 245.5 | 136.0 | 1.81× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 980.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,150.0 | 12,800.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,730.0 | 7,030.0 | 1.81× faster |
| negative | 1,024 elements | 705.4 | 389.2 | 1.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,647.6 | 1,456.8 | 1.82× faster |
| zeros | 1,024 elements | 325.7 | 179.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,500.0 | 1.83× faster |
| fmax | 3 elements | 472.0 | 258.0 | 1.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,490.0 | 15,025.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 430.0 | 235.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| fabs | 3 elements | 433.0 | 236.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 1,615.0 | 880.0 | 1.84× faster |
| size | 3 elements | 248.0 | 135.0 | 1.84× faster |
| normalize | 1,024 elements | 3,084.3 | 1,678.7 | 1.84× faster |
| empty like | 3 elements | 295.0 | 160.5 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,683.7 | 1,459.5 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,200.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 2,900.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.0 | 3,000.0 | 1.85× faster |
| ndim | 3 elements | 215.0 | 116.0 | 1.85× faster |
| ndim | 1,024 elements | 215.0 | 116.0 | 1.85× faster |
| integer less | 1,024 elements, int64 | 815.9 | 440.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,750.0 | 3,100.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 2,870.0 | 1,545.0 | 1.86× faster |
| logical and | 1,024 elements | 1,597.6 | 858.9 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,150.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,050.0 | 5,400.0 | 1.86× faster |
| absolute | 1,024 elements | 729.3 | 390.2 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,400.0 | 1.87× faster |
| square | 3 elements | 439.0 | 234.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| true divide | 3 elements | 416.4 | 222.0 | 1.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,258.6 | 4,399.1 | 1.88× faster |
| floor divide | 3 elements | 467.0 | 248.4 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,800.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,078.1 | 572.6 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 463.8 | 246.1 | 1.88× faster |
| abs | 1,024 elements | 732.8 | 388.8 | 1.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,245.0 | 660.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 11,900.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,722.3 | 1,438.9 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,950.0 | 1.90× faster |
| arcsinh | 3 elements | 464.0 | 244.5 | 1.90× faster |
| add | 1,024 elements | 771.4 | 406.4 | 1.90× faster |
| Array method: min | 1,024 elements | 931.1 | 490.1 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 250.0 | 1.90× faster |
| signbit | 1,024 elements | 760.5 | 400.0 | 1.90× faster |
| divide | 3 elements | 406.3 | 213.7 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,994.5 | 27,274.5 | 1.91× faster |
| Arguments: fromiter count | 8 Python integers | 715.0 | 375.0 | 1.91× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 3D vector addition | pre-existing rows | 463.8 | 241.9 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,750.0 | 1.92× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| remainder | 1,024 elements | 14,815.0 | 7,713.2 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 8,184.1 | 4,256.8 | 1.92× faster |
| Output reuse: isnan | 512 × 3, float64 | 750.0 | 390.0 | 1.92× faster |
| not equal | 1,024 elements | 720.2 | 374.2 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,950.0 | 11,900.0 | 1.93× faster |
| integer mod | 1,024 elements, int64 | 8,208.2 | 4,249.2 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 463.9 | 239.3 | 1.94× faster |
| Array method: max | 1,024 elements | 936.7 | 482.9 | 1.94× faster |
| mod | 1,024 elements | 14,599.0 | 7,517.2 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,400.0 | 11,000.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,700.0 | 11,150.0 | 1.95× faster |
| var | 3 elements | 9,832.5 | 5,048.5 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 11,500.0 | 1.95× faster |
| isscalar | 1,024 elements | 640.0 | 328.5 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| 2D vector addition | pre-existing rows | 462.2 | 236.7 | 1.95× faster |
| less equal | 1,024 elements | 737.3 | 376.8 | 1.96× faster |
| isscalar | 3 elements | 642.0 | 327.5 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,405.0 | 13,915.0 | 1.97× faster |
| arcsin | 3 elements | 432.0 | 219.0 | 1.97× faster |
| multiply | 1,024 elements | 796.0 | 401.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,050.0 | 12,050.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 240.0 | 2.00× faster |
| sinh | 3 elements | 452.5 | 226.0 | 2.00× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,645.0 | 11,785.0 | 2.01× faster |
| integer add | 3 elements, int64 | 429.0 | 213.6 | 2.01× faster |
| bincount | 3 elements | 422.5 | 209.5 | 2.02× faster |
| arctan | 3 elements | 410.5 | 203.5 | 2.02× faster |
| fmin.different | 3 elements | 425.0 | 210.5 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 470.7 | 233.0 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 467.5 | 231.4 | 2.02× faster |
| nvarray | 1,024 elements | 332.1 | 163.9 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,800.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,800.0 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 710.0 | 2.03× faster |
| empty | 1,024 elements | 236.4 | 116.5 | 2.03× faster |
| rint | 1,024 elements | 794.0 | 390.5 | 2.03× faster |
| log1p | 3 elements | 405.0 | 199.0 | 2.04× faster |
| Arguments: bincount weights | 8 elements | 550.0 | 270.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 9,300.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,450.0 | 1,200.0 | 2.04× faster |
| subtract | 1,024 elements | 780.6 | 382.1 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,650.0 | 9,100.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| expm1 | 3 elements | 435.0 | 211.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,450.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 3,150.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: square | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| rint | 3 elements | 421.0 | 203.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,900.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 430.8 | 208.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,800.0 | 2.07× faster |
| array | 3 elements | 381.1 | 183.8 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Array method: flatten | 3 elements | 287.0 | 137.3 | 2.09× faster |
| logical xor | 3 elements | 445.7 | 213.2 | 2.09× faster |
| Output reuse: rint | 512 × 3, float64 | 900.0 | 430.0 | 2.09× faster |
| right shift | 3 elements | 432.3 | 206.1 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| log10 | 3 elements | 438.0 | 208.5 | 2.10× faster |
| log2 | 3 elements | 455.5 | 216.5 | 2.10× faster |
| log | 3 elements | 441.0 | 209.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| left shift | 3 elements | 433.2 | 205.3 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 3,100.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 9,300.0 | 2.12× faster |
| power | 1,024 elements | 18,138.5 | 8,558.4 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.3 | 209.5 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,240.0 | 2,470.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,292.5 | 6,262.3 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| square | 1,024 elements | 797.0 | 375.0 | 2.13× faster |
| Array method: copy | 3 elements | 288.4 | 135.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,100.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,600.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 423.2 | 198.5 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,700.0 | 8,300.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,085.0 | 14,100.0 | 2.13× faster |
| logical or | 3 elements | 439.7 | 205.3 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| sin out | 8 elements | 450.0 | 210.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 5,963.4 | 2,781.2 | 2.14× faster |
| pow | 1,024 elements | 18,335.5 | 8,548.3 | 2.14× faster |
| argmax | 1,024 elements | 1,290.5 | 601.0 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| isinf | 1,024 elements | 764.0 | 355.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,900.0 | 2.16× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,660.0 | 2,160.0 | 2.16× faster |
| exp | 3 elements | 452.0 | 209.5 | 2.16× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 8,500.0 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,850.0 | 2.16× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| greater | 1,024 elements | 721.8 | 333.5 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,950.0 | 12,450.0 | 2.16× faster |
| less | 1,024 elements | 742.2 | 342.7 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,950.0 | 900.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| greater equal | 1,024 elements | 759.5 | 350.4 | 2.17× faster |
| equal | 1,024 elements | 706.1 | 325.5 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 8,700.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 12,200.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 620.0 | 2.19× faster |
| Output reuse: isinf | 512 × 3, float64 | 790.0 | 360.0 | 2.19× faster |
| dot | 1,024 elements | 804.7 | 366.6 | 2.20× faster |
| deg2rad | 3 elements | 391.9 | 178.2 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 450.3 | 204.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,300.0 | 12,400.0 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,860.0 | 2,205.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 9,700.0 | 4,400.0 | 2.20× faster |
| Output reuse: concatenate | 8 × 3, float64 | 970.0 | 440.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,150.0 | 4,600.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 12,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,920.0 | 1,320.0 | 2.21× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,350.0 | 610.0 | 2.21× faster |
| frombuffer | 1,024 elements | 281.5 | 127.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 4,600.0 | 2.22× faster |
| radians | 3 elements | 397.2 | 179.1 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 800.0 | 360.0 | 2.22× faster |
| frombuffer | 3 elements | 273.0 | 122.5 | 2.23× faster |
| integer less equal | 1,024 elements, int64 | 887.7 | 397.6 | 2.23× faster |
| integer maximum | 1,024 elements, int64 | 1,312.3 | 585.7 | 2.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,660.0 | 740.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,100.0 | 8,500.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| cumprod | 1,024 elements | 4,890.0 | 2,171.6 | 2.25× faster |
| integer greater equal | 1,024 elements, int64 | 846.0 | 375.7 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 846.2 | 375.5 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 2,100.0 | 2.26× faster |
| arctan2 | 3 elements | 457.8 | 202.3 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| fmin | 3 elements | 588.5 | 260.0 | 2.26× faster |
| floor divide | 1,024 elements | 14,757.5 | 6,512.6 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.0 | 11,600.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,100.0 | 11,500.0 | 2.27× faster |
| degrees | 3 elements | 394.0 | 173.4 | 2.27× faster |
| integer pow | 1,024 elements, int64 | 2,196.6 | 966.4 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,600.0 | 2.28× faster |
| where(condition): 1d | 512 elements | 2,030.0 | 890.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| integer power | 3 elements, int64 | 429.5 | 188.1 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,150.0 | 11,400.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| rad2deg | 3 elements | 398.0 | 173.2 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| signbit | 3 elements | 451.5 | 195.5 | 2.31× faster |
| bitwise xor | 3 elements | 411.4 | 178.1 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 2,050.0 | 2.32× faster |
| matmul | 1,024 elements | 1,105.8 | 477.2 | 2.32× faster |
| isfinite | 3 elements | 445.0 | 192.0 | 2.32× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 442.0 | 190.4 | 2.32× faster |
| integer power | 1,024 elements, int64 | 2,200.3 | 947.7 | 2.32× faster |
| integer pow | 3 elements, int64 | 431.2 | 185.7 | 2.32× faster |
| bitwise and | 3 elements | 415.0 | 178.7 | 2.32× faster |
| where(condition): 2d | 512 × 2 | 6,580.0 | 2,830.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 446.2 | 191.2 | 2.33× faster |
| isnan | 3 elements | 450.0 | 192.5 | 2.34× faster |
| integer remainder | 3 elements, int64 | 446.3 | 190.8 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,850.0 | 2,500.0 | 2.34× faster |
| Array method: astype | 3 elements | 366.7 | 156.7 | 2.34× faster |
| isinf | 3 elements | 447.0 | 191.0 | 2.34× faster |
| logical or | 1,024 elements | 1,584.3 | 676.3 | 2.34× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,670.0 | 710.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 433.8 | 183.0 | 2.37× faster |
| integer not equal | 3 elements, int64 | 437.7 | 184.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| integer greater | 3 elements, int64 | 464.0 | 194.5 | 2.39× faster |
| bitwise or | 3 elements | 426.9 | 178.8 | 2.39× faster |
| copysign | 3 elements | 461.0 | 193.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: floor | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| around.decimals | 3 elements | 2,741.0 | 1,145.0 | 2.39× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 469.2 | 195.8 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 7,800.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: amax | 512 × 3, float64 | 16,415.0 | 6,815.0 | 2.41× faster |
| integer less | 3 elements, int64 | 439.6 | 182.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,850.0 | 8,650.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 8,700.0 | 2.41× faster |
| floor | 3 elements | 405.4 | 167.9 | 2.41× faster |
| Output reuse: amin | 512 × 3, float64 | 16,550.0 | 6,850.0 | 2.42× faster |
| hypot | 3 elements | 439.4 | 181.8 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| greater equal | 3 elements | 450.3 | 185.2 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 391.0 | 160.5 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.less | 1,024 elements, int64 | 784.1 | 320.9 | 2.44× faster |
| sqrt out | 8 elements | 440.0 | 180.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| less equal | 3 elements | 452.1 | 184.9 | 2.45× faster |
| tan | 3 elements | 414.0 | 169.2 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 10,650.0 | 2.45× faster |
| integer abs | 3 elements, int64 | 438.0 | 178.5 | 2.45× faster |
| integer operator.power | 1,024 elements, int64 | 2,314.8 | 942.8 | 2.46× faster |
| squared length | 1,024 elements | 858.9 | 349.5 | 2.46× faster |
| Array method: astype | 1,024 elements | 1,098.4 | 446.5 | 2.46× faster |
| less | 3 elements | 449.9 | 182.7 | 2.46× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| transpose | 1 × 3 | 424.0 | 172.0 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 474.4 | 192.3 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 462.6 | 187.3 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| integer negative | 1,024 elements, int64 | 764.9 | 308.9 | 2.48× faster |
| greater | 3 elements | 447.1 | 180.2 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,700.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| inner | 1,024 elements | 1,083.0 | 436.0 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,650.0 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,850.0 | 2.49× faster |
| ceil | 3 elements | 416.0 | 167.1 | 2.49× faster |
| count nonzero | 3 elements | 322.5 | 129.5 | 2.49× faster |
| copy | 3 elements | 558.0 | 224.0 | 2.49× faster |
| integer equal | 1,024 elements, int64 | 771.7 | 309.4 | 2.49× faster |
| nonzero | 3 elements | 595.5 | 238.5 | 2.50× faster |
| equal | 3 elements | 435.8 | 174.4 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,750.0 | 4,700.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: abs | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,830.0 | 1,130.0 | 2.50× faster |
| diagonal | 1 × 3 | 702.0 | 280.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 10,600.0 | 2.51× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,020.0 | 1,600.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 10,600.0 | 2.52× faster |
| round.decimals | 3 elements | 2,724.5 | 1,077.5 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| logical and | 3 elements | 444.2 | 175.5 | 2.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,165.0 | 460.0 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| not equal | 3 elements | 456.3 | 180.1 | 2.53× faster |
| reshape | 1,024 elements | 744.0 | 293.5 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 7,400.0 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| integer not equal | 1,024 elements, int64 | 794.4 | 311.3 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,900.0 | 10,500.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| transpose | 16 × 64 | 426.5 | 165.5 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 595.0 | 230.0 | 2.59× faster |
| arccos | 3 elements | 410.2 | 158.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| operator.right shift | 3 elements | 468.3 | 180.8 | 2.59× faster |
| operator.left shift | 3 elements | 466.5 | 180.1 | 2.59× faster |
| Output reuse: positive | 8 × 3, float64 | 415.0 | 160.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,850.0 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 4,700.0 | 2.60× faster |
| Array method: flatten | 1,024 elements | 532.4 | 205.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| Arguments: searchsorted right | 512 elements | 1,070.0 | 410.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| concatenate | 3 elements | 774.5 | 296.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,650.0 | 7,500.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 2,900.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,850.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| interp.unordered | 1,024 elements | 38,842.5 | 14,789.5 | 2.63× faster |
| logical xor | 1,024 elements | 2,139.2 | 813.9 | 2.63× faster |
| operator.floordiv | 3 elements | 480.8 | 182.9 | 2.63× faster |
| cos | 3 elements | 398.7 | 151.6 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,050.0 | 9,900.0 | 2.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,185.0 | 450.0 | 2.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 870.8 | 330.4 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,100.0 | 9,900.0 | 2.64× faster |
| nanmax | 1,024 elements, finite/NaN | 3,366.0 | 1,275.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,000.0 | 9,850.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,300.0 | 9,200.0 | 2.64× faster |
| atleast 1d | 1,024 elements | 285.5 | 108.0 | 2.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,190.0 | 450.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| integer positive | 3 elements, int64 | 412.3 | 155.6 | 2.65× faster |
| Output reuse: greater | 512 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| operator.matmul | 1,024 elements | 1,114.5 | 420.5 | 2.65× faster |
| sin | 3 elements | 398.6 | 150.2 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,450.0 | 7,700.0 | 2.66× faster |
| integer operator.greater | 1,024 elements, int64 | 872.0 | 328.2 | 2.66× faster |
| maximum | 3 elements | 454.5 | 171.0 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 450.5 | 169.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 900.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,000.0 | 4,500.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| shape | 1,024 elements | 244.0 | 91.5 | 2.67× faster |
| operator.divmod | 3 elements | 1,177.9 | 441.5 | 2.67× faster |
| nanmin | 1,024 elements, finite/NaN | 3,496.5 | 1,308.0 | 2.67× faster |
| minimum | 3 elements | 454.7 | 169.8 | 2.68× faster |
| atleast 1d | 3 elements | 288.0 | 107.5 | 2.68× faster |
| integer operator.add | 3 elements, int64 | 500.9 | 186.6 | 2.68× faster |
| invert | 3 elements | 396.6 | 147.3 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,800.0 | 2.69× faster |
| integer operator.multiply | 3 elements, int64 | 505.9 | 187.7 | 2.70× faster |
| shape | 3 elements | 244.0 | 90.5 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,350.0 | 6,800.0 | 2.70× faster |
| logical not | 3 elements | 406.0 | 150.3 | 2.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,250.0 | 3,050.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 7,050.0 | 2.71× faster |
| result type | 3 elements | 217.4 | 80.2 | 2.71× faster |
| linspace: dtype=float64 | 512 samples | 6,485.0 | 2,390.0 | 2.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 890.3 | 328.1 | 2.71× faster |
| Array method: copy | 1,024 elements | 550.8 | 202.9 | 2.71× faster |
| bitwise invert | 3 elements | 399.6 | 147.2 | 2.71× faster |
| integer minimum | 3 elements, int64 | 481.4 | 177.2 | 2.72× faster |
| integer divmod | 3 elements, int64 | 1,174.7 | 432.2 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| positive | 3 elements | 402.6 | 147.6 | 2.73× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| integer operator.negative | 1,024 elements, int64 | 717.2 | 262.6 | 2.73× faster |
| result type | 1,024 elements | 219.4 | 80.2 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 426.0 | 155.5 | 2.74× faster |
| Output reuse: argmin | 8 × 3, float64 | 960.0 | 350.0 | 2.74× faster |
| atleast 2d | 1,024 elements | 525.5 | 191.5 | 2.74× faster |
| atleast 2d | 3 elements | 527.0 | 192.0 | 2.74× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,950.0 | 710.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| squared distance | 1,024 elements | 1,880.1 | 683.6 | 2.75× faster |
| sign | 3 elements | 405.7 | 147.2 | 2.76× faster |
| Arguments: interp period | 512 elements | 20,820.0 | 7,550.0 | 2.76× faster |
| diagonal | 32 × 32 | 745.5 | 270.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| integer maximum | 3 elements, int64 | 463.6 | 167.7 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: argmax | 8 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: add | 8 × 3, float64 | 695.0 | 250.0 | 2.78× faster |
| integer operator.power | 3 elements, int64 | 474.3 | 170.6 | 2.78× faster |
| bitwise not | 1,024 elements | 1,027.1 | 368.3 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: equal | 512 × 3, float64 | 1,020.0 | 365.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 491.6 | 175.9 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| integer absolute | 3 elements, int64 | 412.5 | 147.3 | 2.80× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| invert | 1,024 elements | 1,046.3 | 371.2 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 1,950.0 | 2.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 485.9 | 172.2 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,050.0 | 2.83× faster |
| column stack | 1,024 elements | 4,207.5 | 1,487.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| operator.xor | 3 elements | 466.1 | 164.1 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 2,000.0 | 2.85× faster |
| unravel index | 3 elements | 919.5 | 322.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,660.0 | 930.0 | 2.86× faster |
| reshape | 3 elements | 785.0 | 274.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,750.0 | 2,000.0 | 2.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: invert | 512 × 3, int64 | 1,150.0 | 400.0 | 2.88× faster |
| bitwise invert | 1,024 elements | 1,068.6 | 371.1 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 1,900.0 | 2.89× faster |
| Array method: prod | 3 elements | 701.5 | 242.0 | 2.90× faster |
| linspace: dtype=int64 | 512 samples | 8,180.0 | 2,810.0 | 2.91× faster |
| linspace: retstep=True | 512 samples | 6,055.0 | 2,080.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,150.0 | 5,200.0 | 2.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,020.0 | 350.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: less | 512 × 3, float64 | 1,050.0 | 360.0 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 817.0 | 279.7 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,300.0 | 5,550.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 482.3 | 163.9 | 2.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,650.0 | 560.0 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| indices | 32 × 32 | 3,967.0 | 1,345.5 | 2.95× faster |
| integer operator.bitwise and | 3 elements, int64 | 518.5 | 175.7 | 2.95× faster |
| random.rand | 1,024 elements | 7,210.0 | 2,437.0 | 2.96× faster |
| fliplr | 1,024 elements | 407.0 | 137.5 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 2,080.0 | 700.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 360.0 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 465.6 | 156.6 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 468.2 | 156.8 | 2.99× faster |
| where | 1,024 elements | 2,112.3 | 706.0 | 2.99× faster |
| linspace: dtype=bool | 512 samples | 7,755.0 | 2,590.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 469.5 | 156.5 | 3.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 470.6 | 156.8 | 3.00× faster |
| integer operator.equal | 3 elements, int64 | 474.0 | 157.3 | 3.01× faster |
| sqrt | 3 elements | 364.0 | 120.7 | 3.02× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,620.0 | 1,200.0 | 3.02× faster |
| bincount | 1,024 elements | 1,518.0 | 503.0 | 3.02× faster |
| empty like | 1,024 elements | 471.0 | 156.0 | 3.02× faster |
| integer operator.equal | 1,024 elements, int64 | 840.1 | 278.2 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,100.0 | 3.02× faster |
| fliplr | 3 elements | 408.5 | 135.0 | 3.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,850.0 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,850.0 | 3.03× faster |
| absolute | 3 elements | 411.5 | 135.7 | 3.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,220.0 | 1,390.0 | 3.04× faster |
| integer operator.invert | 1,024 elements, int64 | 1,050.7 | 345.9 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 1,200.0 | 3.04× faster |
| diag | 3 elements | 1,161.0 | 381.5 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| abs | 3 elements | 413.6 | 135.1 | 3.06× faster |
| integer subtract | 1,024 elements, int64 | 1,165.0 | 379.8 | 3.07× faster |
| 2D vector absolute value | pre-existing rows | 394.4 | 128.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 5,200.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,400.0 | 3.08× faster |
| 3D vector absolute value | pre-existing rows | 398.4 | 129.1 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| copy | 1,024 elements | 884.0 | 286.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 573.0 | 185.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,450.0 | 3.10× faster |
| negative | 3 elements | 415.0 | 133.5 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 225.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,365.0 | 760.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| squeeze | 1 × 3 | 403.0 | 128.5 | 3.14× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,240.0 | 4,540.0 | 3.14× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,650.0 | 2,120.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 573.5 | 182.0 | 3.15× faster |
| array equiv | 3 elements | 1,982.5 | 629.0 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,431.3 | 453.2 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,330.0 | 1,050.0 | 3.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,475.0 | 780.0 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| integer operator.positive | 3 elements, int64 | 404.5 | 127.3 | 3.18× faster |
| Arguments: index range | 512 × 3, float64 | 29,420.0 | 9,240.0 | 3.18× faster |
| take | 3 elements | 1,001.5 | 314.5 | 3.18× faster |
| divmod | 1,024 elements | 13,725.5 | 4,307.5 | 3.19× faster |
| bool | scalar 1,024 | 279.5 | 87.5 | 3.19× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 460.0 | 3.20× faster |
| bitwise xor | 1,024 elements | 1,068.3 | 334.2 | 3.20× faster |
| concatenate | 1,024 elements | 1,529.5 | 478.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 1,700.0 | 3.21× faster |
| arange | 3 elements | 442.8 | 138.1 | 3.21× faster |
| argmin | 1,024 elements | 1,380.5 | 430.5 | 3.21× faster |
| bitwise and | 1,024 elements | 1,074.7 | 334.4 | 3.21× faster |
| integer operator.invert | 3 elements, int64 | 404.7 | 125.7 | 3.22× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 4,700.0 | 3.22× faster |
| take | 1,024 elements | 4,502.0 | 1,396.5 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 412.7 | 128.0 | 3.22× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,290.0 | 710.0 | 3.23× faster |
| bool | scalar 3 | 279.0 | 86.5 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,500.0 | 1,700.0 | 3.24× faster |
| array equal | 3 elements | 1,514.5 | 467.0 | 3.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D vector unary plus | pre-existing rows | 415.3 | 127.7 | 3.25× faster |
| integer operator.negative | 3 elements, int64 | 413.6 | 126.9 | 3.26× faster |
| Arguments: fromiter count | 512 Python integers | 8,550.0 | 2,620.0 | 3.26× faster |
| bitwise or | 1,024 elements | 1,080.5 | 330.4 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,835.5 | 561.0 | 3.27× faster |
| diag | 32 elements | 1,598.5 | 488.5 | 3.27× faster |
| unique: return counts | 512 elements | 13,715.0 | 4,190.0 | 3.27× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,045.0 | 930.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,600.0 | 3.28× faster |
| operator.divmod | 1,024 elements | 9,078.4 | 2,764.8 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,300.0 | 700.0 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 918.7 | 279.3 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 915.9 | 277.8 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,500.0 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 2,000.0 | 3.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 360.0 | 3.31× faster |
| random.rand | 3 elements | 679.5 | 205.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,950.0 | 3.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,150.0 | 650.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 1,400.0 | 3.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 1,400.0 | 3.32× faster |
| count nonzero | 1,024 elements | 1,063.0 | 319.5 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,370.0 | 710.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 550.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,700.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,900.0 | 2,050.0 | 3.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,030.0 | 900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,800.0 | 3.37× faster |
| integer less equal | 3 elements, int64 | 594.3 | 176.1 | 3.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| integer operator.absolute | 3 elements, int64 | 405.4 | 120.0 | 3.38× faster |
| linspace: endpoint=False | 512 samples | 5,170.0 | 1,530.0 | 3.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| isclose | 1,024 elements | 20,031.5 | 5,913.5 | 3.39× faster |
| sort | 3 elements, non-monotonic | 1,057.5 | 311.5 | 3.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Array method: min | 3 elements | 705.7 | 207.2 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 4,100.0 | 3.41× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 964.7 | 282.4 | 3.42× faster |
| eye | 32 × 32 | 1,587.0 | 464.5 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| around.decimals | 1,024 elements | 4,309.5 | 1,261.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,550.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,715.0 | 500.0 | 3.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,830.0 | 825.0 | 3.43× faster |
| column stack | 3 elements | 2,193.0 | 637.5 | 3.44× faster |
| integer divmod | 1,024 elements, int64 | 9,760.7 | 2,836.1 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 2,240.0 | 650.0 | 3.45× faster |
| round.decimals | 1,024 elements | 4,240.5 | 1,230.0 | 3.45× faster |
| vecdot | 1,024 elements | 1,040.0 | 301.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 725.0 | 210.0 | 3.45× faster |
| integer add | 1,024 elements, int64 | 1,095.9 | 317.3 | 3.45× faster |
| Array method: sum | 1,024 elements | 952.7 | 275.8 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 947.2 | 273.9 | 3.46× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.5 | 107.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,505.0 | 2,740.0 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,800.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,600.0 | 460.0 | 3.48× faster |
| Array method: max | 3 elements | 726.1 | 208.5 | 3.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,590.0 | 740.0 | 3.50× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 280.0 | 3.50× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,151.3 | 328.8 | 3.50× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,381.5 | 393.9 | 3.51× faster |
| vstack | 3 elements | 2,432.0 | 690.5 | 3.52× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| moveaxis | 1 × 3 | 2,402.0 | 681.5 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,000.0 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 892.9 | 253.1 | 3.53× faster |
| integer floor divide | 1,024 elements, int64 | 8,232.0 | 2,331.4 | 3.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,500.0 | 3.53× faster |
| diff | 3 elements | 2,007.0 | 568.0 | 3.53× faster |
| random.uniform | 1,024 elements | 9,447.5 | 2,667.5 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 4,000.0 | 3.55× faster |
| moveaxis | 16 × 64 | 2,424.0 | 682.5 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,900.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,240.0 | 630.0 | 3.56× faster |
| Array method: all | 1,024 elements | 2,505.7 | 703.9 | 3.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.0 | 1,500.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 7,930.3 | 2,214.8 | 3.58× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,184.2 | 330.6 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,600.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 926.0 | 258.4 | 3.58× faster |
| fromiter | 1,024 elements | 18,080.5 | 5,045.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,900.0 | 3.59× faster |
| integer multiply | 1,024 elements, int64 | 1,161.9 | 323.2 | 3.59× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,000.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Arguments: searchsorted right | 8 elements | 1,010.0 | 280.0 | 3.61× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,123.0 | 9,158.7 | 3.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,560.0 | 1,260.0 | 3.62× faster |
| distance | 1,024 elements | 2,700.2 | 745.4 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 956.1 | 263.9 | 3.62× faster |
| flatnonzero | 3 elements | 1,114.5 | 307.5 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| vstack | 1,024 elements | 3,473.0 | 957.0 | 3.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,270.0 | 625.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 945.1 | 260.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 947.7 | 259.7 | 3.65× faster |
| ix  | 1,024 elements | 2,116.4 | 579.1 | 3.65× faster |
| trace | 32 × 32 | 1,264.0 | 345.5 | 3.66× faster |
| ptp | 1,024 elements | 3,000.0 | 820.0 | 3.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 450.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,640.0 | 720.0 | 3.67× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 430.0 | 3.67× faster |
| allclose | 1,024 elements | 22,318.5 | 6,070.0 | 3.68× faster |
| cumsum | 1,024 elements | 4,342.5 | 1,180.5 | 3.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| intp | scalar 1,024 | 313.5 | 85.0 | 3.69× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| rollaxis | 1 × 3 | 733.0 | 198.5 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 32,695.0 | 8,840.5 | 3.70× faster |
| intp | scalar 3 | 311.0 | 84.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 955.3 | 257.9 | 3.70× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,705.0 | 460.0 | 3.71× faster |
| int64 | scalar 1,024 | 322.5 | 87.0 | 3.71× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 310.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: round | 512 × 3, float64 | 1,600.0 | 430.0 | 3.72× faster |
| array equiv | 1,024 elements | 2,916.5 | 783.0 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 982.8 | 263.7 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 3,300.0 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 921.4 | 247.2 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 989.1 | 265.2 | 3.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.0 | 975.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 986.1 | 264.0 | 3.74× faster |
| 3D vector negation | pre-existing rows | 425.5 | 113.9 | 3.74× faster |
| 2D vector negation | pre-existing rows | 423.8 | 113.4 | 3.74× faster |
| 3D vector addition | indexed row, tuple as left operand | 981.7 | 262.6 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 972.5 | 259.9 | 3.74× faster |
| broadcast arrays | 1,024 elements | 1,314.5 | 351.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,000.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,210.0 | 3.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.0 | 940.0 | 3.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 210.0 | 3.76× faster |
| Array method: any | 3 elements | 1,471.5 | 390.5 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| amin | 1,024 elements | 1,591.0 | 421.7 | 3.77× faster |
| Output reuse: stack | 8 × 3, float64 | 2,660.0 | 705.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 4,000.0 | 3.77× faster |
| broadcast arrays | 3 elements | 1,308.5 | 346.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| int64 | scalar 3 | 327.0 | 86.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| arange | 1,024 elements | 775.6 | 204.8 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| ix  | 3 elements | 2,144.3 | 564.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,850.0 | 1,800.0 | 3.81× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 210.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,250.0 | 1,900.0 | 3.82× faster |
| stack | 1,024 elements | 3,157.1 | 825.9 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,570.0 | 410.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,150.0 | 3,950.0 | 3.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,565.0 | 1,190.0 | 3.84× faster |
| operator.xor | 1,024 elements | 1,215.5 | 316.0 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,740.0 | 3,310.0 | 3.85× faster |
| array equal | 1,024 elements | 2,491.5 | 646.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 210.0 | 3.86× faster |
| unique: return index | 512 elements | 16,550.0 | 4,290.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 1,900.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,350.0 | 1,900.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,650.0 | 1,200.0 | 3.88× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,590.0 | 410.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,350.0 | 3.88× faster |
| eye | 2 × 2 | 1,348.0 | 346.0 | 3.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 210.0 | 3.90× faster |
| rollaxis | 16 × 64 | 734.5 | 188.0 | 3.91× faster |
| amax | 1,024 elements | 1,582.7 | 404.7 | 3.91× faster |
| identity | 2 × 2 | 1,590.0 | 406.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,450.0 | 1,900.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,200.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,550.0 | 3,200.0 | 3.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,610.0 | 410.0 | 3.93× faster |
| divmod | 3 elements | 1,191.3 | 303.3 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 750.0 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,510.0 | 1,400.0 | 3.94× faster |
| clip | 1,024 elements | 2,803.8 | 712.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| positive | 1,024 elements | 847.1 | 214.8 | 3.94× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,460.0 | 370.0 | 3.95× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,210.0 | 305.0 | 3.97× faster |
| Array protocol: iter | 3 int64 elements | 616.4 | 155.3 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,500.0 | 3.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 360.0 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,660.0 | 2,430.0 | 3.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,790.0 | 1,700.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 650.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,750.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,480.0 | 370.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,050.0 | 3,500.0 | 4.01× faster |
| expand dims | 1,024 elements | 1,439.5 | 358.0 | 4.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 5,805.0 | 1,440.0 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,550.0 | 4,100.0 | 4.04× faster |
| ravel multi index | 3 elements | 1,095.0 | 271.0 | 4.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| Output reuse: sum | 512 × 3, float64 | 7,785.0 | 1,910.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| integer operator.add | 1,024 elements, int64 | 1,212.8 | 296.6 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,267.0 | 308.7 | 4.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| trace | 1 × 3 | 1,292.5 | 314.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| Array protocol: contains | 1,024 int64 elements | 2,277.8 | 552.3 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 315.0 | 4.13× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,335.0 | 2,500.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 850.0 | 205.0 | 4.15× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,535.0 | 370.0 | 4.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| cross | 1,024 × 3 | 26,544.5 | 6,381.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,750.0 | 900.0 | 4.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,815.0 | 1,150.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| full | 3 elements | 766.5 | 183.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 731.5 | 174.4 | 4.19× faster |
| 2D vector addition | existing row, tuple as right operand | 733.6 | 174.5 | 4.20× faster |
| copysign | 1,024 elements | 2,871.5 | 677.5 | 4.24× faster |
| diff | 1,024 elements | 2,981.5 | 703.0 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,315.0 | 310.0 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,130.0 | 500.0 | 4.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,050.0 | 5,400.0 | 4.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,200.0 | 4.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 550.0 | 4.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 919.8 | 215.2 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 2,900.0 | 4.28× faster |
| 3D vector subtraction | existing row, tuple as right operand | 771.8 | 180.2 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 753.4 | 175.0 | 4.31× faster |
| searchsorted | 1,024 elements | 15,678.0 | 3,641.5 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 769.1 | 178.5 | 4.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,810.0 | 1,580.0 | 4.31× faster |
| meshgrid | two 32-element vectors | 13,468.5 | 3,124.0 | 4.31× faster |
| expand dims | 3 elements | 1,465.0 | 339.0 | 4.32× faster |
| 3D vector addition | existing row, tuple as right operand | 768.7 | 177.7 | 4.33× faster |
| full like | 3 elements | 1,052.5 | 243.0 | 4.33× faster |
| isneginf | 1,024 elements | 2,772.5 | 640.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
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
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,000.0 | 5,300.0 | 4.34× faster |
| integer positive | 1,024 elements, int64 | 902.3 | 207.4 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 764.7 | 174.9 | 4.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 3,200.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 755.8 | 172.6 | 4.38× faster |
| around | 1,024 elements | 1,669.5 | 381.0 | 4.38× faster |
| Arguments: take clip | 512 × 3, float64 | 6,050.0 | 1,380.0 | 4.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,360.0 | 310.0 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 3,350.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,335.0 | 2,120.0 | 4.40× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,720.0 | 390.0 | 4.41× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,770.0 | 1,760.0 | 4.41× faster |
| identity | 32 × 32 | 2,205.5 | 499.5 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 748.5 | 169.5 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 729.0 | 164.4 | 4.43× faster |
| 3D vector addition | existing row, tuple as left operand | 781.4 | 176.2 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,400.0 | 4.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,600.0 | 360.0 | 4.44× faster |
| broadcast to | 3 elements | 2,284.0 | 513.5 | 4.45× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.0 | 310.0 | 4.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,150.0 | 3,400.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,850.0 | 4.47× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,050.0 | 4,700.0 | 4.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,540.0 | 1,680.0 | 4.49× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,920.0 | 650.0 | 4.49× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,190.0 | 710.0 | 4.49× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 778.7 | 173.2 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 786.8 | 174.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,450.0 | 4.52× faster |
| 3D vector subtraction | existing row, tuple as left operand | 820.3 | 181.2 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,320.0 | 1,390.0 | 4.55× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,160.0 | 475.0 | 4.55× faster |
| broadcast to | 1,024 elements | 2,397.5 | 526.5 | 4.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 5,000.0 | 4.56× faster |
| interp | 3 elements | 1,019.0 | 223.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 2,700.0 | 4.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,500.0 | 4.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 811.0 | 176.3 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,800.0 | 4.61× faster |
| stack | 3 elements | 2,364.0 | 512.3 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| integer divide | 3 elements, int64 | 994.3 | 215.4 | 4.62× faster |
| interp.unordered | 3 elements | 991.0 | 214.5 | 4.62× faster |
| degrees | 1,024 elements | 2,083.6 | 450.8 | 4.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,850.0 | 400.0 | 4.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 4,900.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,600.0 | 4.65× faster |
| rad2deg | 1,024 elements | 2,087.5 | 448.2 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 900.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,550.0 | 4,400.0 | 4.67× faster |
| integer true divide | 3 elements, int64 | 1,006.5 | 215.5 | 4.67× faster |
| full like | 1,024 elements | 1,371.5 | 293.5 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 4,600.0 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 4,500.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 1,700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,550.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| prod | 1,024 elements | 2,557.0 | 541.5 | 4.72× faster |
| integer operator.positive | 1,024 elements, int64 | 913.5 | 193.2 | 4.73× faster |
| broadcast shapes | 1,024 elements | 1,383.0 | 292.0 | 4.74× faster |
| broadcast shapes | 3 elements | 1,385.5 | 292.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,300.0 | 4,900.0 | 4.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 600.0 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.1 | 169.4 | 4.77× faster |
| vecdot | 3 elements | 895.0 | 187.5 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,400.0 | 4.80× faster |
| determinant | 32 × 32 | 11,090.5 | 2,307.3 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,250.0 | 1,300.0 | 4.81× faster |
| round | 1,024 elements | 1,669.1 | 346.4 | 4.82× faster |
| full | 1,024 elements | 1,116.0 | 231.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,400.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,400.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| repeat | 3 elements | 995.5 | 205.5 | 4.84× faster |
| all | 1,024 elements | 3,447.9 | 710.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| hstack | 1,024 elements | 2,349.4 | 482.1 | 4.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,400.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 550.0 | 4.91× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,440.0 | 700.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,200.0 | 4,300.0 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,400.0 | 4.93× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,850.0 | 2,200.0 | 4.93× faster |
| flatnonzero | 1,024 elements | 5,116.0 | 1,033.0 | 4.95× faster |
| isposinf | 1,024 elements | 3,338.5 | 673.5 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,225.0 | 650.0 | 4.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,530.0 | 710.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| linalg.det | 32 × 32 | 11,609.0 | 2,321.5 | 5.00× faster |
| searchsorted | 3 elements | 1,058.0 | 211.5 | 5.00× faster |
| Output reuse: std | 512 × 3, float64 | 28,820.0 | 5,750.0 | 5.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,955.0 | 390.0 | 5.01× faster |
| Output reuse: var | 512 × 3, float64 | 27,285.0 | 5,440.0 | 5.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,600.0 | 4,100.0 | 5.02× faster |
| nonzero | 1,024 elements | 4,738.0 | 941.0 | 5.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 850.0 | 5.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,800.0 | 5.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,850.0 | 4,700.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| outer | 1,024 elements | 17,233.0 | 3,392.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,130.0 | 220.0 | 5.14× faster |
| Arguments: unique equal nan | 512 elements | 13,490.0 | 2,620.0 | 5.15× faster |
| where | 3 elements | 912.3 | 177.1 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,375.0 | 1,430.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,400.0 | 5.19× faster |
| matmul | 3 elements | 973.6 | 187.6 | 5.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,080.0 | 5,600.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| argmax | 3 elements | 1,016.0 | 195.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 650.0 | 5.23× faster |
| repeat | 1,024 elements | 6,941.5 | 1,325.0 | 5.24× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,070.0 | 1,730.0 | 5.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,020.0 | 5,340.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: radians | 512 × 3, float64 | 2,600.0 | 490.0 | 5.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,905.0 | 1,300.0 | 5.31× faster |
| Array protocol: repr | 1,024 int64 elements | 33,517.0 | 6,289.3 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,770.0 | 4,080.0 | 5.34× faster |
| Output reuse: round | 8 × 3, float64 | 1,070.0 | 200.0 | 5.35× faster |
| Output reuse: stack | 512 × 3, float64 | 7,355.0 | 1,370.0 | 5.37× faster |
| fabs | 1,024 elements | 2,730.5 | 508.0 | 5.38× faster |
| hypot | 1,024 elements | 5,328.5 | 991.2 | 5.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 2,100.0 | 5.38× faster |
| Arguments: std correction | 512 × 3, float64 | 28,895.0 | 5,365.0 | 5.39× faster |
| integer operator.true divide | 3 elements, int64 | 1,048.0 | 194.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| Array method: mean | 1,024 elements | 2,770.5 | 513.0 | 5.40× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,905.0 | 5,160.0 | 5.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,950.0 | 1,100.0 | 5.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,200.0 | 1,700.0 | 5.41× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,750.0 | 5.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,100.0 | 5,370.0 | 5.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,800.0 | 5.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,530.0 | 830.0 | 5.46× faster |
| operator.right shift | 1,024 elements | 1,974.2 | 361.4 | 5.46× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,950.0 | 540.0 | 5.46× faster |
| Arguments: var correction | 512 × 3, float64 | 27,780.0 | 5,070.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,700.0 | 5.53× faster |
| interp | 1,024 elements | 7,906.0 | 1,428.0 | 5.54× faster |
| right shift | 1,024 elements | 2,145.7 | 386.3 | 5.55× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,500.0 | 450.0 | 5.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,445.0 | 800.0 | 5.56× faster |
| meshgrid | two 3-element vectors | 11,772.0 | 2,104.5 | 5.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,580.0 | 640.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| array | 1,024 elements | 36,066.5 | 6,429.1 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,260.5 | 224.5 | 5.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,800.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| random.randint | 1,024 elements | 12,642.5 | 2,228.5 | 5.67× faster |
| Output reuse: mean | 512 × 3, float64 | 10,815.0 | 1,900.0 | 5.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 1,700.0 | 5.71× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,150.0 | 2,300.0 | 5.72× faster |
| argmin | 3 elements | 1,127.0 | 197.0 | 5.72× faster |
| std | 1,024 elements | 12,409.5 | 2,161.5 | 5.74× faster |
| integer operator.matmul | 3 elements, int64 | 951.2 | 164.8 | 5.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| around | 3 elements | 1,146.5 | 198.0 | 5.79× faster |
| left shift | 1,024 elements | 1,634.0 | 282.1 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 2,800.0 | 5.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 2,800.0 | 5.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| sum | 1,024 elements | 1,742.8 | 298.5 | 5.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,750.0 | 3,040.0 | 5.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,965.0 | 850.0 | 5.84× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| Array method: sum | 3 elements | 667.5 | 113.8 | 5.87× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 380.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,600.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 1,600.0 | 5.88× faster |
| array split | 1,024 elements | 6,981.5 | 1,186.0 | 5.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,800.0 | 5.89× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 3,000.0 | 5.90× faster |
| split | 1,024 elements | 7,552.5 | 1,272.0 | 5.94× faster |
| array split | 3 elements | 5,942.0 | 993.0 | 5.98× faster |
| 2D vector cross product | pre-existing rows | 473.1 | 79.0 | 5.99× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,385.0 | 12,420.0 | 5.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,150.0 | 3,190.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,285.0 | 380.0 | 6.01× faster |
| split | 3 elements | 6,728.5 | 1,111.5 | 6.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,400.0 | 1,700.0 | 6.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,060.0 | 990.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,250.0 | 1,500.0 | 6.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,830.0 | 2,080.0 | 6.17× faster |
| Output reuse: prod | 8 × 3, float64 | 1,790.0 | 290.0 | 6.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,055.0 | 12,155.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,511.0 | 3,453.5 | 6.23× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 210.0 | 6.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,650.0 | 1,060.0 | 6.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,100.0 | 10,695.0 | 6.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,500.0 | 3,900.0 | 6.28× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,850.0 | 930.0 | 6.29× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,600.0 | 730.0 | 6.30× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 195.0 | 6.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,900.0 | 6.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,158.0 | 4,120.0 | 6.35× faster |
| Array method: all | 3 elements | 1,301.7 | 204.2 | 6.37× faster |
| operator.matmul | 3 elements | 959.0 | 150.0 | 6.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,550.0 | 2,900.0 | 6.40× faster |
| operator.left shift | 1,024 elements | 1,656.8 | 257.8 | 6.43× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,550.0 | 240.0 | 6.46× faster |
| deg2rad | 1,024 elements | 2,076.1 | 319.5 | 6.50× faster |
| inner | 3 elements | 956.5 | 145.5 | 6.57× faster |
| Array method: mean | 3 elements | 2,369.0 | 360.0 | 6.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 500.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,600.0 | 1,000.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,439.4 | 1,124.2 | 6.62× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,980.0 | 450.0 | 6.62× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,980.0 | 450.0 | 6.62× faster |
| Output reuse: sum | 8 × 3, float64 | 1,990.0 | 300.0 | 6.63× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,010.0 | 900.0 | 6.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,820.0 | 870.0 | 6.69× faster |
| radians | 1,024 elements | 2,062.6 | 307.6 | 6.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,895.0 | 730.0 | 6.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 3,100.0 | 6.71× faster |
| ravel multi index | 1,024 elements | 6,260.0 | 931.5 | 6.72× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,040.0 | 10,565.0 | 6.72× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,520.0 | 820.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,120.0 | 1,200.0 | 6.77× faster |
| Output reuse: prod | 512 × 3, float64 | 6,875.0 | 1,015.0 | 6.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,100.0 | 4,000.0 | 6.78× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,800.0 | 6.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,255.0 | 2,830.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 2,800.0 | 6.82× faster |
| nansum | 1,024 elements, finite/NaN | 10,162.0 | 1,488.5 | 6.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,435.0 | 500.0 | 6.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,750.0 | 400.0 | 6.88× faster |
| ones | 1,024 elements | 1,292.4 | 187.6 | 6.89× faster |
| zeros like: dtype=int | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| ones like | 3 elements | 1,181.5 | 171.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 32,335.0 | 4,660.0 | 6.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,830.0 | 550.0 | 6.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,250.0 | 610.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Array method: any | 1,024 elements | 2,668.0 | 380.5 | 7.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,840.0 | 405.0 | 7.01× faster |
| prod | 3 elements | 1,384.5 | 197.0 | 7.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,470.0 | 350.0 | 7.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,300.0 | 3,000.0 | 7.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| Output reuse: take | 8 × 3, float64 | 1,640.0 | 230.0 | 7.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,080.0 | 830.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,420.0 | 42,495.0 | 7.38× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,200.0 | 4,630.0 | 7.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,430.0 | 1,000.0 | 7.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,900.0 | 7.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,965.0 | 660.0 | 7.52× faster |
| round | 3 elements | 1,133.6 | 150.5 | 7.53× faster |
| sin | 1,024 elements | 4,300.7 | 569.5 | 7.55× faster |
| ones like | 1,024 elements | 1,661.5 | 220.0 | 7.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,740.0 | 230.0 | 7.57× faster |
| cos | 1,024 elements | 4,353.9 | 573.3 | 7.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,300.0 | 7.61× faster |
| Output reuse: any | 8 × 3, float64 | 2,065.0 | 270.0 | 7.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,940.0 | 250.0 | 7.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,915.0 | 630.0 | 7.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,300.0 | 7.82× faster |
| zeros like | 1,024 elements | 1,470.0 | 187.8 | 7.83× faster |
| indices | 2 × 2 | 2,681.0 | 342.5 | 7.83× faster |
| Output reuse: all | 8 × 3, float64 | 2,130.0 | 270.0 | 7.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,735.0 | 600.0 | 7.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,060.0 | 260.0 | 7.92× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,300.0 | 7.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,950.0 | 2,000.0 | 7.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,120.0 | 640.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,000.0 | 250.0 | 8.00× faster |
| mean | 1,024 elements | 3,221.0 | 401.5 | 8.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| Arguments: interp period | 8 elements | 10,775.0 | 1,335.0 | 8.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,250.0 | 8.12× faster |
| ones | 3 elements | 973.8 | 119.7 | 8.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| cumsum | 3 elements | 1,649.5 | 200.5 | 8.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,930.0 | 230.0 | 8.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,515.0 | 650.0 | 8.48× faster |
| linspace | 1,024 elements | 6,208.5 | 731.7 | 8.49× faster |
| isneginf | 3 elements | 1,572.0 | 185.0 | 8.50× faster |
| hstack | 3 elements | 1,678.1 | 196.9 | 8.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,980.0 | 2,800.0 | 8.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| random.uniform | 3 elements | 2,092.0 | 243.0 | 8.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,445.0 | 400.0 | 8.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| diagflat | 32 elements | 4,921.5 | 567.5 | 8.67× faster |
| dot | 3 elements | 709.5 | 81.7 | 8.68× faster |
| clip | 3 elements | 2,088.1 | 240.3 | 8.69× faster |
| unique: return index | 8 elements | 5,660.0 | 650.0 | 8.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,105.0 | 240.0 | 8.77× faster |
| zeros like | 3 elements | 1,112.5 | 126.7 | 8.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,445.0 | 3,330.0 | 8.84× faster |
| 3D vector dot product | pre-existing rows | 692.1 | 78.0 | 8.87× faster |
| tile | 1,024 elements | 3,283.0 | 369.5 | 8.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,780.0 | 200.0 | 8.90× faster |
| any | 3 elements | 2,204.5 | 247.5 | 8.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,650.0 | 405.0 | 9.01× faster |
| outer | 3 elements | 2,366.5 | 261.0 | 9.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,640.0 | 180.0 | 9.11× faster |
| interp.periodic | 3 elements | 11,548.0 | 1,246.0 | 9.27× faster |
| ptp | 3 elements | 2,451.0 | 264.0 | 9.28× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,580.0 | 600.0 | 9.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 450.0 | 9.33× faster |
| linspace: dtype=int64 | 8 samples | 6,530.0 | 695.0 | 9.40× faster |
| 2D vector dot product | pre-existing rows | 734.7 | 77.5 | 9.48× faster |
| amax | 3 elements | 1,321.4 | 139.2 | 9.49× faster |
| Output reuse: take | 512 × 3, float64 | 5,750.0 | 600.0 | 9.58× faster |
| linspace: dtype=float64 | 8 samples | 5,770.0 | 590.0 | 9.78× faster |
| amin | 3 elements | 1,351.8 | 138.2 | 9.78× faster |
| diagflat | 3 elements | 4,491.5 | 459.0 | 9.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,725.0 | 580.0 | 9.87× faster |
| squared length | 3 elements | 711.6 | 71.2 | 9.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,255.0 | 2,120.0 | 10.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,565.0 | 2,010.0 | 10.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,150.0 | 210.0 | 10.24× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| sum | 3 elements | 1,398.4 | 135.8 | 10.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,565.0 | 540.0 | 10.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,800.0 | 2,500.0 | 10.32× faster |
| Output reuse: all | 512 × 3, float64 | 9,200.0 | 890.0 | 10.34× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 2,500.0 | 10.36× faster |
| 3D vector squared length | pre-existing rows | 758.9 | 72.4 | 10.48× faster |
| tan | 1,024 elements | 6,600.0 | 625.7 | 10.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,890.0 | 1,970.0 | 10.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,400.0 | 2,300.0 | 10.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,775.0 | 635.0 | 10.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,335.0 | 5,350.0 | 10.72× faster |
| arccos | 1,024 elements | 6,704.6 | 619.8 | 10.82× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,920.0 | 5,255.0 | 10.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 5,000.0 | 10.90× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,380.0 | 310.0 | 10.90× faster |
| 2D vector squared length | pre-existing rows | 762.6 | 69.7 | 10.94× faster |
| linspace: dtype=bool | 8 samples | 6,160.0 | 560.0 | 11.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,600.0 | 2,500.0 | 11.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,430.0 | 400.0 | 11.07× faster |
| cumprod | 3 elements | 1,531.7 | 138.0 | 11.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,120.0 | 460.0 | 11.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,645.0 | 5,530.0 | 11.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,360.0 | 390.0 | 11.18× faster |
| isposinf | 3 elements | 2,058.5 | 184.0 | 11.19× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,725.0 | 5,400.0 | 11.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,920.0 | 5,335.0 | 11.42× faster |
| unique: axis=0, return counts | 512 × 2 | 234,925.0 | 20,410.0 | 11.51× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,400.0 | 4,800.0 | 11.54× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,880.0 | 5,215.0 | 11.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,475.0 | 5,240.0 | 11.73× faster |
| nansum | 3 elements, finite/NaN | 4,289.0 | 364.5 | 11.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,785.0 | 5,075.0 | 11.78× faster |
| linspace: retstep=True | 8 samples | 5,185.0 | 440.0 | 11.78× faster |
| mean | 3 elements | 2,769.0 | 231.0 | 11.99× faster |
| nanmin | 3 elements, finite/NaN | 3,022.0 | 252.0 | 11.99× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,670.0 | 220.0 | 12.14× faster |
| linspace: endpoint=False | 8 samples | 4,675.0 | 380.0 | 12.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,250.0 | 1,400.0 | 12.32× faster |
| unique: axis=0, return index | 512 × 2 | 253,120.0 | 20,440.0 | 12.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,865.0 | 310.0 | 12.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,100.0 | 12.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,850.0 | 1,100.0 | 12.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 1,100.0 | 12.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,185.0 | 570.0 | 12.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,400.0 | 12.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 1,000.0 | 12.70× faster |
| tile | 3 elements | 2,697.5 | 212.0 | 12.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,600.0 | 1,800.0 | 13.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,745.0 | 21,130.0 | 13.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,460.0 | 260.0 | 13.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,700.0 | 1,800.0 | 13.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,440.0 | 1,270.0 | 13.73× faster |
| Output reuse: mean | 8 × 3, float64 | 4,275.0 | 310.0 | 13.79× faster |
| random.seed | seed value | 1,445.0 | 103.0 | 14.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,050.0 | 1,000.0 | 14.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,200.0 | 14.08× faster |
| unravel index | 1,024 elements | 15,495.0 | 1,097.0 | 14.12× faster |
| all | 3 elements | 2,079.9 | 145.4 | 14.30× faster |
| distance | 3 elements | 2,022.2 | 140.3 | 14.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,350.0 | 1,200.0 | 14.46× faster |
| linalg.norm | 3 elements | 1,329.3 | 91.6 | 14.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,150.0 | 900.0 | 14.61× faster |
| squared distance | 3 elements | 1,300.6 | 88.5 | 14.70× faster |
| 3D vector length (norm) | pre-existing rows | 1,325.2 | 89.6 | 14.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,570.0 | 1,790.0 | 14.84× faster |
| any | 1,024 elements | 3,665.5 | 246.5 | 14.87× faster |
| roll | 1,024 elements | 8,255.0 | 553.0 | 14.93× faster |
| 2D vector length (norm) | pre-existing rows | 1,318.2 | 88.1 | 14.96× faster |
| 3D vector distance | pre-existing rows | 2,071.6 | 137.0 | 15.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,590.0 | 3,990.0 | 15.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,040.0 | 200.0 | 15.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,110.0 | 4,020.0 | 15.20× faster |
| 3D vector squared distance | pre-existing rows | 1,290.8 | 84.8 | 15.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,250.0 | 1,000.0 | 15.25× faster |
| argwhere | 3 elements | 2,307.3 | 151.2 | 15.26× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,210.0 | 3,980.0 | 15.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,640.0 | 3,915.0 | 15.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 300.0 | 15.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 300.0 | 15.50× faster |
| 2D vector squared distance | pre-existing rows | 1,280.5 | 82.6 | 15.50× faster |
| 2D vector distance | pre-existing rows | 2,119.7 | 134.3 | 15.78× faster |
| random.randint | 3 elements | 4,764.0 | 296.0 | 16.09× faster |
| Output reuse: var | 8 × 3, float64 | 10,485.0 | 650.0 | 16.13× faster |
| roll | 3 elements | 7,424.0 | 456.5 | 16.26× faster |
| Output reuse: any | 512 × 3, float64 | 8,620.0 | 530.0 | 16.26× faster |
| Output reuse: std | 8 × 3, float64 | 10,730.0 | 650.0 | 16.51× faster |
| determinant | 3 × 3 | 3,011.1 | 182.4 | 16.51× faster |
| linalg.det | 3 × 3 | 3,030.0 | 181.6 | 16.69× faster |
| normalize | 3 elements | 2,173.9 | 128.6 | 16.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,320.0 | 310.0 | 17.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,610.0 | 210.0 | 17.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| in-place mod | 1,024 elements | 8,800.0 | 500.0 | 17.60× faster |
| nanmax | 3 elements, finite/NaN | 2,860.0 | 162.5 | 17.60× faster |
| unique | 1,024 elements | 14,667.0 | 832.3 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| 3D vector normalization | pre-existing rows | 2,230.1 | 124.1 | 17.97× faster |
| 2D vector normalization | pre-existing rows | 2,222.7 | 123.4 | 18.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| unique: return counts | 8 elements | 10,230.0 | 550.0 | 18.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 300.0 | 18.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 700.0 | 19.71× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,950.0 | 700.0 | 19.93× faster |
| linspace | 3 elements | 4,911.1 | 245.3 | 20.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,385.0 | 3,690.0 | 20.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,155.0 | 2,830.0 | 20.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,450.0 | 600.0 | 20.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,925.0 | 760.0 | 20.95× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 700.0 | 21.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 700.0 | 21.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,555.0 | 2,590.0 | 21.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,270.0 | 895.0 | 21.53× faster |
| Arguments: unique equal nan | 8 elements | 9,520.0 | 440.0 | 21.64× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,300.0 | 650.0 | 22.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,335.0 | 3,730.0 | 22.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,105.0 | 2,500.0 | 22.44× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,110.0 | 3,430.0 | 22.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 550.0 | 22.73× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,700.0 | 465.0 | 23.01× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,905.0 | 210.0 | 23.36× faster |
| Arguments: unique options | 8 elements | 18,450.0 | 785.0 | 23.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,365.0 | 3,530.0 | 23.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,090.0 | 2,470.0 | 23.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 500.0 | 24.40× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,310.0 | 460.0 | 24.59× faster |
| Array protocol: contains | 3 int64 elements | 1,741.7 | 69.8 | 24.95× faster |
| Arguments: var correction | 8 × 3, float64 | 10,760.0 | 430.0 | 25.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,575.0 | 410.0 | 25.79× faster |
| Arguments: std correction | 8 × 3, float64 | 11,000.0 | 410.0 | 26.83× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,355.0 | 410.0 | 27.70× faster |
| unique | 3 elements | 8,500.0 | 295.5 | 28.76× faster |
| std | 3 elements | 10,416.5 | 309.0 | 33.71× faster |
| isclose | 3 elements | 15,317.5 | 435.0 | 35.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,470.0 | 960.0 | 43.20× faster |
| unique: axis=0, return index | 8 × 2 | 34,200.0 | 680.0 | 50.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,780.0 | 920.0 | 55.20× faster |
| unique: axis=0, return counts | 8 × 2 | 41,025.0 | 670.0 | 61.23× faster |
| allclose | 3 elements | 17,813.5 | 271.0 | 65.73× faster |
| cross | 3 elements | 17,571.5 | 139.8 | 125.69× faster |
| 3D vector cross product | pre-existing rows | 18,738.5 | 131.6 | 142.39× faster |
| Array protocol: repr | 3 int64 elements | 22,317.0 | 105.7 | 211.14× faster |
| coplanar | 4 points | 23,660.0 | 73.5 | 321.90× faster |
| coplanar | 1,024 points | 1,403,687.0 | 2,182.0 | 643.30× faster |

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
