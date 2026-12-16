# nvarray full benchmark (amd64, windows)

**2026-12-16 06:54 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.48× faster** · Average nvarray vs NumPy: **5.56× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 97.5 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 18,225.0 | 19,305.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 90.5 | 94.5 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 25,485.0 | 26,285.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 90.5 | 92.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 94.0 | 95.5 | 1.02× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 11,675.0 | 11,770.0 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Array method: tobytes | 1,024 elements | 251.8 | 249.1 | 1.01× faster |
| Array method: tobytes | 3 elements | 104.0 | 98.3 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,575.0 | 7,120.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| log | 1,024 elements | 5,358.0 | 5,006.0 | 1.07× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,745.0 | 9,050.0 | 1.08× faster |
| Array protocol: len | 3 int64 elements | 57.2 | 53.1 | 1.08× faster |
| log2 | 1,024 elements | 9,595.0 | 8,807.5 | 1.09× faster |
| log1p | 1,024 elements | 7,677.0 | 6,966.5 | 1.10× faster |
| Output reuse: power | 512 × 3, float64 | 28,820.0 | 26,140.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 343.4 | 310.2 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,714.0 | 81,386.5 | 1.11× faster |
| log10 | 1,024 elements | 6,083.5 | 5,453.5 | 1.12× faster |
| Array method: tolist | 3 elements | 139.1 | 123.9 | 1.12× faster |
| Output reuse: exp | 512 × 3, float64 | 8,150.0 | 7,250.0 | 1.12× faster |
| Output reuse: floor | 512 × 3, float64 | 800.0 | 710.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,571.5 | 5,828.5 | 1.13× faster |
| sin out | 512 elements | 2,985.0 | 2,640.0 | 1.13× faster |
| sinh | 1,024 elements | 8,612.0 | 7,567.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,043.5 | 68,270.5 | 1.14× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,200.0 | 8,860.0 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 15,055.0 | 13,060.0 | 1.15× faster |
| arcsin | 1,024 elements | 7,085.5 | 6,132.5 | 1.16× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,100.0 | 7,860.0 | 1.16× faster |
| exp | 1,024 elements | 5,682.5 | 4,906.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,501.0 | 15,033.5 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 165.0 | 140.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 165.0 | 140.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,230.5 | 59,435.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,745.7 | 2,318.8 | 1.18× faster |
| arctan | 1,024 elements | 5,755.0 | 4,807.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 700.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.0 | 175.0 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,630.0 | 9,635.0 | 1.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 10,500.0 | 8,685.0 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,070.0 | 47,118.5 | 1.21× faster |
| Array method: reshape | 1,024 elements | 219.8 | 180.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| arcsinh | 1,024 elements | 19,767.0 | 16,165.0 | 1.22× faster |
| Output reuse: tan | 512 × 3, float64 | 7,065.0 | 5,730.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 250.0 | 202.5 | 1.23× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: transpose | 3 elements | 254.5 | 202.0 | 1.26× faster |
| Output reuse: log | 512 × 3, float64 | 9,180.0 | 7,180.0 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,245.0 | 11,050.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.0 | 128.5 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 5,200.0 | 3,860.0 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,395.0 | 10,680.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 640.0 | 1.36× faster |
| Array method: reshape | 3 elements | 219.8 | 161.6 | 1.36× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,780.0 | 1,300.0 | 1.37× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| divide | 1,024 elements | 1,009.3 | 713.7 | 1.41× faster |
| float64 | scalar 1,024 | 128.0 | 90.5 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| logical not | 1,024 elements | 1,170.5 | 816.8 | 1.43× faster |
| iterable | 3 elements | 125.0 | 86.5 | 1.45× faster |
| minimum | 1,024 elements | 828.1 | 571.2 | 1.45× faster |
| iterable | 1,024 elements | 128.5 | 88.5 | 1.45× faster |
| float64 | scalar 3 | 129.5 | 89.0 | 1.46× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,467.2 | 2,377.3 | 1.46× faster |
| maximum | 1,024 elements | 833.9 | 569.5 | 1.46× faster |
| isnan | 1,024 elements | 654.0 | 439.0 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: sin | 512 × 3, float64 | 5,635.0 | 3,740.0 | 1.51× faster |
| power | 3 elements | 476.7 | 313.8 | 1.52× faster |
| integer maximum | 1,024 elements, int64 | 815.6 | 536.2 | 1.52× faster |
| pow | 3 elements | 478.6 | 314.3 | 1.52× faster |
| sqrt | 1,024 elements | 1,149.1 | 753.6 | 1.52× faster |
| add | 3 elements | 417.2 | 272.1 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 440.0 | 1.57× faster |
| trunc | 1,024 elements | 766.5 | 485.5 | 1.58× faster |
| multiply | 3 elements | 414.7 | 259.6 | 1.60× faster |
| true divide | 1,024 elements | 1,113.6 | 697.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,500.0 | 14,700.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| integer minimum | 1,024 elements, int64 | 861.2 | 537.2 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| remainder | 3 elements | 457.5 | 284.6 | 1.61× faster |
| Array method: ravel | 1,024 elements | 151.4 | 93.9 | 1.61× faster |
| Array method: ravel | 3 elements | 151.6 | 94.0 | 1.61× faster |
| sqrt out | 512 elements | 825.0 | 510.0 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,400.0 | 14,250.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| subtract | 3 elements | 414.4 | 251.6 | 1.65× faster |
| Arguments: bincount weights | 512 elements | 1,270.0 | 770.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,500.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,750.0 | 13,650.0 | 1.67× faster |
| mod | 3 elements | 455.9 | 273.3 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,750.0 | 1.67× faster |
| ceil | 1,024 elements | 725.0 | 432.3 | 1.68× faster |
| floor | 1,024 elements | 765.8 | 449.7 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,100.0 | 1.71× faster |
| fmin | 1,024 elements | 879.0 | 511.5 | 1.72× faster |
| nvarray | 3 elements | 189.9 | 110.5 | 1.72× faster |
| fmax | 1,024 elements | 896.0 | 520.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,078.7 | 623.2 | 1.73× faster |
| fmin.different | 1,024 elements | 853.0 | 489.5 | 1.74× faster |
| zeros | 3 elements | 192.4 | 110.2 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,900.0 | 1.76× faster |
| isfinite | 1,024 elements | 735.5 | 417.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,252.8 | 4,098.5 | 1.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,490.0 | 15,480.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,280.0 | 720.0 | 1.78× faster |
| var | 1,024 elements | 11,538.0 | 6,489.5 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,300.0 | 1.78× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 1,640.0 | 920.0 | 1.78× faster |
| empty | 3 elements | 186.3 | 104.4 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,096.2 | 614.1 | 1.79× faster |
| 3D vector addition | pre-existing rows | 472.4 | 264.4 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,440.0 | 1,365.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D vector addition | pre-existing rows | 467.3 | 260.9 | 1.79× faster |
| Output reuse: expm1 | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| trunc | 3 elements | 406.0 | 226.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 640.0 | 355.0 | 1.80× faster |
| floor divide | 3 elements | 473.5 | 261.9 | 1.81× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 370.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,150.0 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 430.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| true divide | 3 elements | 414.9 | 228.3 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,699.3 | 1,483.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,716.5 | 1,485.2 | 1.83× faster |
| zeros | 1,024 elements | 338.4 | 184.4 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,562.9 | 850.9 | 1.84× faster |
| signbit | 1,024 elements | 667.5 | 363.0 | 1.84× faster |
| interp.periodic | 1,024 elements | 50,261.5 | 27,320.5 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,480.0 | 800.0 | 1.85× faster |
| remainder | 1,024 elements | 14,901.0 | 8,054.4 | 1.85× faster |
| negative | 1,024 elements | 706.5 | 381.5 | 1.85× faster |
| divide | 3 elements | 403.1 | 217.6 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,400.0 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| fabs | 3 elements | 406.0 | 218.5 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,137.2 | 610.5 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,615.1 | 2,469.3 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,050.0 | 2,700.0 | 1.87× faster |
| logical and | 1,024 elements | 1,539.9 | 822.5 | 1.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,265.0 | 15,090.0 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,745.7 | 1,464.5 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| ndim | 3 elements | 205.5 | 109.5 | 1.88× faster |
| ndim | 1,024 elements | 205.5 | 109.5 | 1.88× faster |
| empty like | 3 elements | 322.5 | 171.5 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,400.0 | 5,500.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 12,400.0 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,355.0 | 15,505.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 477.8 | 252.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,854.9 | 2,028.2 | 1.90× faster |
| square | 3 elements | 404.0 | 212.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,605.0 | 3,460.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,400.0 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 477.0 | 249.4 | 1.91× faster |
| absolute | 1,024 elements | 755.3 | 394.9 | 1.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 14,430.0 | 7,540.0 | 1.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,000.0 | 12,535.0 | 1.91× faster |
| mod | 1,024 elements | 14,616.0 | 7,625.7 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,600.0 | 12,300.0 | 1.92× faster |
| Output reuse: log2 | 8 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| abs | 1,024 elements | 759.8 | 394.8 | 1.92× faster |
| size | 3 elements | 245.5 | 127.5 | 1.93× faster |
| in-place floor divide | 1,024 elements | 2,700.0 | 1,400.0 | 1.93× faster |
| var | 3 elements | 9,627.0 | 4,985.5 | 1.93× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: exp | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,450.0 | 5,400.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 38,600.0 | 19,900.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 905.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,700.0 | 5,500.0 | 1.95× faster |
| not equal | 1,024 elements | 702.1 | 360.8 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 2,201.4 | 1,130.0 | 1.95× faster |
| Array method: max | 1,024 elements | 959.6 | 492.4 | 1.95× faster |
| size | 1,024 elements | 248.5 | 127.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 2,205.2 | 1,126.6 | 1.96× faster |
| isscalar | 1,024 elements | 629.5 | 321.5 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 240.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,800.0 | 11,100.0 | 1.96× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,380.0 | 700.0 | 1.97× faster |
| arcsinh | 3 elements | 474.5 | 240.5 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 488.4 | 247.3 | 1.97× faster |
| integer add | 3 elements, int64 | 426.0 | 215.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,950.0 | 11,600.0 | 1.98× faster |
| less equal | 1,024 elements | 714.8 | 361.2 | 1.98× faster |
| nvarray | 1,024 elements | 330.1 | 166.7 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 481.4 | 241.4 | 1.99× faster |
| square | 1,024 elements | 767.0 | 384.5 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| isscalar | 3 elements | 643.0 | 320.5 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,545.0 | 770.0 | 2.01× faster |
| frombuffer.writable | 3 elements | 264.5 | 131.5 | 2.01× faster |
| frombuffer.writable | 1,024 elements | 257.5 | 128.0 | 2.01× faster |
| arcsin | 3 elements | 441.0 | 218.0 | 2.02× faster |
| Output reuse: power | 8 × 3, float64 | 1,255.0 | 620.0 | 2.02× faster |
| integer multiply | 3 elements, int64 | 429.3 | 211.8 | 2.03× faster |
| empty | 1,024 elements | 232.7 | 114.7 | 2.03× faster |
| Array method: min | 1,024 elements | 959.2 | 472.4 | 2.03× faster |
| subtract | 1,024 elements | 818.1 | 402.6 | 2.03× faster |
| Output reuse: arctan | 8 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| sinh | 3 elements | 439.0 | 215.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| multiply | 1,024 elements | 796.0 | 389.1 | 2.05× faster |
| rint | 1,024 elements | 768.5 | 375.5 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 15,180.0 | 7,415.0 | 2.05× faster |
| greater | 1,024 elements | 699.8 | 341.8 | 2.05× faster |
| logical xor | 3 elements | 421.9 | 205.6 | 2.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 2,800.0 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| normalize | 1,024 elements | 3,280.3 | 1,586.9 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,530.0 | 740.0 | 2.07× faster |
| right shift | 3 elements | 425.4 | 205.7 | 2.07× faster |
| fromiter | 3 elements | 656.5 | 317.0 | 2.07× faster |
| in-place power | 1,024 elements | 1,450.0 | 700.0 | 2.07× faster |
| Array method: flatten | 3 elements | 281.7 | 135.9 | 2.07× faster |
| Output reuse: clip | 512 × 3, float64 | 3,220.0 | 1,550.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,900.0 | 2.08× faster |
| log1p | 3 elements | 445.0 | 214.0 | 2.08× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| arctan2 | 1,024 elements | 13,313.0 | 6,394.5 | 2.08× faster |
| argmax | 1,024 elements | 1,244.0 | 597.5 | 2.08× faster |
| radians | 3 elements | 377.9 | 181.3 | 2.08× faster |
| isinf | 1,024 elements | 698.5 | 335.0 | 2.09× faster |
| Output reuse: degrees | 8 × 3, float64 | 490.0 | 235.0 | 2.09× faster |
| expm1 | 3 elements | 442.5 | 212.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 2,354.5 | 1,126.5 | 2.09× faster |
| power | 1,024 elements | 17,606.0 | 8,410.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,900.0 | 9,500.0 | 2.09× faster |
| arctan | 3 elements | 395.5 | 188.5 | 2.10× faster |
| pow | 1,024 elements | 17,583.5 | 8,376.6 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| left shift | 3 elements | 413.1 | 196.5 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.0 | 9,200.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,970.0 | 1,410.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 446.9 | 212.0 | 2.11× faster |
| exp | 3 elements | 431.5 | 204.5 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| log2 | 3 elements | 447.0 | 211.0 | 2.12× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 505.0 | 2.12× faster |
| Output reuse: negative | 512 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| logical or | 3 elements | 425.2 | 200.4 | 2.12× faster |
| rint | 3 elements | 414.0 | 195.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,190.0 | 560.0 | 2.12× faster |
| greater equal | 1,024 elements | 721.1 | 339.1 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,550.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 2,600.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,800.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Array method: copy | 3 elements | 290.5 | 135.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 448.7 | 208.9 | 2.15× faster |
| deg2rad | 3 elements | 376.4 | 175.2 | 2.15× faster |
| less | 1,024 elements | 712.8 | 331.7 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 12,550.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,250.0 | 2.15× faster |
| where(condition): 1d | 512 elements | 2,025.0 | 940.0 | 2.15× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,900.0 | 880.0 | 2.16× faster |
| degrees | 3 elements | 375.2 | 173.7 | 2.16× faster |
| array | 3 elements | 397.0 | 183.7 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,750.0 | 9,600.0 | 2.16× faster |
| rad2deg | 3 elements | 380.1 | 175.8 | 2.16× faster |
| integer subtract | 3 elements, int64 | 430.1 | 198.6 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,950.0 | 900.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| log10 | 3 elements | 414.0 | 190.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,400.0 | 2.18× faster |
| Output reuse: greater | 512 × 3, float64 | 895.0 | 410.0 | 2.18× faster |
| isinf | 3 elements | 384.0 | 175.5 | 2.19× faster |
| log | 3 elements | 446.5 | 204.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,400.0 | 9,300.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,200.0 | 2.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 410.0 | 2.20× faster |
| bitwise xor | 3 elements | 410.5 | 187.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,250.0 | 12,400.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,109.0 | 2,779.7 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,430.0 | 2,470.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| equal | 1,024 elements | 736.3 | 334.2 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 905.0 | 410.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 4,650.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| integer power | 3 elements, int64 | 424.2 | 190.6 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| arctan2 | 3 elements | 455.5 | 203.8 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| empty like | 1,024 elements | 373.0 | 166.5 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 821.7 | 365.8 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 12,100.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| Arguments: bincount weights | 8 elements | 720.0 | 320.0 | 2.25× faster |
| bitwise and | 3 elements | 411.8 | 183.0 | 2.25× faster |
| integer remainder | 1,024 elements, int64 | 8,131.5 | 3,610.2 | 2.25× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 700.0 | 310.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,800.0 | 12,300.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 4,600.0 | 2.26× faster |
| where(condition): 1d | 8 elements | 430.0 | 190.0 | 2.26× faster |
| frombuffer | 3 elements | 281.0 | 124.0 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 680.0 | 300.0 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 820.5 | 361.8 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,800.0 | 2.27× faster |
| integer less | 1,024 elements, int64 | 816.3 | 359.8 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 826.0 | 363.5 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| integer mod | 1,024 elements, int64 | 8,218.1 | 3,603.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,600.0 | 2.28× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,186.6 | 3,583.2 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,400.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,500.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 427.5 | 186.4 | 2.29× faster |
| bitwise or | 3 elements | 418.8 | 182.6 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 780.0 | 340.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.0 | 8,500.0 | 2.30× faster |
| isnan | 3 elements | 383.5 | 166.5 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 472.5 | 204.9 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 6,000.0 | 2,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,850.0 | 8,600.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 427.6 | 185.2 | 2.31× faster |
| Output reuse: abs | 512 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer less | 3 elements, int64 | 430.3 | 185.7 | 2.32× faster |
| integer mod | 3 elements, int64 | 445.6 | 192.3 | 2.32× faster |
| integer remainder | 3 elements, int64 | 443.8 | 191.5 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,450.0 | 4,500.0 | 2.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,650.0 | 14,480.0 | 2.32× faster |
| integer greater | 3 elements, int64 | 434.4 | 186.7 | 2.33× faster |
| Output reuse: tan | 8 × 3, float64 | 605.0 | 260.0 | 2.33× faster |
| isfinite | 3 elements | 401.5 | 172.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| floor divide | 1,024 elements | 15,034.0 | 6,423.6 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,800.0 | 11,450.0 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 432.7 | 184.6 | 2.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: square | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,400.0 | 2.35× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,340.0 | 570.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,350.0 | 2.35× faster |
| frombuffer | 1,024 elements | 283.5 | 120.5 | 2.35× faster |
| ceil | 3 elements | 382.4 | 162.5 | 2.35× faster |
| integer divmod | 3 elements, int64 | 1,084.0 | 460.1 | 2.36× faster |
| matmul | 1,024 elements | 1,100.5 | 466.7 | 2.36× faster |
| operator.divmod | 3 elements | 1,167.0 | 494.5 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 473.7 | 200.4 | 2.36× faster |
| integer not equal | 3 elements, int64 | 443.8 | 187.5 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| cumprod | 1,024 elements | 5,162.6 | 2,172.4 | 2.38× faster |
| Output reuse: radians | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| sqrt out | 8 elements | 430.0 | 180.0 | 2.39× faster |
| hypot | 3 elements | 421.2 | 176.3 | 2.39× faster |
| logical or | 1,024 elements | 1,550.8 | 649.1 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,150.0 | 5,500.0 | 2.39× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| Array method: astype | 3 elements | 381.6 | 159.3 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,100.0 | 11,300.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| dot | 1,024 elements | 858.2 | 357.4 | 2.40× faster |
| signbit | 3 elements | 415.5 | 173.0 | 2.40× faster |
| greater | 3 elements | 430.3 | 179.0 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 466.5 | 193.8 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 443.8 | 183.6 | 2.42× faster |
| floor | 3 elements | 391.3 | 161.8 | 2.42× faster |
| equal | 3 elements | 428.8 | 177.3 | 2.42× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 215.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 3,100.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| not equal | 3 elements | 437.1 | 180.3 | 2.42× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1,455.0 | 600.0 | 2.43× faster |
| add | 1,024 elements | 793.5 | 326.8 | 2.43× faster |
| less | 3 elements | 431.0 | 177.5 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| logical and | 3 elements | 425.2 | 175.0 | 2.43× faster |
| copysign | 3 elements | 431.0 | 177.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 225.0 | 2.44× faster |
| less equal | 3 elements | 433.6 | 177.3 | 2.45× faster |
| Output reuse: amax | 512 × 3, float64 | 17,275.0 | 7,050.0 | 2.45× faster |
| bincount | 3 elements | 486.5 | 198.5 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| greater equal | 3 elements | 435.3 | 177.2 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 472.1 | 191.8 | 2.46× faster |
| integer negative | 1,024 elements, int64 | 719.1 | 292.1 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,760.0 | 710.0 | 2.48× faster |
| column stack | 1,024 elements | 3,599.5 | 1,452.0 | 2.48× faster |
| round.decimals | 3 elements | 2,684.0 | 1,082.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: sin | 8 × 3, float64 | 550.0 | 220.0 | 2.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 600.0 | 2.50× faster |
| around.decimals | 3 elements | 2,654.5 | 1,059.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 8,300.0 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 418.9 | 166.5 | 2.52× faster |
| integer equal | 1,024 elements, int64 | 777.3 | 308.7 | 2.52× faster |
| Output reuse: amin | 512 × 3, float64 | 17,270.0 | 6,850.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: sign | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| operator.right shift | 3 elements | 473.7 | 187.1 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,350.0 | 10,800.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| operator.matmul | 1,024 elements | 1,023.0 | 403.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 6,350.0 | 2,500.0 | 2.54× faster |
| arccos | 3 elements | 405.0 | 159.1 | 2.55× faster |
| integer not equal | 1,024 elements, int64 | 817.7 | 321.2 | 2.55× faster |
| squeeze | 1 × 16 × 64 | 365.5 | 143.5 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,000.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,500.0 | 4,900.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,400.0 | 10,700.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| operator.left shift | 3 elements | 482.5 | 187.1 | 2.58× faster |
| operator.floordiv | 3 elements | 497.2 | 192.8 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,810.0 | 700.0 | 2.59× faster |
| tan | 3 elements | 386.1 | 149.3 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| invert | 3 elements | 390.1 | 150.6 | 2.59× faster |
| Output reuse: equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 2,100.0 | 2.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,220.0 | 470.0 | 2.60× faster |
| fmax | 3 elements | 467.5 | 180.0 | 2.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,445.0 | 1,710.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 8,300.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 7,300.0 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,800.0 | 1,460.0 | 2.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,335.0 | 1,280.0 | 2.61× faster |
| concatenate | 1,024 elements | 1,286.0 | 493.5 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.0 | 1,400.0 | 2.61× faster |
| copy | 3 elements | 543.0 | 208.0 | 2.61× faster |
| Array method: astype | 1,024 elements | 1,071.2 | 410.1 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| positive | 3 elements | 383.7 | 146.6 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,100.0 | 10,350.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| integer operator.less | 1,024 elements, int64 | 899.8 | 342.8 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| result type | 1,024 elements | 211.6 | 80.5 | 2.63× faster |
| concatenate | 3 elements | 783.5 | 298.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: flatten | 1,024 elements | 539.8 | 205.0 | 2.63× faster |
| logical not | 3 elements | 385.6 | 146.3 | 2.64× faster |
| sin | 3 elements | 383.8 | 145.6 | 2.64× faster |
| reshape | 1,024 elements | 751.5 | 285.0 | 2.64× faster |
| Array method: copy | 1,024 elements | 545.3 | 206.7 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 3,315.0 | 1,256.5 | 2.64× faster |
| bitwise invert | 3 elements | 391.8 | 148.3 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| maximum | 3 elements | 433.1 | 163.6 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| interp.unordered | 1,024 elements | 37,718.5 | 14,219.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 275.0 | 2.65× faster |
| logical xor | 1,024 elements | 2,096.2 | 789.2 | 2.66× faster |
| inner | 1,024 elements | 1,081.5 | 407.0 | 2.66× faster |
| shape | 3 elements | 229.0 | 86.0 | 2.66× faster |
| shape | 1,024 elements | 229.0 | 86.0 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 6,500.0 | 2,440.0 | 2.66× faster |
| minimum | 3 elements | 439.1 | 164.8 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 7,800.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 750.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| atleast 1d | 3 elements | 301.5 | 113.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,750.0 | 10,400.0 | 2.67× faster |
| cos | 3 elements | 379.4 | 142.1 | 2.67× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,445.0 | 1,290.0 | 2.67× faster |
| atleast 1d | 1,024 elements | 300.5 | 112.5 | 2.67× faster |
| squared length | 1,024 elements | 917.2 | 343.3 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,850.0 | 9,300.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 484.6 | 181.3 | 2.67× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,700.0 | 1,010.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 3,100.0 | 2.68× faster |
| nonzero | 3 elements | 594.5 | 222.0 | 2.68× faster |
| sign | 3 elements | 391.8 | 146.3 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 921.2 | 343.9 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,300.0 | 7,200.0 | 2.68× faster |
| integer minimum | 3 elements, int64 | 432.7 | 161.4 | 2.68× faster |
| fmin | 3 elements | 462.5 | 172.5 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 422.5 | 157.5 | 2.68× faster |
| integer maximum | 3 elements, int64 | 433.5 | 161.5 | 2.68× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 485.5 | 180.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,450.0 | 9,800.0 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,500.0 | 5,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| transpose | 16 × 64 | 410.5 | 152.0 | 2.70× faster |
| integer negative | 3 elements, int64 | 402.7 | 149.1 | 2.70× faster |
| integer operator.negative | 1,024 elements, int64 | 748.8 | 277.1 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: rint | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 34,500.0 | 12,700.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 3,397.5 | 1,247.5 | 2.72× faster |
| unravel index | 3 elements | 878.0 | 322.0 | 2.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 921.2 | 337.8 | 2.73× faster |
| integer positive | 3 elements, int64 | 400.4 | 146.7 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 9,800.0 | 2.73× faster |
| integer abs | 3 elements, int64 | 390.4 | 142.7 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,750.0 | 2.74× faster |
| count nonzero | 3 elements | 305.0 | 111.0 | 2.75× faster |
| diagonal | 1 × 3 | 708.0 | 257.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,850.0 | 1,400.0 | 2.75× faster |
| integer absolute | 3 elements, int64 | 390.6 | 142.0 | 2.75× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 745.0 | 270.0 | 2.76× faster |
| integer operator.less equal | 1,024 elements, int64 | 975.4 | 353.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| result type | 3 elements | 217.0 | 78.5 | 2.76× faster |
| Output reuse: positive | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 2,000.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| operator.xor | 3 elements | 479.0 | 171.8 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.4 | 171.4 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 478.1 | 171.1 | 2.79× faster |
| diagonal | 32 × 32 | 717.0 | 256.5 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.bitwise or | 3 elements, int64 | 481.7 | 171.5 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: add | 512 × 3, float64 | 1,405.0 | 500.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,550.0 | 6,600.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,970.0 | 700.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: abs | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| transpose | 1 × 3 | 452.0 | 160.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 420.0 | 2.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,475.0 | 870.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.greater | 3 elements, int64 | 480.7 | 168.1 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 7,150.0 | 2,500.0 | 2.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| bitwise invert | 1,024 elements | 1,068.1 | 370.8 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 398.5 | 138.3 | 2.88× faster |
| invert | 1,024 elements | 1,027.2 | 355.7 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 480.6 | 166.2 | 2.89× faster |
| bitwise not | 1,024 elements | 1,024.6 | 354.2 | 2.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,315.0 | 800.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 475.4 | 163.5 | 2.91× faster |
| integer operator.less | 3 elements, int64 | 479.1 | 164.7 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 857.1 | 294.3 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 484.4 | 165.9 | 2.92× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,110.0 | 380.0 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 407.6 | 138.8 | 2.94× faster |
| array equal | 3 elements | 1,430.5 | 487.0 | 2.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: invert | 8 × 3, int64 | 470.0 | 160.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,265.0 | 430.0 | 2.94× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,090.0 | 1,730.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,240.0 | 420.0 | 2.95× faster |
| atleast 2d | 1,024 elements | 611.5 | 207.0 | 2.95× faster |
| reshape | 3 elements | 777.0 | 263.0 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,415.8 | 478.1 | 2.96× faster |
| atleast 2d | 3 elements | 612.0 | 206.5 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,450.0 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 496.6 | 167.4 | 2.97× faster |
| abs | 3 elements | 408.3 | 137.4 | 2.97× faster |
| argmin | 1,024 elements | 1,276.0 | 429.0 | 2.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,190.0 | 400.0 | 2.97× faster |
| integer subtract | 1,024 elements, int64 | 1,164.0 | 390.9 | 2.98× faster |
| sqrt | 3 elements | 377.7 | 126.7 | 2.98× faster |
| random.rand | 1,024 elements | 7,227.5 | 2,419.5 | 2.99× faster |
| linspace: dtype=float64 | 512 samples | 7,050.0 | 2,360.0 | 2.99× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,245.0 | 1,085.0 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| absolute | 3 elements | 412.3 | 137.4 | 3.00× faster |
| negative | 3 elements | 396.8 | 131.8 | 3.01× faster |
| Array protocol: contains | 1,024 int64 elements | 2,420.6 | 803.8 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,620.0 | 870.0 | 3.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,410.0 | 800.0 | 3.01× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,240.0 | 410.0 | 3.02× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 400.0 | 3.02× faster |
| Array method: all | 1,024 elements | 2,369.0 | 782.5 | 3.03× faster |
| Arguments: interp period | 512 elements | 22,150.0 | 7,300.0 | 3.03× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,180.0 | 3,350.0 | 3.04× faster |
| Array method: prod | 3 elements | 712.0 | 233.5 | 3.05× faster |
| integer operator.equal | 1,024 elements, int64 | 885.1 | 290.1 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| Output reuse: isnan | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 2,420.0 | 790.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| where | 1,024 elements | 2,245.0 | 731.7 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,850.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,450.0 | 470.0 | 3.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 550.0 | 3.09× faster |
| fmin.different | 3 elements | 417.5 | 135.0 | 3.09× faster |
| Output reuse: isinf | 8 × 3, float64 | 480.0 | 155.0 | 3.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,200.0 | 7,800.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 450.0 | 3.11× faster |
| bitwise not | 3 elements | 404.2 | 129.8 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 500.0 | 160.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| frombuffer.offset | 3 elements | 568.5 | 181.5 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 417.7 | 133.3 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,000.0 | 3.15× faster |
| integer operator.negative | 3 elements, int64 | 427.0 | 135.3 | 3.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,850.0 | 2,170.0 | 3.16× faster |
| bitwise and | 1,024 elements | 1,051.0 | 332.4 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| indices | 32 × 32 | 4,100.5 | 1,292.5 | 3.17× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,430.0 | 450.0 | 3.18× faster |
| array equiv | 3 elements | 1,859.0 | 585.0 | 3.18× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,005.0 | 1,260.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,750.0 | 1,800.0 | 3.19× faster |
| integer divmod | 1,024 elements, int64 | 9,275.5 | 2,901.2 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 150.0 | 3.20× faster |
| arange | 3 elements | 467.7 | 146.1 | 3.20× faster |
| 2D vector unary plus | pre-existing rows | 430.4 | 134.4 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 3D vector unary plus | pre-existing rows | 431.2 | 134.2 | 3.21× faster |
| operator.divmod | 1,024 elements | 9,365.7 | 2,914.5 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 700.0 | 3.21× faster |
| divmod | 1,024 elements | 14,017.0 | 4,358.0 | 3.22× faster |
| take | 1,024 elements | 4,460.0 | 1,384.0 | 3.22× faster |
| squeeze | 1 × 3 | 365.0 | 113.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,450.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 566.0 | 174.5 | 3.24× faster |
| bool | scalar 1,024 | 279.0 | 86.0 | 3.24× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 7,670.0 | 2,360.0 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,910.0 | 1,200.0 | 3.26× faster |
| around.decimals | 1,024 elements | 4,089.5 | 1,255.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| linspace: dtype=bool | 512 samples | 8,115.0 | 2,485.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 937.5 | 287.0 | 3.27× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,470.0 | 450.0 | 3.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 670.0 | 3.27× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,910.0 | 890.0 | 3.27× faster |
| bool | scalar 3 | 283.5 | 86.5 | 3.28× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,280.0 | 390.0 | 3.28× faster |
| 3D vector negation | pre-existing rows | 440.5 | 134.2 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| squared distance | 1,024 elements | 2,220.1 | 671.8 | 3.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,910.0 | 880.0 | 3.31× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,900.0 | 4,800.0 | 3.31× faster |
| linspace: retstep=True | 512 samples | 6,670.0 | 2,010.0 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,760.0 | 530.0 | 3.32× faster |
| Output reuse: sum | 512 × 3, float64 | 8,205.0 | 2,470.0 | 3.32× faster |
| unique: return counts | 512 elements | 14,685.0 | 4,420.0 | 3.32× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,232.2 | 370.1 | 3.33× faster |
| bitwise or | 1,024 elements | 1,104.6 | 331.5 | 3.33× faster |
| round.decimals | 1,024 elements | 4,146.0 | 1,244.0 | 3.33× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,000.0 | 5,100.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| copy | 1,024 elements | 904.0 | 270.0 | 3.35× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,880.0 | 860.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,050.0 | 2,400.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| vecdot | 1,024 elements | 944.5 | 281.0 | 3.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,850.0 | 550.0 | 3.36× faster |
| bincount | 1,024 elements | 1,611.5 | 479.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,800.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.0 | 400.0 | 3.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| integer operator.absolute | 3 elements, int64 | 423.8 | 125.3 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,842.0 | 544.5 | 3.38× faster |
| flip | 3 elements | 507.5 | 150.0 | 3.38× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,600.0 | 4,600.0 | 3.39× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| flip | 1,024 elements | 510.0 | 150.0 | 3.40× faster |
| integer multiply | 1,024 elements, int64 | 1,124.0 | 330.0 | 3.41× faster |
| linspace: dtype=int64 | 512 samples | 8,900.0 | 2,610.0 | 3.41× faster |
| Array method: min | 3 elements | 702.5 | 205.9 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 1,200.0 | 3.42× faster |
| isclose | 1,024 elements | 19,382.0 | 5,672.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| bitwise xor | 1,024 elements | 1,139.5 | 332.7 | 3.43× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,800.0 | 4,900.0 | 3.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,050.0 | 3,800.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,460.5 | 716.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| vstack | 1,024 elements | 3,286.5 | 956.0 | 3.44× faster |
| array equal | 1,024 elements | 2,129.0 | 619.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| count nonzero | 1,024 elements | 1,028.5 | 298.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,140.0 | 330.0 | 3.45× faster |
| eye | 32 × 32 | 1,645.0 | 476.0 | 3.46× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,023.0 | 9,541.7 | 3.46× faster |
| Array method: max | 3 elements | 717.9 | 207.2 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| array equiv | 1,024 elements | 2,608.0 | 748.5 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,150.0 | 330.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,100.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,366.0 | 678.0 | 3.49× faster |
| random.rand | 3 elements | 678.5 | 194.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| in-place power | 3 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 640.0 | 3.52× faster |
| integer floor divide | 1,024 elements, int64 | 8,218.0 | 2,334.1 | 3.52× faster |
| integer operator.invert | 1,024 elements, int64 | 1,324.5 | 375.8 | 3.52× faster |
| fliplr | 1,024 elements | 426.5 | 121.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 4,100.0 | 3.54× faster |
| random.uniform | 1,024 elements | 9,470.0 | 2,675.0 | 3.54× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,310.0 | 370.0 | 3.54× faster |
| operator.xor | 1,024 elements | 1,157.5 | 326.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: multiply | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: divide | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| operator.floordiv | 1,024 elements | 8,242.4 | 2,320.7 | 3.55× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| divmod | 3 elements | 1,120.1 | 314.7 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.0 | 4,000.0 | 3.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,390.0 | 390.0 | 3.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| column stack | 3 elements | 2,286.5 | 640.5 | 3.57× faster |
| Output reuse: subtract | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,100.0 | 1,140.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 33,332.0 | 9,255.9 | 3.60× faster |
| cumsum | 1,024 elements | 3,731.0 | 1,029.5 | 3.62× faster |
| Array method: sum | 1,024 elements | 1,011.5 | 278.8 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,014.1 | 279.0 | 3.63× faster |
| Output reuse: add | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| diag | 3 elements | 1,277.0 | 351.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,500.0 | 3,700.0 | 3.65× faster |
| integer add | 1,024 elements, int64 | 1,156.3 | 316.9 | 3.65× faster |
| fliplr | 3 elements | 427.0 | 117.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,031.6 | 282.6 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 9,130.0 | 2,500.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,021.2 | 279.1 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,530.0 | 690.0 | 3.67× faster |
| fromiter | 1,024 elements | 18,025.0 | 4,914.0 | 3.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,580.0 | 430.0 | 3.67× faster |
| flatnonzero | 3 elements | 1,096.0 | 297.5 | 3.68× faster |
| ptp | 1,024 elements | 3,020.0 | 819.0 | 3.69× faster |
| ix  | 1,024 elements | 2,141.0 | 580.4 | 3.69× faster |
| sign | 1,024 elements | 1,540.1 | 417.4 | 3.69× faster |
| Arguments: take clip | 8 × 3, float64 | 1,405.0 | 380.0 | 3.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,550.0 | 1,500.0 | 3.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector negation | pre-existing rows | 450.8 | 121.8 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,162.7 | 312.8 | 3.72× faster |
| linspace: endpoint=False | 512 samples | 5,660.0 | 1,520.0 | 3.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 60,200.0 | 16,150.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,067.3 | 285.9 | 3.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,625.0 | 435.0 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,900.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,029.4 | 274.7 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,032.5 | 274.6 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 1,700.0 | 3.76× faster |
| Output reuse: clip | 8 × 3, float64 | 2,410.0 | 640.0 | 3.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 940.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,027.3 | 272.6 | 3.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,600.0 | 3.77× faster |
| diag | 32 elements | 1,662.0 | 440.5 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,069.0 | 283.1 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 4,100.0 | 3.79× faster |
| integer operator.add | 1,024 elements, int64 | 1,165.5 | 306.9 | 3.80× faster |
| allclose | 1,024 elements | 21,624.0 | 5,692.5 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,100.0 | 3.80× faster |
| trace | 32 × 32 | 1,229.0 | 323.0 | 3.80× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 360.0 | 3.81× faster |
| int64 | scalar 1,024 | 320.0 | 84.0 | 3.81× faster |
| arange | 1,024 elements | 810.2 | 212.2 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,082.8 | 283.4 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,450.0 | 3.83× faster |
| eye | 2 × 2 | 1,400.5 | 366.0 | 3.83× faster |
| vstack | 3 elements | 2,552.5 | 666.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 1,500.0 | 3.83× faster |
| in-place right shift | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 1,285.0 | 335.0 | 3.84× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,150.0 | 560.0 | 3.84× faster |
| ix  | 3 elements | 2,160.6 | 562.7 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,071.2 | 278.7 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,019.8 | 265.1 | 3.85× faster |
| intp | scalar 1,024 | 322.0 | 83.5 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,065.2 | 275.9 | 3.86× faster |
| amax | 1,024 elements | 1,582.8 | 409.9 | 3.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,670.0 | 950.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,076.9 | 278.7 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,037.8 | 268.5 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,400.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,063.3 | 273.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: copysign | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 410.5 | 105.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,250.0 | 3,900.0 | 3.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,273.4 | 325.6 | 3.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,281.6 | 327.3 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| int64 | scalar 3 | 324.0 | 82.5 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| stack | 1,024 elements | 3,285.0 | 836.1 | 3.93× faster |
| unique: return index | 512 elements | 16,595.0 | 4,215.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,700.0 | 1,700.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,063.6 | 269.8 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| intp | scalar 3 | 327.5 | 83.0 | 3.95× faster |
| Array method: any | 3 elements | 1,470.0 | 372.5 | 3.95× faster |
| distance | 1,024 elements | 2,888.0 | 730.6 | 3.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,330.0 | 840.0 | 3.96× faster |
| diff | 3 elements | 2,209.0 | 557.0 | 3.97× faster |
| Arguments: take clip | 512 × 3, float64 | 6,550.0 | 1,650.0 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,700.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,200.0 | 3.98× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,875.0 | 470.0 | 3.99× faster |
| Array protocol: iter | 3 int64 elements | 625.1 | 156.3 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,400.0 | 3,600.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 3,550.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,500.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,520.0 | 380.0 | 4.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| clip | 1,024 elements | 2,772.5 | 692.0 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 27,700.0 | 6,900.0 | 4.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,165.0 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,100.0 | 4.03× faster |
| amin | 1,024 elements | 1,588.2 | 393.2 | 4.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| positive | 1,024 elements | 855.7 | 210.9 | 4.06× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,710.0 | 1,650.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| Output reuse: positive | 512 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| determinant | 32 × 32 | 10,891.5 | 2,667.8 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 796.5 | 194.8 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,100.0 | 4.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,360.0 | 820.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| isneginf | 1,024 elements | 2,580.5 | 626.5 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 901.1 | 218.5 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,200.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,560.0 | 1,100.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,080.0 | 500.0 | 4.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,290.0 | 790.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| identity | 2 × 2 | 1,689.0 | 405.0 | 4.17× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,880.0 | 930.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,500.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,100.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,840.0 | 1,380.0 | 4.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 1,500.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 797.0 | 187.9 | 4.24× faster |
| 3D vector addition | existing row, tuple as right operand | 843.6 | 198.5 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| cross | 1,024 × 3 | 26,719.0 | 6,285.2 | 4.25× faster |
| take | 3 elements | 1,124.5 | 264.5 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,110.0 | 4.25× faster |
| broadcast arrays | 1,024 elements | 1,446.0 | 340.0 | 4.25× faster |
| Output reuse: equal | 8 × 3, float64 | 810.0 | 190.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| broadcast arrays | 3 elements | 1,424.5 | 333.5 | 4.27× faster |
| linalg.det | 32 × 32 | 11,269.0 | 2,638.2 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 808.6 | 189.2 | 4.27× faster |
| ravel multi index | 3 elements | 1,117.0 | 261.0 | 4.28× faster |
| trace | 1 × 3 | 1,227.0 | 286.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 900.0 | 210.0 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,630.0 | 380.0 | 4.29× faster |
| copysign | 1,024 elements | 2,825.0 | 658.5 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 801.6 | 186.7 | 4.29× faster |
| isposinf | 1,024 elements | 2,948.0 | 686.5 | 4.29× faster |
| expand dims | 1,024 elements | 1,517.0 | 353.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| rollaxis | 1 × 3 | 779.5 | 181.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 806.9 | 187.2 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| rollaxis | 16 × 64 | 789.5 | 183.0 | 4.31× faster |
| Output reuse: less | 8 × 3, float64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: less equal | 8 × 3, float64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: greater equal | 8 × 3, float64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: round | 512 × 3, float64 | 1,815.0 | 420.0 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 792.7 | 183.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,560.0 | 360.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 833.5 | 192.2 | 4.34× faster |
| Output reuse: greater | 8 × 3, float64 | 825.0 | 190.0 | 4.34× faster |
| identity | 32 × 32 | 2,230.5 | 512.5 | 4.35× faster |
| integer positive | 1,024 elements, int64 | 934.2 | 214.3 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 803.8 | 184.1 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 400.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,400.0 | 4.38× faster |
| outer | 1,024 elements | 16,510.5 | 3,760.0 | 4.39× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,065.0 | 470.0 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 3,400.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,415.0 | 320.0 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 790.1 | 178.6 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 846.0 | 191.0 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 829.2 | 187.1 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,600.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 846.3 | 190.6 | 4.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 21,800.0 | 4,900.0 | 4.45× faster |
| around | 1,024 elements | 1,646.5 | 369.5 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 2,800.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 2,800.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,700.0 | 4.47× faster |
| diff | 1,024 elements | 2,984.0 | 667.5 | 4.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,050.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 846.1 | 188.6 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,050.0 | 900.0 | 4.50× faster |
| expand dims | 3 elements | 1,467.0 | 326.0 | 4.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,580.0 | 350.0 | 4.51× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 540.0 | 4.52× faster |
| 3D vector addition | existing row, tuple as left operand | 847.0 | 187.4 | 4.52× faster |
| rad2deg | 1,024 elements | 2,000.3 | 441.9 | 4.53× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 2,800.0 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 830.8 | 183.1 | 4.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,090.0 | 460.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 900.0 | 4.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 900.0 | 4.56× faster |
| meshgrid | two 32-element vectors | 13,623.5 | 2,989.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,600.0 | 4.56× faster |
| degrees | 1,024 elements | 2,006.9 | 439.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 4,900.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,350.0 | 5,100.0 | 4.58× faster |
| full like | 3 elements | 1,178.5 | 257.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,150.0 | 900.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 4,900.0 | 4.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 3,100.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 4,700.0 | 4.64× faster |
| integer true divide | 3 elements, int64 | 1,012.5 | 218.2 | 4.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,350.0 | 4,600.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 2,800.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,500.0 | 4.64× faster |
| full | 3 elements | 913.0 | 196.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| round | 1,024 elements | 1,551.7 | 332.3 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,350.0 | 5,000.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,600.0 | 4.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 3,200.0 | 4.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 4,600.0 | 4.70× faster |
| integer divide | 3 elements, int64 | 1,013.4 | 215.6 | 4.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,755.0 | 1,645.0 | 4.71× faster |
| vecdot | 3 elements | 836.0 | 177.0 | 4.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 2,930.0 | 620.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| interp | 3 elements | 1,026.5 | 217.0 | 4.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 900.0 | 190.0 | 4.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,160.0 | 3,200.0 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| in-place bitwise or | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| in-place bitwise xor | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| in-place left shift | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,900.0 | 4,600.0 | 4.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,900.0 | 5,000.0 | 4.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 600.0 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,700.0 | 355.0 | 4.79× faster |
| Output reuse: radians | 512 × 3, float64 | 2,540.0 | 530.0 | 4.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,150.0 | 1,700.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 750.0 | 4.80× faster |
| all | 1,024 elements | 3,322.1 | 690.4 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 4,800.0 | 4.81× faster |
| searchsorted | 1,024 elements | 15,519.5 | 3,219.0 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,450.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| stack | 3 elements | 2,521.8 | 520.4 | 4.85× faster |
| integer operator.positive | 1,024 elements, int64 | 973.1 | 199.9 | 4.87× faster |
| prod | 1,024 elements | 2,565.5 | 527.0 | 4.87× faster |
| interp.unordered | 3 elements | 989.0 | 203.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,950.0 | 4,700.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 930.0 | 190.0 | 4.89× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 930.0 | 190.0 | 4.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 930.0 | 190.0 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: stack | 8 × 3, float64 | 3,395.0 | 690.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| nonzero | 1,024 elements | 4,505.0 | 914.5 | 4.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.0 | 4,800.0 | 4.94× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,730.0 | 350.0 | 4.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 940.0 | 190.0 | 4.95× faster |
| Output reuse: right shift | 8 × 3, int64 | 940.0 | 190.0 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 1,250.0 | 4.96× faster |
| full | 1,024 elements | 1,203.0 | 242.5 | 4.96× faster |
| Arguments: std correction | 512 × 3, float64 | 32,990.0 | 6,650.0 | 4.96× faster |
| broadcast to | 3 elements | 2,399.5 | 483.5 | 4.96× faster |
| flatnonzero | 1,024 elements | 4,990.0 | 1,004.5 | 4.97× faster |
| matmul | 3 elements | 919.0 | 184.9 | 4.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,400.0 | 4,700.0 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,245.0 | 650.0 | 4.99× faster |
| broadcast shapes | 3 elements | 1,394.5 | 279.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,500.0 | 3,100.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 2,000.0 | 400.0 | 5.00× faster |
| Output reuse: mean | 512 × 3, float64 | 11,615.0 | 2,320.0 | 5.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,250.0 | 4,200.0 | 5.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 4,400.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| full like | 1,024 elements | 1,527.0 | 301.0 | 5.07× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,690.0 | 530.0 | 5.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 19,645.0 | 3,870.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,350.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,290.0 | 6,155.0 | 5.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,800.0 | 3,100.0 | 5.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,605.0 | 1,490.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.0 | 1,300.0 | 5.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,770.0 | 540.0 | 5.13× faster |
| where | 3 elements | 969.0 | 188.5 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,750.0 | 3,050.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,200.0 | 5.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,720.0 | 720.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,250.0 | 6,035.0 | 5.18× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,525.0 | 2,030.0 | 5.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.0 | 670.0 | 5.19× faster |
| broadcast shapes | 1,024 elements | 1,380.0 | 265.5 | 5.20× faster |
| argmin | 3 elements | 1,058.0 | 203.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,440.0 | 660.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| Arguments: var correction | 512 × 3, float64 | 35,140.0 | 6,730.0 | 5.22× faster |
| hstack | 1,024 elements | 2,392.3 | 457.6 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 3,100.0 | 5.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,200.0 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,600.0 | 4,650.0 | 5.29× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 3,050.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,800.0 | 4,300.0 | 5.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,445.0 | 460.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 33,817.0 | 6,338.7 | 5.34× faster |
| broadcast to | 1,024 elements | 2,455.5 | 458.0 | 5.36× faster |
| integer operator.true divide | 3 elements, int64 | 1,064.4 | 198.2 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 3,050.0 | 5.38× faster |
| Output reuse: var | 512 × 3, float64 | 32,160.0 | 5,980.0 | 5.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,240.0 | 5,985.0 | 5.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,870.0 | 1,460.0 | 5.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 3,300.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| searchsorted | 3 elements | 1,113.0 | 206.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,495.0 | 460.0 | 5.42× faster |
| hypot | 1,024 elements | 5,256.2 | 968.4 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| right shift | 1,024 elements | 2,033.9 | 374.4 | 5.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,160.0 | 1,500.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 1,800.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 1,800.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,800.0 | 5.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,360.0 | 2,080.0 | 5.46× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 285.0 | 5.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,210.0 | 1,315.0 | 5.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,000.0 | 3,100.0 | 5.48× faster |
| integer operator.matmul | 3 elements, int64 | 921.4 | 167.6 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 3,300.0 | 5.55× faster |
| Array method: mean | 1,024 elements | 2,894.5 | 521.5 | 5.55× faster |
| argmax | 3 elements | 1,034.0 | 186.0 | 5.56× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,825.0 | 1,945.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,515.0 | 5,985.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 800.0 | 5.62× faster |
| 2D vector cross product | pre-existing rows | 487.2 | 86.5 | 5.63× faster |
| Output reuse: std | 512 × 3, float64 | 33,050.0 | 5,860.0 | 5.64× faster |
| repeat | 3 elements | 1,117.0 | 198.0 | 5.64× faster |
| operator.right shift | 1,024 elements | 2,145.9 | 378.4 | 5.67× faster |
| fabs | 1,024 elements | 2,544.0 | 448.0 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| interp | 1,024 elements | 7,769.0 | 1,357.0 | 5.73× faster |
| argsort | 3 elements, non-monotonic | 1,218.0 | 212.5 | 5.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,415.0 | 770.0 | 5.73× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,190.0 | 555.0 | 5.75× faster |
| sum | 1,024 elements | 1,674.5 | 290.2 | 5.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,235.0 | 560.0 | 5.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,390.0 | 13,050.0 | 5.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,110.0 | 1,230.0 | 5.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,645.0 | 630.0 | 5.79× faster |
| left shift | 1,024 elements | 1,590.1 | 274.7 | 5.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,875.0 | 1,360.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,345.0 | 12,955.0 | 5.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 750.0 | 5.85× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,230.0 | 210.0 | 5.86× faster |
| random.randint | 1,024 elements | 12,633.0 | 2,147.0 | 5.88× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 210.0 | 5.90× faster |
| meshgrid | two 3-element vectors | 11,986.0 | 2,019.5 | 5.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 3,200.0 | 5.94× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,850.0 | 3,000.0 | 5.95× faster |
| Output reuse: subtract | 512 × 3, float64 | 2,930.0 | 490.0 | 5.98× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,950.0 | 3,500.0 | 5.99× faster |
| around | 3 elements | 1,124.0 | 187.5 | 5.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,100.0 | 6.00× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 210.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| array | 1,024 elements | 35,952.0 | 5,965.6 | 6.03× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 220.0 | 6.05× faster |
| Array method: sum | 3 elements | 684.2 | 112.5 | 6.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,750.0 | 1,600.0 | 6.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,265.0 | 1,520.0 | 6.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,610.0 | 1,740.0 | 6.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 2,100.0 | 6.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,680.0 | 1,090.0 | 6.13× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,615.0 | 10,810.0 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,465.0 | 720.0 | 6.20× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,020.0 | 485.0 | 6.23× faster |
| ravel multi index | 1,024 elements | 6,149.5 | 984.5 | 6.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 900.0 | 6.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,095.0 | 11,135.0 | 6.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,140.0 | 2,240.0 | 6.31× faster |
| Array method: any | 1,024 elements | 2,421.0 | 382.5 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,900.0 | 6.38× faster |
| deg2rad | 1,024 elements | 1,992.3 | 312.2 | 6.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,945.0 | 3,896.5 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| operator.left shift | 1,024 elements | 1,747.5 | 271.1 | 6.45× faster |
| Arguments: unique equal nan | 512 elements | 15,765.0 | 2,435.0 | 6.47× faster |
| Arguments: index range | 512 × 3, float64 | 55,425.0 | 8,535.0 | 6.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,150.0 | 1,100.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,950.0 | 300.0 | 6.50× faster |
| in-place mod | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place bitwise and | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place bitwise or | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place left shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| in-place right shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,065.0 | 1,085.0 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 1,500.0 | 6.53× faster |
| radians | 1,024 elements | 2,000.2 | 305.6 | 6.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,620.0 | 400.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,150.0 | 1,700.0 | 6.56× faster |
| split | 3 elements | 7,004.0 | 1,065.5 | 6.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,880.0 | 590.0 | 6.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 1,500.0 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,870.0 | 4,815.0 | 6.62× faster |
| Array method: mean | 3 elements | 2,530.5 | 382.0 | 6.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,865.0 | 2,845.0 | 6.63× faster |
| array split | 1,024 elements | 7,346.5 | 1,105.0 | 6.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,700.0 | 6.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,950.0 | 3,300.0 | 6.65× faster |
| std | 1,024 elements | 12,192.5 | 1,823.5 | 6.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,365.0 | 1,100.0 | 6.70× faster |
| split | 1,024 elements | 8,081.0 | 1,205.5 | 6.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,980.0 | 740.0 | 6.73× faster |
| Output reuse: amax | 8 × 3, float64 | 2,490.0 | 370.0 | 6.73× faster |
| Array method: all | 3 elements | 1,408.9 | 209.3 | 6.73× faster |
| ones | 1,024 elements | 1,245.5 | 185.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,100.0 | 900.0 | 6.78× faster |
| argwhere | 1,024 elements | 7,386.1 | 1,086.8 | 6.80× faster |
| operator.matmul | 3 elements | 937.0 | 137.5 | 6.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,600.0 | 3,750.0 | 6.83× faster |
| Output reuse: round | 8 × 3, float64 | 1,230.0 | 180.0 | 6.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,395.0 | 3,130.0 | 6.84× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,420.0 | 500.0 | 6.84× faster |
| array split | 3 elements | 6,441.5 | 941.5 | 6.84× faster |
| zeros like: dtype=float | 512 elements | 1,510.0 | 220.0 | 6.86× faster |
| Output reuse: prod | 512 × 3, float64 | 7,150.0 | 1,030.0 | 6.94× faster |
| nansum | 1,024 elements, finite/NaN | 10,159.5 | 1,458.5 | 6.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.0 | 1,100.0 | 7.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,440.0 | 490.0 | 7.02× faster |
| Output reuse: amin | 8 × 3, float64 | 2,490.0 | 350.0 | 7.11× faster |
| zeros like: dtype=int | 512 elements | 1,510.0 | 210.0 | 7.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,900.0 | 3,600.0 | 7.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 21,105.0 | 2,920.0 | 7.23× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,500.0 | 7.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,895.0 | 3,010.0 | 7.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,200.0 | 300.0 | 7.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 3,740.0 | 510.0 | 7.33× faster |
| prod | 3 elements | 1,385.5 | 187.5 | 7.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,805.0 | 920.0 | 7.40× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,750.0 | 4,660.0 | 7.46× faster |
| sin | 1,024 elements | 4,185.0 | 558.4 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| zeros like | 1,024 elements | 1,418.5 | 189.1 | 7.50× faster |
| ones like | 1,024 elements | 1,753.0 | 233.0 | 7.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,500.0 | 4,050.0 | 7.53× faster |
| cos | 1,024 elements | 4,246.6 | 562.1 | 7.55× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,420.0 | 320.0 | 7.56× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,580.0 | 870.0 | 7.56× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,540.0 | 730.0 | 7.59× faster |
| Arguments: interp period | 8 elements | 11,820.0 | 1,550.0 | 7.63× faster |
| ones like | 3 elements | 1,428.5 | 187.0 | 7.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,800.0 | 3,500.0 | 7.66× faster |
| round | 3 elements | 1,085.9 | 141.7 | 7.66× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,780.0 | 230.0 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: prod | 8 × 3, float64 | 2,250.0 | 290.0 | 7.76× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 220.0 | 7.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,225.0 | 670.0 | 7.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,595.0 | 460.0 | 7.82× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,510.0 | 960.0 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,701.5 | 2,635.0 | 7.86× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,055.0 | 640.0 | 7.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 410.0 | 7.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| isneginf | 3 elements | 1,381.0 | 172.0 | 8.03× faster |
| ones | 3 elements | 952.2 | 118.0 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,850.0 | 600.0 | 8.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,035.0 | 870.0 | 8.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| inner | 3 elements | 994.5 | 121.5 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,105.0 | 620.0 | 8.23× faster |
| cumsum | 3 elements | 1,424.5 | 172.5 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,900.0 | 1,800.0 | 8.28× faster |
| Arguments: unique options | 512 elements | 35,945.0 | 4,330.0 | 8.30× faster |
| Output reuse: sum | 8 × 3, float64 | 2,335.0 | 280.0 | 8.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,350.0 | 400.0 | 8.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| hstack | 3 elements | 1,699.1 | 201.7 | 8.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,210.0 | 850.0 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| mean | 1,024 elements | 3,359.5 | 393.5 | 8.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| random.uniform | 3 elements | 2,111.5 | 243.5 | 8.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,700.0 | 8.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 349,835.0 | 40,110.0 | 8.72× faster |
| zeros like | 3 elements | 1,136.6 | 129.4 | 8.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| clip | 3 elements | 2,112.2 | 238.4 | 8.86× faster |
| linspace | 1,024 elements | 6,521.3 | 730.7 | 8.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,155.0 | 240.0 | 8.98× faster |
| any | 3 elements | 2,188.5 | 243.5 | 8.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| indices | 2 × 2 | 2,991.5 | 330.5 | 9.05× faster |
| ptp | 3 elements | 2,420.5 | 265.5 | 9.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,880.0 | 3,370.0 | 9.16× faster |
| outer | 3 elements | 2,167.0 | 235.5 | 9.20× faster |
| 3D vector dot product | pre-existing rows | 786.0 | 85.4 | 9.20× faster |
| repeat | 1,024 elements | 6,826.5 | 741.5 | 9.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,760.0 | 190.0 | 9.26× faster |
| Output reuse: copysign | 512 × 3, float64 | 5,840.0 | 630.0 | 9.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,660.0 | 610.0 | 9.28× faster |
| dot | 3 elements | 746.7 | 80.4 | 9.29× faster |
| unique: return index | 8 elements | 6,040.0 | 650.0 | 9.29× faster |
| 2D vector dot product | pre-existing rows | 786.3 | 84.0 | 9.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,405.0 | 470.0 | 9.37× faster |
| amax | 3 elements | 1,312.2 | 139.5 | 9.41× faster |
| amin | 3 elements | 1,300.0 | 138.2 | 9.41× faster |
| tile | 1,024 elements | 3,542.0 | 374.0 | 9.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,190.0 | 230.0 | 9.52× faster |
| Output reuse: all | 8 × 3, float64 | 2,430.0 | 255.0 | 9.53× faster |
| diagflat | 32 elements | 4,973.0 | 519.0 | 9.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| linspace: dtype=int64 | 8 samples | 7,215.0 | 735.0 | 9.82× faster |
| interp.periodic | 3 elements | 11,126.0 | 1,114.5 | 9.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,600.0 | 10.00× faster |
| Output reuse: take | 8 × 3, float64 | 2,200.0 | 220.0 | 10.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,975.0 | 590.0 | 10.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,630.0 | 160.0 | 10.19× faster |
| sum | 3 elements | 1,337.8 | 129.4 | 10.34× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| diagflat | 3 elements | 4,453.5 | 427.5 | 10.42× faster |
| Output reuse: take | 512 × 3, float64 | 6,260.0 | 600.0 | 10.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,850.0 | 560.0 | 10.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,300.0 | 5,375.0 | 10.47× faster |
| cumprod | 3 elements | 1,547.6 | 147.7 | 10.48× faster |
| Output reuse: all | 512 × 3, float64 | 10,390.0 | 990.0 | 10.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,850.0 | 1,700.0 | 10.50× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,210.0 | 210.0 | 10.52× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,200.0 | 5,200.0 | 10.62× faster |
| Output reuse: any | 8 × 3, float64 | 2,550.0 | 240.0 | 10.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,600.0 | 10.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,430.0 | 2,090.0 | 10.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,815.0 | 2,010.0 | 10.85× faster |
| arccos | 1,024 elements | 6,702.2 | 616.5 | 10.87× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,880.0 | 630.0 | 10.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,600.0 | 10.94× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,140.0 | 5,210.0 | 10.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 57,300.0 | 5,200.0 | 11.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,600.0 | 11.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,790.0 | 1,960.0 | 11.12× faster |
| tan | 1,024 elements | 6,514.9 | 585.1 | 11.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,625.0 | 5,530.0 | 11.14× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,530.0 | 5,430.0 | 11.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,230.0 | 200.0 | 11.15× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,765.0 | 5,420.0 | 11.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,840.0 | 520.0 | 11.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 2,700.0 | 11.30× faster |
| linspace: dtype=float64 | 8 samples | 6,560.0 | 580.0 | 11.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,025.0 | 5,360.0 | 11.39× faster |
| unique: axis=0, return counts | 512 × 2 | 236,605.0 | 20,780.0 | 11.39× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,500.0 | 2,300.0 | 11.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,865.0 | 5,170.0 | 11.58× faster |
| linspace: dtype=bool | 8 samples | 6,760.0 | 580.0 | 11.66× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,530.0 | 300.0 | 11.77× faster |
| 3D vector squared length | pre-existing rows | 876.2 | 73.8 | 11.87× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,665.0 | 5,180.0 | 11.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,740.0 | 230.0 | 11.91× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,790.0 | 400.0 | 11.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 1,200.0 | 12.08× faster |
| squared length | 3 elements | 837.6 | 68.9 | 12.16× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,560.0 | 210.0 | 12.19× faster |
| 2D vector squared length | pre-existing rows | 886.5 | 72.5 | 12.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,650.0 | 380.0 | 12.24× faster |
| unique: axis=0, return index | 512 × 2 | 252,195.0 | 20,565.0 | 12.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,750.0 | 1,200.0 | 12.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,790.0 | 300.0 | 12.63× faster |
| nansum | 3 elements, finite/NaN | 4,560.5 | 359.5 | 12.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,150.0 | 12.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| mean | 3 elements | 2,856.5 | 222.5 | 12.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,060.0 | 160.0 | 12.88× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 273,375.0 | 21,225.0 | 12.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,280.0 | 565.0 | 12.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 1,150.0 | 12.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,800.0 | 900.0 | 13.11× faster |
| linspace: endpoint=False | 8 samples | 5,120.0 | 390.0 | 13.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,650.0 | 1,420.0 | 13.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,840.0 | 280.0 | 13.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,700.0 | 1,800.0 | 13.72× faster |
| linspace: retstep=True | 8 samples | 5,775.0 | 420.0 | 13.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,800.0 | 1,000.0 | 13.80× faster |
| unravel index | 1,024 elements | 15,271.5 | 1,104.0 | 13.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| all | 3 elements | 2,030.8 | 141.7 | 14.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,850.0 | 1,100.0 | 14.41× faster |
| any | 1,024 elements | 3,552.5 | 244.5 | 14.53× faster |
| random.seed | seed value | 1,429.5 | 98.0 | 14.59× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,475.0 | 4,100.0 | 14.75× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,740.0 | 4,100.0 | 14.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,705.0 | 1,870.0 | 14.82× faster |
| tile | 3 elements | 2,993.0 | 202.0 | 14.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,750.0 | 900.0 | 15.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,340.0 | 3,920.0 | 15.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,555.0 | 3,910.0 | 15.74× faster |
| 3D vector distance | pre-existing rows | 2,238.9 | 142.2 | 15.74× faster |
| distance | 3 elements | 2,168.5 | 137.0 | 15.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| linalg.norm | 3 elements | 1,472.7 | 91.8 | 16.04× faster |
| determinant | 3 × 3 | 2,981.8 | 183.9 | 16.21× faster |
| linalg.det | 3 × 3 | 2,976.9 | 183.4 | 16.23× faster |
| 2D vector distance | pre-existing rows | 2,266.4 | 139.3 | 16.27× faster |
| in-place mod | 1,024 elements | 9,850.0 | 600.0 | 16.42× faster |
| 3D vector length (norm) | pre-existing rows | 1,562.9 | 94.4 | 16.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 300.0 | 16.67× faster |
| 2D vector length (norm) | pre-existing rows | 1,547.2 | 92.7 | 16.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| argwhere | 3 elements | 2,525.9 | 148.7 | 16.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,070.0 | 180.0 | 17.06× faster |
| random.randint | 3 elements | 5,116.0 | 297.5 | 17.20× faster |
| 2D vector squared distance | pre-existing rows | 1,513.4 | 88.0 | 17.20× faster |
| squared distance | 3 elements | 1,535.8 | 88.1 | 17.43× faster |
| 3D vector squared distance | pre-existing rows | 1,582.5 | 90.5 | 17.49× faster |
| unique | 1,024 elements | 14,203.0 | 809.3 | 17.55× faster |
| roll | 1,024 elements | 8,580.0 | 480.0 | 17.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 800.0 | 17.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 800.0 | 18.00× faster |
| Output reuse: mean | 8 × 3, float64 | 5,240.0 | 290.0 | 18.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,995.0 | 810.0 | 18.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,045.0 | 2,940.0 | 18.72× faster |
| Output reuse: any | 512 × 3, float64 | 9,685.0 | 510.0 | 18.99× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,805.0 | 200.0 | 19.03× faster |
| nanmax | 3 elements, finite/NaN | 2,936.0 | 152.0 | 19.32× faster |
| Output reuse: var | 8 × 3, float64 | 12,805.0 | 660.0 | 19.40× faster |
| normalize | 3 elements | 2,467.6 | 126.4 | 19.52× faster |
| 3D vector normalization | pre-existing rows | 2,574.2 | 131.8 | 19.53× faster |
| nanmin | 3 elements, finite/NaN | 3,094.5 | 157.0 | 19.71× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,890.0 | 3,770.0 | 19.86× faster |
| 2D vector normalization | pre-existing rows | 2,574.6 | 129.1 | 19.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,595.0 | 230.0 | 19.98× faster |
| unique: return counts | 8 elements | 11,005.0 | 550.0 | 20.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| roll | 3 elements | 8,517.5 | 418.5 | 20.35× faster |
| linspace | 3 elements | 5,228.3 | 254.0 | 20.58× faster |
| isposinf | 3 elements | 3,327.5 | 161.0 | 20.67× faster |
| Arguments: unique equal nan | 8 elements | 10,780.0 | 520.0 | 20.73× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,535.0 | 2,780.0 | 21.06× faster |
| Arguments: unique options | 8 elements | 18,775.0 | 890.0 | 21.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,480.0 | 2,610.0 | 21.26× faster |
| Output reuse: std | 8 × 3, float64 | 13,445.0 | 630.0 | 21.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,935.0 | 2,590.0 | 21.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,300.0 | 600.0 | 22.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,965.0 | 900.0 | 22.18× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,600.0 | 700.0 | 22.29× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,485.0 | 3,670.0 | 22.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,990.0 | 575.0 | 22.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,755.0 | 780.0 | 22.76× faster |
| Arguments: var correction | 8 × 3, float64 | 12,110.0 | 530.0 | 22.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,500.0 | 500.0 | 23.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,190.0 | 3,570.0 | 23.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,460.0 | 485.0 | 23.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,770.0 | 280.0 | 24.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,600.0 | 600.0 | 24.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,090.0 | 490.0 | 24.67× faster |
| Arguments: std correction | 8 × 3, float64 | 12,150.0 | 490.0 | 24.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,200.0 | 600.0 | 25.33× faster |
| Array protocol: contains | 3 int64 elements | 1,819.5 | 70.9 | 25.66× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,655.0 | 530.0 | 25.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 500.0 | 25.80× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 100,885.0 | 3,860.0 | 26.14× faster |
| unique | 3 elements | 8,000.0 | 272.8 | 29.33× faster |
| std | 3 elements | 10,451.5 | 296.5 | 35.25× faster |
| isclose | 3 elements | 15,050.5 | 412.0 | 36.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,325.0 | 1,110.0 | 40.83× faster |
| unique: axis=0, return index | 8 × 2 | 36,450.0 | 640.0 | 56.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,660.0 | 910.0 | 60.07× faster |
| allclose | 3 elements | 16,947.5 | 266.0 | 63.71× faster |
| unique: axis=0, return counts | 8 × 2 | 42,250.0 | 650.0 | 65.00× faster |
| cross | 3 elements | 17,513.5 | 135.0 | 129.73× faster |
| 3D vector cross product | pre-existing rows | 18,667.0 | 140.9 | 132.48× faster |
| Array protocol: repr | 3 int64 elements | 22,812.5 | 105.6 | 216.03× faster |
| coplanar | 4 points | 24,349.0 | 72.0 | 338.18× faster |
| coplanar | 1,024 points | 1,559,299.5 | 2,027.5 | 769.07× faster |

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
