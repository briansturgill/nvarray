# nvarray full benchmark (amd64, windows)

**2026-12-16 06:49 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.40× faster** · Average nvarray vs NumPy: **5.47× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 89.0 | 101.5 | 1.14× slower |
| asarray **NumPy wins** | 1,024 elements | 88.5 | 95.5 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 87.0 | 91.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.0 | 85.0 | 1.04× slower |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.3 | same speed |
| Array protocol: len | 3 int64 elements | 51.6 | 51.2 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 245.4 | 236.3 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,735.0 | 26,670.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,330.0 | 12,745.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,640.0 | 7,245.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 107.9 | 102.1 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,465.0 | 19,330.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,370.0 | 8,750.0 | 1.07× faster |
| log1p | 1,024 elements | 7,717.0 | 7,206.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,450.0 | 7,850.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,510.0 | 26,360.0 | 1.08× faster |
| Array method: tolist | 3 elements | 140.1 | 128.4 | 1.09× faster |
| log2 | 1,024 elements | 9,628.0 | 8,815.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,350.5 | 5,795.5 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,970.0 | 9,030.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| log10 | 1,024 elements | 6,069.5 | 5,465.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,490.0 | 8,540.0 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 6,420.0 | 5,765.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,960.0 | 17,020.0 | 1.11× faster |
| sin out | 512 elements | 2,880.0 | 2,580.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,944.5 | 78,782.0 | 1.12× faster |
| Array method: tolist | 1,024 elements | 17,557.5 | 15,661.0 | 1.12× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 730.0 | 1.12× faster |
| Output reuse: log | 512 × 3, float64 | 8,260.0 | 7,330.0 | 1.13× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,100.0 | 11,510.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 331.1 | 289.2 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,140.0 | 7,100.0 | 1.15× faster |
| arcsin | 1,024 elements | 6,867.0 | 5,989.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,595.4 | 2,259.9 | 1.15× faster |
| sinh | 1,024 elements | 9,045.0 | 7,867.5 | 1.15× faster |
| log | 1,024 elements | 5,949.0 | 5,135.5 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,470.0 | 9,740.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 205.5 | 174.5 | 1.18× faster |
| exp | 1,024 elements | 5,668.5 | 4,809.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| Array method: transpose | 3 elements | 236.0 | 198.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 242.0 | 203.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,652.0 | 54,926.0 | 1.20× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,586.0 | 62,360.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 710.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 52,900.0 | 43,426.5 | 1.22× faster |
| Output reuse: cos | 512 × 3, float64 | 4,745.0 | 3,870.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arctan | 1,024 elements | 6,118.5 | 4,969.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 221.2 | 177.9 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,850.0 | 10,940.0 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,690.0 | 1,300.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 167.5 | 126.5 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,145.0 | 10,610.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 650.0 | 1.34× faster |
| Output reuse: sin | 512 × 3, float64 | 5,095.0 | 3,780.0 | 1.35× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Array method: reshape | 3 elements | 222.7 | 160.2 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,234.8 | 2,298.4 | 1.41× faster |
| float64 | scalar 1,024 | 132.0 | 93.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,185.0 | 830.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 133.0 | 93.0 | 1.43× faster |
| divide | 1,024 elements | 990.1 | 689.2 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| minimum | 1,024 elements | 834.2 | 571.4 | 1.46× faster |
| true divide | 1,024 elements | 1,007.6 | 688.8 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| logical not | 1,024 elements | 1,175.0 | 800.4 | 1.47× faster |
| isnan | 1,024 elements | 738.5 | 502.0 | 1.47× faster |
| iterable | 1,024 elements | 130.5 | 88.5 | 1.47× faster |
| iterable | 3 elements | 130.0 | 88.0 | 1.48× faster |
| trunc | 1,024 elements | 786.5 | 528.5 | 1.49× faster |
| maximum | 1,024 elements | 851.0 | 571.8 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| power | 3 elements | 474.5 | 312.7 | 1.52× faster |
| pow | 3 elements | 476.0 | 313.5 | 1.52× faster |
| add | 3 elements | 415.6 | 271.1 | 1.53× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,162.2 | 754.4 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 595.0 | 380.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 535.0 | 340.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 152.7 | 96.7 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,700.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,250.0 | 1.60× faster |
| integer minimum | 1,024 elements, int64 | 894.5 | 558.7 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,085.0 | 3,780.0 | 1.61× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 868.7 | 538.9 | 1.61× faster |
| Output reuse: clip | 512 × 3, float64 | 2,960.0 | 1,820.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,700.0 | 1.63× faster |
| multiply | 3 elements | 422.2 | 257.9 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| ceil | 1,024 elements | 724.3 | 438.5 | 1.65× faster |
| fmin.different | 1,024 elements | 838.0 | 507.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Array method: ravel | 3 elements | 153.4 | 92.4 | 1.66× faster |
| isfinite | 1,024 elements | 787.5 | 473.5 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 305.0 | 1.67× faster |
| floor | 1,024 elements | 731.4 | 437.1 | 1.67× faster |
| remainder | 3 elements | 456.1 | 271.9 | 1.68× faster |
| mod | 3 elements | 453.8 | 270.5 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 920.0 | 1.68× faster |
| fmax | 1,024 elements | 915.0 | 542.5 | 1.69× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,265.0 | 7,850.0 | 1.69× faster |
| subtract | 3 elements | 423.7 | 249.9 | 1.70× faster |
| integer abs | 1,024 elements, int64 | 1,057.3 | 623.5 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| fmin | 1,024 elements | 930.5 | 544.0 | 1.71× faster |
| sqrt out | 512 elements | 840.0 | 490.0 | 1.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,320.0 | 770.0 | 1.71× faster |
| zeros | 3 elements | 191.6 | 111.7 | 1.72× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| negative | 1,024 elements | 677.5 | 390.8 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,163.5 | 2,385.9 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,090.2 | 624.7 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,850.0 | 2,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| empty | 3 elements | 185.6 | 105.9 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 270.0 | 1.76× faster |
| Output reuse: isnan | 512 × 3, float64 | 740.0 | 420.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,500.0 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 1,105.0 | 620.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| trunc | 3 elements | 421.5 | 235.0 | 1.79× faster |
| fabs | 3 elements | 425.5 | 237.0 | 1.80× faster |
| abs | 1,024 elements | 726.5 | 403.4 | 1.80× faster |
| 3D vector addition | pre-existing rows | 454.9 | 251.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,400.0 | 1.81× faster |
| var | 1,024 elements | 12,329.0 | 6,763.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,400.0 | 1.82× faster |
| nvarray | 3 elements | 195.0 | 106.8 | 1.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,925.0 | 14,740.0 | 1.83× faster |
| empty like | 3 elements | 294.5 | 161.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,723.9 | 1,485.4 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,094.5 | 596.7 | 1.83× faster |
| divide | 3 elements | 403.5 | 219.9 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,565.0 | 15,020.0 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,723.6 | 1,482.9 | 1.84× faster |
| floor divide | 3 elements | 450.5 | 245.0 | 1.84× faster |
| 2D vector addition | pre-existing rows | 452.5 | 245.8 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,845.0 | 7,500.0 | 1.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,036.1 | 3,797.0 | 1.85× faster |
| zeros | 1,024 elements | 336.2 | 181.3 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 49,093.0 | 26,423.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,900.0 | 1.86× faster |
| true divide | 3 elements | 409.6 | 219.8 | 1.86× faster |
| absolute | 1,024 elements | 726.0 | 389.3 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,250.0 | 1.87× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 450.2 | 241.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| frombuffer.writable | 3 elements | 246.5 | 131.5 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 443.0 | 235.9 | 1.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,600.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| Array method: min | 1,024 elements | 947.4 | 500.9 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,608.6 | 850.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,773.2 | 1,461.1 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,000.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 12,000.0 | 1.91× faster |
| ndim | 3 elements | 219.5 | 115.0 | 1.91× faster |
| Output reuse: square | 512 × 3, float64 | 860.0 | 450.0 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| greater | 1,024 elements | 698.4 | 364.9 | 1.91× faster |
| integer mod | 1,024 elements, int64 | 8,162.7 | 4,263.6 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 250.0 | 130.5 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 8,182.9 | 4,269.8 | 1.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| greater equal | 1,024 elements | 697.8 | 362.9 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: isinf | 512 × 3, float64 | 750.0 | 390.0 | 1.92× faster |
| isscalar | 1,024 elements | 647.5 | 335.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| Output reuse: rint | 512 × 3, float64 | 870.0 | 450.0 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 3,704.9 | 1,913.2 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,320.0 | 680.0 | 1.94× faster |
| mod | 1,024 elements | 14,711.0 | 7,569.5 | 1.94× faster |
| square | 3 elements | 435.5 | 224.0 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,830.0 | 12,255.0 | 1.94× faster |
| ndim | 1,024 elements | 220.0 | 113.0 | 1.95× faster |
| remainder | 1,024 elements | 14,812.0 | 7,599.2 | 1.95× faster |
| arcsinh | 3 elements | 480.0 | 245.5 | 1.96× faster |
| isscalar | 3 elements | 659.0 | 337.0 | 1.96× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,314.8 | 4,249.2 | 1.96× faster |
| size | 1,024 elements | 258.0 | 131.5 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| size | 3 elements | 256.5 | 130.5 | 1.97× faster |
| signbit | 1,024 elements | 740.0 | 376.0 | 1.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 3,900.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,500.0 | 12,400.0 | 1.98× faster |
| integer add | 3 elements, int64 | 428.9 | 216.7 | 1.98× faster |
| right shift | 3 elements | 414.8 | 208.7 | 1.99× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,750.0 | 880.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,950.0 | 11,000.0 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 465.1 | 232.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,340.0 | 670.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 375.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 11,700.0 | 2.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,845.0 | 920.0 | 2.01× faster |
| less | 1,024 elements | 751.9 | 374.1 | 2.01× faster |
| sinh | 3 elements | 438.5 | 218.0 | 2.01× faster |
| logical xor | 3 elements | 417.4 | 207.1 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,050.0 | 11,900.0 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,790.0 | 1,380.0 | 2.02× faster |
| sin out | 8 elements | 425.0 | 210.0 | 2.02× faster |
| Array method: max | 1,024 elements | 978.0 | 483.1 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,350.0 | 12,000.0 | 2.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| integer multiply | 3 elements, int64 | 433.4 | 212.9 | 2.04× faster |
| rint | 3 elements | 415.5 | 204.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,400.0 | 10,500.0 | 2.04× faster |
| nvarray | 1,024 elements | 325.8 | 159.7 | 2.04× faster |
| rint | 1,024 elements | 795.0 | 389.5 | 2.04× faster |
| var | 3 elements | 10,300.0 | 5,034.5 | 2.05× faster |
| not equal | 1,024 elements | 691.7 | 337.9 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 468.6 | 228.9 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 410.0 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| normalize | 1,024 elements | 3,343.7 | 1,619.7 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| equal | 1,024 elements | 744.6 | 359.8 | 2.07× faster |
| expm1 | 3 elements | 428.5 | 207.0 | 2.07× faster |
| arctan | 3 elements | 409.0 | 197.5 | 2.07× faster |
| frombuffer | 3 elements | 261.0 | 126.0 | 2.07× faster |
| logical and | 1,024 elements | 1,599.9 | 772.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,620.0 | 2,710.0 | 2.07× faster |
| less equal | 1,024 elements | 729.8 | 350.9 | 2.08× faster |
| Array method: flatten | 3 elements | 285.8 | 137.3 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,540.0 | 1,220.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 3,600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| empty | 1,024 elements | 236.4 | 113.4 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,460.0 | 700.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,450.0 | 2,600.0 | 2.10× faster |
| logical or | 3 elements | 409.6 | 195.4 | 2.10× faster |
| exp | 3 elements | 432.5 | 206.0 | 2.10× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 690.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 433.5 | 206.1 | 2.10× faster |
| Array method: copy | 3 elements | 283.4 | 134.7 | 2.10× faster |
| left shift | 3 elements | 415.5 | 197.4 | 2.10× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 380.0 | 2.11× faster |
| argmax | 1,024 elements | 1,296.5 | 615.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 485.0 | 230.0 | 2.11× faster |
| subtract | 1,024 elements | 799.7 | 379.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,500.0 | 710.0 | 2.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,985.0 | 15,110.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| arcsin | 3 elements | 440.5 | 208.0 | 2.12× faster |
| integer subtract | 3 elements, int64 | 427.3 | 201.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,316.0 | 6,263.4 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 4,600.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| log10 | 3 elements | 438.5 | 205.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 3,600.0 | 2.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,175.0 | 14,085.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| radians | 3 elements | 374.5 | 174.5 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| degrees | 3 elements | 377.9 | 175.6 | 2.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,680.0 | 780.0 | 2.15× faster |
| pow | 1,024 elements | 18,148.5 | 8,423.9 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 452.9 | 210.2 | 2.15× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| power | 1,024 elements | 18,149.0 | 8,396.7 | 2.16× faster |
| fromiter | 3 elements | 657.5 | 304.0 | 2.16× faster |
| log | 3 elements | 446.0 | 206.0 | 2.17× faster |
| array | 3 elements | 401.0 | 185.1 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 6,033.1 | 2,784.6 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,750.0 | 4,500.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| log2 | 3 elements | 456.5 | 210.5 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,400.0 | 8,000.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer less | 1,024 elements, int64 | 811.8 | 372.6 | 2.18× faster |
| log1p | 3 elements | 406.0 | 186.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,750.0 | 800.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| frombuffer | 1,024 elements | 264.5 | 120.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| isinf | 1,024 elements | 778.0 | 353.0 | 2.20× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,240.0 | 560.0 | 2.21× faster |
| where(condition): 1d | 8 elements | 410.0 | 185.0 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,750.0 | 2.22× faster |
| integer greater | 1,024 elements, int64 | 819.8 | 369.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,600.0 | 2.22× faster |
| empty like | 1,024 elements | 342.0 | 154.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 225.0 | 2.22× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,080.0 | 1,380.0 | 2.23× faster |
| arctan2 | 3 elements | 453.1 | 203.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,200.0 | 7,700.0 | 2.23× faster |
| bitwise and | 3 elements | 410.7 | 183.8 | 2.23× faster |
| Output reuse: amin | 512 × 3, float64 | 16,025.0 | 7,170.0 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 850.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 31,550.0 | 14,100.0 | 2.24× faster |
| rad2deg | 3 elements | 375.9 | 167.6 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 11,900.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 430.1 | 191.4 | 2.25× faster |
| signbit | 3 elements | 446.5 | 198.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,250.0 | 2,330.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 11,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,200.0 | 8,950.0 | 2.26× faster |
| integer power | 3 elements, int64 | 433.6 | 192.1 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,650.0 | 8,700.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,700.0 | 2.26× faster |
| bitwise xor | 3 elements | 414.3 | 183.3 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 821.3 | 362.0 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 827.3 | 364.4 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,200.0 | 8,000.0 | 2.27× faster |
| isnan | 3 elements | 443.0 | 194.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| matmul | 1,024 elements | 1,068.2 | 466.4 | 2.29× faster |
| integer mod | 3 elements, int64 | 448.2 | 195.4 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,650.0 | 2.30× faster |
| Output reuse: greater equal | 512 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,650.0 | 8,100.0 | 2.30× faster |
| square | 1,024 elements | 820.0 | 355.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 650.0 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 840.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,400.0 | 11,850.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 437.1 | 188.7 | 2.32× faster |
| Output reuse: amax | 512 × 3, float64 | 16,080.0 | 6,940.0 | 2.32× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 220.0 | 2.32× faster |
| integer remainder | 3 elements, int64 | 449.9 | 194.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,600.0 | 10,600.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,850.0 | 2.32× faster |
| greater equal | 3 elements | 424.7 | 182.7 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 435.5 | 187.3 | 2.33× faster |
| integer equal | 3 elements, int64 | 432.6 | 186.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 435.2 | 186.8 | 2.33× faster |
| bitwise or | 3 elements | 431.6 | 185.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,200.0 | 10,800.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| integer less | 3 elements, int64 | 433.8 | 185.8 | 2.33× faster |
| integer pow | 1,024 elements, int64 | 2,220.0 | 948.6 | 2.34× faster |
| integer power | 1,024 elements, int64 | 2,210.2 | 943.2 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 1,600.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 1,600.0 | 2.34× faster |
| isfinite | 3 elements | 446.5 | 190.5 | 2.34× faster |
| equal | 3 elements | 442.7 | 188.8 | 2.34× faster |
| floor divide | 1,024 elements | 14,680.0 | 6,258.2 | 2.35× faster |
| integer less equal | 3 elements, int64 | 435.6 | 185.6 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,350.0 | 10,800.0 | 2.35× faster |
| logical or | 1,024 elements | 1,518.7 | 646.9 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,950.0 | 10,600.0 | 2.35× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| cumprod | 1,024 elements | 5,235.8 | 2,220.5 | 2.36× faster |
| greater | 3 elements | 428.1 | 181.0 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| ceil | 3 elements | 393.7 | 166.1 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 2,700.0 | 2.37× faster |
| logical and | 3 elements | 432.7 | 182.4 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 290.0 | 2.38× faster |
| reshape | 1,024 elements | 726.0 | 305.0 | 2.38× faster |
| not equal | 3 elements | 434.7 | 182.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,600.0 | 2.38× faster |
| less | 3 elements | 446.0 | 186.9 | 2.39× faster |
| hypot | 3 elements | 418.2 | 174.9 | 2.39× faster |
| dot | 1,024 elements | 864.3 | 360.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| isinf | 3 elements | 459.0 | 191.0 | 2.40× faster |
| bincount | 3 elements | 511.0 | 212.5 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 472.2 | 195.9 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Array method: astype | 3 elements | 388.6 | 160.8 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 460.4 | 190.3 | 2.42× faster |
| deg2rad | 3 elements | 386.1 | 159.5 | 2.42× faster |
| copy | 3 elements | 543.5 | 224.5 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer divmod | 3 elements, int64 | 1,119.0 | 460.7 | 2.43× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 3D vector component-wise division | pre-existing rows | 474.0 | 194.3 | 2.44× faster |
| round.decimals | 3 elements | 2,604.5 | 1,066.5 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| less equal | 3 elements | 447.1 | 182.9 | 2.44× faster |
| copysign | 3 elements | 454.5 | 185.5 | 2.45× faster |
| Output reuse: greater | 512 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,200.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 383.5 | 156.0 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 480.7 | 195.5 | 2.46× faster |
| nonzero | 3 elements | 606.0 | 246.0 | 2.46× faster |
| integer negative | 1,024 elements, int64 | 706.4 | 286.7 | 2.46× faster |
| multiply | 1,024 elements | 810.4 | 328.8 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,960.0 | 1,200.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,950.0 | 1,600.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| around.decimals | 3 elements | 2,636.0 | 1,066.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,900.0 | 2.47× faster |
| operator.divmod | 3 elements | 1,172.7 | 473.9 | 2.47× faster |
| floor | 3 elements | 400.4 | 161.8 | 2.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.0 | 460.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,750.0 | 2.49× faster |
| integer not equal | 1,024 elements, int64 | 799.0 | 321.1 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,250.0 | 500.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| diagonal | 32 × 32 | 730.5 | 291.5 | 2.51× faster |
| Array method: astype | 1,024 elements | 1,039.0 | 414.4 | 2.51× faster |
| Output reuse: add | 512 × 3, float64 | 1,180.0 | 470.0 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer equal | 1,024 elements, int64 | 788.7 | 311.3 | 2.53× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,065.0 | 420.0 | 2.54× faster |
| logical not | 3 elements | 366.7 | 144.6 | 2.54× faster |
| concatenate | 3 elements | 741.0 | 292.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,350.0 | 9,200.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| operator.floordiv | 3 elements | 502.0 | 197.7 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 5,000.0 | 2.54× faster |
| operator.left shift | 3 elements | 485.5 | 191.0 | 2.54× faster |
| Array method: copy | 1,024 elements | 539.5 | 212.1 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 6,410.0 | 2,520.0 | 2.54× faster |
| operator.right shift | 3 elements | 483.1 | 189.8 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| arccos | 3 elements | 397.6 | 155.2 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 10,400.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,210.0 | 470.0 | 2.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| Arguments: searchsorted right | 512 elements | 1,160.0 | 450.0 | 2.58× faster |
| Output reuse: less equal | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,500.0 | 11,400.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 484.0 | 187.0 | 2.59× faster |
| operator.matmul | 1,024 elements | 1,100.0 | 425.0 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 458.7 | 177.1 | 2.59× faster |
| nanmin | 1,024 elements, finite/NaN | 3,446.0 | 1,329.0 | 2.59× faster |
| Arguments: tobytes order | 8 × 3, float64 | 415.0 | 160.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| inner | 1,024 elements | 1,144.5 | 438.5 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| indices | 32 × 32 | 4,243.5 | 1,622.0 | 2.62× faster |
| integer operator.greater | 1,024 elements, int64 | 911.0 | 348.1 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 393.0 | 150.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| maximum | 3 elements | 431.1 | 164.2 | 2.63× faster |
| integer operator.less | 1,024 elements, int64 | 997.4 | 379.7 | 2.63× faster |
| tan | 3 elements | 385.4 | 146.6 | 2.63× faster |
| logical xor | 1,024 elements | 2,088.1 | 793.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 2,600.0 | 2.63× faster |
| fmin | 3 elements | 474.5 | 180.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,050.0 | 4,950.0 | 2.64× faster |
| transpose | 1 × 3 | 444.5 | 168.5 | 2.64× faster |
| invert | 3 elements | 383.1 | 144.9 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| positive | 3 elements | 376.7 | 142.3 | 2.65× faster |
| minimum | 3 elements | 433.9 | 163.8 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,805.0 | 1,435.0 | 2.65× faster |
| integer positive | 3 elements, int64 | 394.1 | 148.4 | 2.66× faster |
| fmax | 3 elements | 479.5 | 180.5 | 2.66× faster |
| Array method: flatten | 1,024 elements | 550.6 | 207.2 | 2.66× faster |
| Arguments: interp period | 512 elements | 21,310.0 | 8,010.0 | 2.66× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 590.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 7,100.0 | 2.66× faster |
| bitwise not | 3 elements | 382.0 | 143.5 | 2.66× faster |
| squared length | 1,024 elements | 925.2 | 347.4 | 2.66× faster |
| sin | 3 elements | 379.8 | 142.6 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 921.4 | 345.4 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 32,700.0 | 12,250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,250.0 | 10,200.0 | 2.67× faster |
| cos | 3 elements | 387.4 | 145.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 897.5 | 335.9 | 2.67× faster |
| atleast 1d | 1,024 elements | 287.5 | 107.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 8,000.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,700.0 | 2.68× faster |
| integer operator.negative | 1,024 elements, int64 | 725.1 | 270.9 | 2.68× faster |
| result type | 3 elements | 214.2 | 80.0 | 2.68× faster |
| bitwise invert | 3 elements | 385.3 | 143.8 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| transpose | 16 × 64 | 435.0 | 162.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 404.3 | 150.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 438.6 | 162.6 | 2.70× faster |
| result type | 1,024 elements | 214.8 | 79.5 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,500.0 | 10,900.0 | 2.71× faster |
| diagonal | 1 × 3 | 713.5 | 263.5 | 2.71× faster |
| Output reuse: less | 512 × 3, float64 | 1,030.0 | 380.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| interp.unordered | 1,024 elements | 37,424.0 | 13,786.5 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,250.0 | 10,400.0 | 2.72× faster |
| reshape | 3 elements | 743.0 | 273.5 | 2.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,340.0 | 860.0 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 7,000.0 | 2.73× faster |
| operator.xor | 3 elements | 487.4 | 178.6 | 2.73× faster |
| sign | 3 elements | 390.9 | 143.2 | 2.73× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,015.0 | 370.0 | 2.74× faster |
| shape | 1,024 elements | 248.5 | 90.5 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 2,360.9 | 859.8 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| shape | 3 elements | 247.5 | 89.5 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 500.7 | 181.0 | 2.77× faster |
| bitwise invert | 1,024 elements | 1,022.6 | 369.1 | 2.77× faster |
| count nonzero | 3 elements | 320.5 | 115.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,000.0 | 9,000.0 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| invert | 1,024 elements | 1,025.2 | 369.0 | 2.78× faster |
| integer minimum | 3 elements, int64 | 449.4 | 161.7 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,850.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,900.0 | 2.79× faster |
| atleast 1d | 3 elements | 301.5 | 108.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,850.0 | 7,100.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,750.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,150.0 | 7,900.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,770.0 | 630.0 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,600.0 | 9,100.0 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 482.0 | 171.3 | 2.81× faster |
| integer abs | 3 elements, int64 | 400.4 | 142.2 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,750.0 | 6,300.0 | 2.82× faster |
| column stack | 1,024 elements | 4,030.5 | 1,429.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,750.0 | 7,000.0 | 2.82× faster |
| bitwise not | 1,024 elements | 1,041.7 | 369.2 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.power | 3 elements, int64 | 495.3 | 175.1 | 2.83× faster |
| integer absolute | 3 elements, int64 | 400.7 | 141.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| nanmax | 1,024 elements, finite/NaN | 3,609.5 | 1,271.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 475.7 | 167.1 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 467.6 | 164.1 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,000.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 478.8 | 167.9 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,750.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| linspace: dtype=float64 | 512 samples | 6,830.0 | 2,385.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 480.4 | 167.5 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 4,600.0 | 2.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,850.0 | 1,690.0 | 2.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,050.0 | 3,150.0 | 2.87× faster |
| add | 1,024 elements | 793.9 | 276.3 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 507.9 | 176.5 | 2.88× faster |
| unravel index | 3 elements | 920.0 | 319.5 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer subtract | 1,024 elements, int64 | 1,142.7 | 395.9 | 2.89× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,685.0 | 2,315.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,750.0 | 950.0 | 2.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 856.7 | 295.7 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,460.0 | 500.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| concatenate | 1,024 elements | 1,448.0 | 493.5 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,690.0 | 910.0 | 2.96× faster |
| argmin | 1,024 elements | 1,341.5 | 452.5 | 2.96× faster |
| absolute | 3 elements | 397.7 | 134.0 | 2.97× faster |
| integer operator.bitwise or | 3 elements, int64 | 494.5 | 166.2 | 2.98× faster |
| array equal | 3 elements | 1,593.5 | 535.0 | 2.98× faster |
| integer operator.invert | 1,024 elements, int64 | 1,087.8 | 363.5 | 2.99× faster |
| where | 1,024 elements | 2,248.9 | 750.5 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,200.0 | 9,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,350.0 | 1,450.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| fmin.different | 3 elements | 436.5 | 145.0 | 3.01× faster |
| sqrt | 3 elements | 374.3 | 124.3 | 3.01× faster |
| abs | 3 elements | 398.5 | 132.3 | 3.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,350.0 | 780.0 | 3.01× faster |
| integer operator.equal | 1,024 elements, int64 | 863.4 | 285.7 | 3.02× faster |
| atleast 2d | 3 elements | 581.0 | 191.5 | 3.03× faster |
| frombuffer.offset | 3 elements | 557.5 | 183.5 | 3.04× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,005.0 | 330.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,900.0 | 3.05× faster |
| atleast 2d | 1,024 elements | 585.0 | 191.5 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,900.0 | 5,200.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| random.rand | 1,024 elements | 6,766.5 | 2,210.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 735.0 | 240.0 | 3.06× faster |
| negative | 3 elements | 390.6 | 127.4 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,439.0 | 468.2 | 3.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,850.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,160.6 | 376.2 | 3.09× faster |
| sort | 3 elements, non-monotonic | 966.0 | 313.0 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 561.0 | 181.5 | 3.09× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,400.0 | 5,300.0 | 3.09× faster |
| Output reuse: invert | 512 × 3, int64 | 1,270.0 | 410.0 | 3.10× faster |
| squared distance | 1,024 elements | 2,100.4 | 677.9 | 3.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D vector unary plus | pre-existing rows | 409.0 | 131.7 | 3.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 3D vector unary plus | pre-existing rows | 407.7 | 131.0 | 3.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,705.0 | 1,190.0 | 3.11× faster |
| divmod | 1,024 elements | 13,888.0 | 4,457.8 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| squeeze | 1 × 3 | 378.0 | 121.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,950.0 | 1,900.0 | 3.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,160.0 | 370.0 | 3.14× faster |
| linspace: dtype=int64 | 512 samples | 8,285.0 | 2,640.0 | 3.14× faster |
| linspace: retstep=True | 512 samples | 6,445.0 | 2,050.0 | 3.14× faster |
| Array method: prod | 3 elements | 700.5 | 222.5 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,650.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 417.0 | 132.3 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| integer operator.negative | 3 elements, int64 | 423.1 | 133.9 | 3.16× faster |
| linspace: dtype=bool | 512 samples | 7,870.0 | 2,490.0 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| bool | scalar 1,024 | 285.0 | 90.0 | 3.17× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 3 | 285.5 | 89.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 8,955.0 | 2,790.0 | 3.21× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,750.0 | 3.22× faster |
| round.decimals | 1,024 elements | 3,999.5 | 1,240.5 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,550.0 | 3.23× faster |
| flip | 3 elements | 511.5 | 158.5 | 3.23× faster |
| flip | 1,024 elements | 511.5 | 158.5 | 3.23× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| integer operator.invert | 3 elements, int64 | 421.5 | 130.5 | 3.23× faster |
| operator.divmod | 1,024 elements | 9,492.9 | 2,937.8 | 3.23× faster |
| copy | 1,024 elements | 908.5 | 280.5 | 3.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,075.0 | 640.0 | 3.24× faster |
| 2D vector absolute value | pre-existing rows | 424.3 | 130.8 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,030.0 | 1,240.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 3D vector absolute value | pre-existing rows | 427.3 | 131.4 | 3.25× faster |
| vecdot | 1,024 elements | 989.0 | 304.0 | 3.25× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,160.0 | 970.0 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 2,220.0 | 680.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| unique: return counts | 512 elements | 13,935.0 | 4,260.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| bitwise and | 1,024 elements | 1,112.8 | 337.2 | 3.30× faster |
| take | 1,024 elements | 4,590.5 | 1,391.0 | 3.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 215.0 | 3.30× faster |
| around.decimals | 1,024 elements | 4,121.0 | 1,247.0 | 3.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,245.0 | 980.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 72,100.0 | 21,750.0 | 3.31× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,250.0 | 4,600.0 | 3.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,650.0 | 1,100.0 | 3.32× faster |
| integer multiply | 1,024 elements, int64 | 1,136.3 | 341.1 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,650.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,500.0 | 750.0 | 3.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,340.0 | 2,195.0 | 3.34× faster |
| bitwise or | 1,024 elements | 1,132.8 | 338.6 | 3.35× faster |
| bitwise xor | 1,024 elements | 1,099.7 | 328.2 | 3.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,690.0 | 1,100.0 | 3.35× faster |
| Arguments: index range | 512 × 3, float64 | 30,460.0 | 9,080.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,580.0 | 470.0 | 3.36× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,245.0 | 370.0 | 3.36× faster |
| Array method: all | 1,024 elements | 2,640.5 | 784.6 | 3.37× faster |
| fromiter | 1,024 elements | 16,915.0 | 5,025.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| bincount | 1,024 elements | 1,608.0 | 477.0 | 3.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,750.0 | 3.37× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,585.0 | 470.0 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 400.0 | 3.38× faster |
| arange | 3 elements | 465.0 | 137.5 | 3.38× faster |
| Array method: min | 3 elements | 703.2 | 207.8 | 3.38× faster |
| isneginf | 1,024 elements | 2,393.0 | 704.5 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,350.0 | 3.41× faster |
| integer divmod | 1,024 elements, int64 | 9,821.1 | 2,881.8 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 220.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,410.0 | 705.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 424.3 | 123.5 | 3.44× faster |
| eye | 32 × 32 | 1,583.5 | 459.5 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,490.0 | 720.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,858.0 | 536.5 | 3.46× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 348.0 | 100.0 | 3.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| random.uniform | 1,024 elements | 8,737.0 | 2,503.0 | 3.49× faster |
| isclose | 1,024 elements | 20,332.5 | 5,816.5 | 3.50× faster |
| array equal | 1,024 elements | 2,355.5 | 673.5 | 3.50× faster |
| count nonzero | 1,024 elements | 1,063.5 | 304.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,000.0 | 3.50× faster |
| fliplr | 1,024 elements | 451.5 | 129.0 | 3.50× faster |
| integer add | 1,024 elements, int64 | 1,118.6 | 319.4 | 3.50× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,295.4 | 369.5 | 3.51× faster |
| vstack | 3 elements | 2,469.0 | 703.5 | 3.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,202.5 | 2,335.9 | 3.51× faster |
| array equiv | 1,024 elements | 2,776.0 | 789.0 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 991.7 | 281.8 | 3.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,025.0 | 575.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 360.0 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,050.0 | 3.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,180.0 | 900.0 | 3.53× faster |
| vstack | 1,024 elements | 3,460.0 | 978.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 390.0 | 3.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,265.0 | 2,050.0 | 3.54× faster |
| Array method: sum | 1,024 elements | 991.6 | 279.8 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| array equiv | 3 elements | 2,084.5 | 587.5 | 3.55× faster |
| operator.floordiv | 1,024 elements | 8,299.2 | 2,337.2 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 951.4 | 267.3 | 3.56× faster |
| 3D vector negation | pre-existing rows | 419.2 | 117.6 | 3.56× faster |
| random.rand | 3 elements | 616.0 | 172.5 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,040.4 | 291.3 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,023.3 | 286.4 | 3.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,540.0 | 1,550.0 | 3.57× faster |
| Array method: max | 3 elements | 737.5 | 206.2 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,450.0 | 1,800.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,600.0 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 989.5 | 276.0 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,005.0 | 280.0 | 3.59× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,026.9 | 285.8 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,750.0 | 1,600.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,750.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| linspace: endpoint=False | 512 samples | 5,415.0 | 1,500.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D vector negation | pre-existing rows | 417.9 | 115.6 | 3.62× faster |
| fliplr | 3 elements | 450.5 | 124.5 | 3.62× faster |
| sign | 1,024 elements | 1,514.4 | 418.3 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,595.0 | 440.0 | 3.62× faster |
| cumsum | 1,024 elements | 4,327.5 | 1,189.5 | 3.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,530.0 | 420.0 | 3.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,810.0 | 770.0 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 1,300.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 996.2 | 272.4 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,000.0 | 4,100.0 | 3.66× faster |
| eye | 2 × 2 | 1,355.5 | 370.5 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,540.0 | 420.0 | 3.67× faster |
| trace | 32 × 32 | 1,253.5 | 341.5 | 3.67× faster |
| Output reuse: round | 512 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| Output reuse: sum | 512 × 3, float64 | 7,350.0 | 2,000.0 | 3.67× faster |
| column stack | 3 elements | 2,332.0 | 632.5 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,850.0 | 3.69× faster |
| diag | 32 elements | 1,724.0 | 467.0 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,650.0 | 3,400.0 | 3.72× faster |
| diff | 3 elements | 2,187.5 | 587.0 | 3.73× faster |
| diag | 3 elements | 1,348.0 | 361.5 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| ptp | 1,024 elements | 3,042.5 | 813.5 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,031.9 | 275.8 | 3.74× faster |
| moveaxis | 16 × 64 | 2,535.0 | 676.5 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,006.8 | 268.6 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Arguments: take clip | 8 × 3, float64 | 1,295.0 | 345.0 | 3.75× faster |
| operator.xor | 1,024 elements | 1,246.9 | 331.2 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,500.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,004.7 | 266.0 | 3.78× faster |
| divmod | 3 elements | 1,182.8 | 312.8 | 3.78× faster |
| flatnonzero | 3 elements | 1,184.5 | 313.0 | 3.78× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,366.0 | 8,810.8 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| moveaxis | 1 × 3 | 2,550.5 | 672.5 | 3.79× faster |
| ix  | 1,024 elements | 2,199.1 | 579.6 | 3.79× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 988.3 | 259.5 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,033.4 | 271.2 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,550.0 | 3,550.0 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,520.0 | 920.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,950.0 | 3,900.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,880.0 | 490.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 1,900.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,006.4 | 261.5 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| positive | 1,024 elements | 820.8 | 213.0 | 3.85× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,206.8 | 313.1 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,950.0 | 1,800.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,052.7 | 272.5 | 3.86× faster |
| int64 | scalar 3 | 330.5 | 85.5 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,500.0 | 3.87× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,760.0 | 455.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,022.4 | 264.1 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| Array method: any | 3 elements | 1,426.5 | 368.0 | 3.88× faster |
| intp | scalar 3 | 337.5 | 87.0 | 3.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,950.0 | 760.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,044.4 | 268.9 | 3.88× faster |
| amax | 1,024 elements | 1,602.1 | 411.9 | 3.89× faster |
| ix  | 3 elements | 2,198.0 | 564.6 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,300.0 | 4,700.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| amin | 1,024 elements | 1,595.3 | 409.1 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,400.0 | 3.91× faster |
| allclose | 1,024 elements | 22,779.0 | 5,809.5 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,400.0 | 3.93× faster |
| intp | scalar 1,024 | 338.0 | 86.0 | 3.93× faster |
| arange | 1,024 elements | 806.0 | 205.0 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.0 | 920.0 | 3.93× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,810.0 | 1,730.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| integer operator.add | 1,024 elements, int64 | 1,226.4 | 311.2 | 3.94× faster |
| Array protocol: iter | 1,024 int64 elements | 33,254.0 | 8,437.2 | 3.94× faster |
| identity | 2 × 2 | 1,593.0 | 403.5 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,000.0 | 3.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 830.0 | 210.0 | 3.95× faster |
| int64 | scalar 1,024 | 330.5 | 83.5 | 3.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,455.0 | 3,395.0 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,550.0 | 1,400.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,000.0 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,950.0 | 1,500.0 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 1,190.0 | 300.0 | 3.97× faster |
| unique: return index | 512 elements | 16,375.0 | 4,125.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,700.0 | 3,700.0 | 3.97× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 320.0 | 4.00× faster |
| Output reuse: less | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| Output reuse: greater | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| identity | 32 × 32 | 2,131.5 | 532.5 | 4.00× faster |
| stack | 1,024 elements | 3,325.4 | 829.6 | 4.01× faster |
| isposinf | 1,024 elements | 3,027.0 | 754.5 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.0 | 3,300.0 | 4.02× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 580.0 | 4.02× faster |
| clip | 1,024 elements | 2,826.8 | 703.3 | 4.02× faster |
| Array protocol: iter | 3 int64 elements | 603.3 | 150.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 3,850.0 | 4.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,585.0 | 890.0 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 1,600.0 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,450.0 | 1,600.0 | 4.03× faster |
| distance | 1,024 elements | 2,969.5 | 736.1 | 4.03× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,695.0 | 420.0 | 4.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 680.0 | 4.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,319.8 | 325.9 | 4.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,000.0 | 3,700.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,250.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| take | 3 elements | 1,124.5 | 276.5 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 1,450.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,450.0 | 600.0 | 4.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,200.0 | 4.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.0 | 330.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,000.0 | 4.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,600.0 | 390.0 | 4.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 865.9 | 210.4 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 3,100.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| broadcast arrays | 3 elements | 1,472.5 | 354.5 | 4.15× faster |
| ravel multi index | 3 elements | 1,130.0 | 272.0 | 4.15× faster |
| determinant | 32 × 32 | 11,125.5 | 2,670.4 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,200.0 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,110.0 | 4.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 500.0 | 4.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 2,900.0 | 4.21× faster |
| expand dims | 1,024 elements | 1,574.0 | 374.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,600.0 | 4.22× faster |
| 2D vector addition | existing row, tuple as right operand | 778.4 | 184.5 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 780.9 | 185.0 | 4.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 21,950.0 | 5,200.0 | 4.22× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,210.0 | 760.0 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,270.0 | 1,010.0 | 4.23× faster |
| integer positive | 1,024 elements, int64 | 934.6 | 221.0 | 4.23× faster |
| rollaxis | 1 × 3 | 806.0 | 190.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,000.0 | 3,300.0 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| trace | 1 × 3 | 1,284.0 | 302.0 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,805.0 | 1,835.0 | 4.25× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,490.0 | 350.0 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,365.0 | 320.0 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| broadcast arrays | 1,024 elements | 1,498.0 | 350.5 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| linalg.det | 32 × 32 | 11,467.0 | 2,672.1 | 4.29× faster |
| cross | 1,024 × 3 | 26,433.5 | 6,153.3 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 3,700.0 | 4.30× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,680.0 | 390.0 | 4.31× faster |
| rollaxis | 16 × 64 | 819.0 | 190.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,495.0 | 1,040.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,800.0 | 3,400.0 | 4.35× faster |
| copysign | 1,024 elements | 2,953.0 | 677.5 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as right operand | 778.3 | 178.4 | 4.36× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| Array protocol: contains | 1,024 int64 elements | 2,362.8 | 540.5 | 4.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 777.7 | 177.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 773.8 | 176.5 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 3,600.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,000.0 | 4.40× faster |
| Output reuse: right shift | 8 × 3, int64 | 880.0 | 200.0 | 4.40× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 812.4 | 183.8 | 4.42× faster |
| 2D vector addition | existing row, tuple as left operand | 779.6 | 176.3 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,910.0 | 430.0 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 900.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,450.0 | 1,450.0 | 4.45× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 774.6 | 174.1 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.0 | 1,200.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 2,150.0 | 4.47× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,030.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,700.0 | 4.47× faster |
| meshgrid | two 32-element vectors | 14,408.0 | 3,222.5 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 818.0 | 182.4 | 4.48× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,700.0 | 4.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,700.0 | 4.49× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,515.0 | 560.0 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 815.3 | 181.5 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,950.0 | 1,100.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| integer divide | 3 elements, int64 | 1,002.9 | 222.6 | 4.51× faster |
| 3D vector addition | existing row, tuple as right operand | 846.5 | 187.2 | 4.52× faster |
| diff | 1,024 elements | 3,101.0 | 685.5 | 4.52× faster |
| Output reuse: left shift | 8 × 3, int64 | 860.0 | 190.0 | 4.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,700.0 | 4.53× faster |
| rad2deg | 1,024 elements | 2,002.2 | 441.8 | 4.53× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,905.0 | 420.0 | 4.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,770.0 | 390.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as left operand | 813.1 | 179.1 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 811.0 | 178.5 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 819.0 | 179.9 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 770.7 | 169.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,800.0 | 4.56× faster |
| degrees | 1,024 elements | 2,137.3 | 467.8 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,745.0 | 600.0 | 4.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,550.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,300.0 | 4,650.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,000.0 | 4,800.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,800.0 | 4.58× faster |
| integer true divide | 3 elements, int64 | 1,021.1 | 222.6 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,350.0 | 4.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,500.0 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,400.0 | 4,650.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 1,400.0 | 4.61× faster |
| outer | 1,024 elements | 17,211.5 | 3,730.5 | 4.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 2,600.0 | 4.62× faster |
| expand dims | 3 elements | 1,593.5 | 345.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: stack | 8 × 3, float64 | 3,100.0 | 670.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,600.0 | 2,500.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| around | 1,024 elements | 1,642.5 | 353.5 | 4.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,600.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,600.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 4,900.0 | 4.67× faster |
| full like | 3 elements | 1,138.5 | 243.5 | 4.68× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 811.4 | 173.3 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,600.0 | 4.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,750.0 | 800.0 | 4.69× faster |
| full | 3 elements | 833.5 | 177.5 | 4.70× faster |
| round | 1,024 elements | 1,562.7 | 332.7 | 4.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 1,700.0 | 4.71× faster |
| vecdot | 3 elements | 902.5 | 191.0 | 4.73× faster |
| interp | 3 elements | 1,072.5 | 226.5 | 4.74× faster |
| interp.unordered | 3 elements | 985.0 | 208.0 | 4.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 28,450.0 | 6,000.0 | 4.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,775.0 | 2,270.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,550.0 | 4,750.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,850.0 | 4,600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| stack | 3 elements | 2,521.2 | 530.6 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| integer operator.positive | 1,024 elements, int64 | 980.6 | 204.9 | 4.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,000.0 | 1,670.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,250.0 | 1,300.0 | 4.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,700.0 | 4,500.0 | 4.82× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,195.0 | 455.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: var ddof | 512 × 3, float64 | 26,700.0 | 5,510.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| all | 1,024 elements | 3,374.7 | 695.6 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 455.0 | 4.86× faster |
| nonzero | 1,024 elements | 4,676.5 | 962.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,560.0 | 320.0 | 4.88× faster |
| matmul | 3 elements | 906.3 | 185.8 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,350.0 | 4.89× faster |
| prod | 1,024 elements | 2,604.5 | 532.5 | 4.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,500.0 | 4.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| full like | 1,024 elements | 1,434.0 | 291.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| broadcast shapes | 3 elements | 1,430.5 | 289.5 | 4.94× faster |
| broadcast shapes | 1,024 elements | 1,431.5 | 289.5 | 4.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,900.0 | 4.95× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,080.0 | 420.0 | 4.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,005.0 | 2,020.0 | 4.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,800.0 | 4,400.0 | 4.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,270.0 | 660.0 | 4.95× faster |
| searchsorted | 1,024 elements | 15,731.0 | 3,162.5 | 4.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,670.0 | 5,760.0 | 4.98× faster |
| flatnonzero | 1,024 elements | 5,202.0 | 1,044.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.0 | 4,700.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,265.0 | 1,650.0 | 5.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,300.0 | 5.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,300.0 | 5.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,100.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 800.0 | 5.06× faster |
| full | 1,024 elements | 1,169.5 | 231.0 | 5.06× faster |
| Output reuse: std | 512 × 3, float64 | 30,735.0 | 6,060.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,400.0 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,300.0 | 5.13× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,350.0 | 2,400.0 | 5.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,650.0 | 4,400.0 | 5.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,555.0 | 690.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 6,260.0 | 1,210.0 | 5.17× faster |
| broadcast to | 1,024 elements | 2,527.5 | 488.0 | 5.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,910.0 | 1,910.0 | 5.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 1,300.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| where | 3 elements | 981.5 | 188.4 | 5.21× faster |
| broadcast to | 3 elements | 2,480.0 | 476.0 | 5.21× faster |
| Output reuse: var | 512 × 3, float64 | 29,305.0 | 5,615.0 | 5.22× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,970.0 | 1,910.0 | 5.22× faster |
| Arguments: var correction | 512 × 3, float64 | 29,055.0 | 5,560.0 | 5.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 210.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| in-place mod | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 810.0 | 5.29× faster |
| searchsorted | 3 elements | 1,138.0 | 215.0 | 5.29× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,090.0 | 4,170.0 | 5.30× faster |
| Output reuse: mean | 512 × 3, float64 | 10,725.0 | 2,020.0 | 5.31× faster |
| right shift | 1,024 elements | 2,055.4 | 385.8 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,900.0 | 5.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,800.0 | 5,730.0 | 5.38× faster |
| Arguments: std correction | 512 × 3, float64 | 30,025.0 | 5,580.0 | 5.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,450.0 | 640.0 | 5.39× faster |
| hypot | 1,024 elements | 5,226.4 | 969.2 | 5.39× faster |
| integer operator.true divide | 3 elements, int64 | 1,072.9 | 198.8 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| operator.right shift | 1,024 elements | 2,075.6 | 383.1 | 5.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.0 | 630.0 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,660.0 | 490.0 | 5.43× faster |
| Arguments: unique equal nan | 512 elements | 14,990.0 | 2,755.0 | 5.44× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,250.0 | 2,800.0 | 5.45× faster |
| Array protocol: repr | 1,024 int64 elements | 33,141.0 | 6,072.8 | 5.46× faster |
| fabs | 1,024 elements | 2,741.5 | 502.0 | 5.46× faster |
| Output reuse: prod | 512 × 3, float64 | 6,700.0 | 1,225.0 | 5.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,700.0 | 5.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,700.0 | 5.52× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,845.0 | 5,400.0 | 5.53× faster |
| integer operator.matmul | 3 elements, int64 | 941.4 | 170.3 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 1,700.0 | 5.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,825.0 | 510.0 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,100.0 | 5.55× faster |
| Output reuse: radians | 512 × 3, float64 | 2,720.0 | 490.0 | 5.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| argmin | 3 elements | 1,095.0 | 197.0 | 5.56× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,515.0 | 1,170.0 | 5.57× faster |
| repeat | 3 elements | 1,163.0 | 208.0 | 5.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,580.0 | 640.0 | 5.59× faster |
| hstack | 1,024 elements | 2,506.9 | 448.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: stack | 512 × 3, float64 | 8,190.0 | 1,460.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 1,700.0 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,276.0 | 224.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,700.0 | 5.71× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,770.0 | 660.0 | 5.71× faster |
| argmax | 3 elements | 1,079.5 | 187.0 | 5.77× faster |
| interp | 1,024 elements | 8,223.0 | 1,420.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,435.0 | 760.0 | 5.84× faster |
| left shift | 1,024 elements | 1,656.2 | 283.7 | 5.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,350.0 | 1,600.0 | 5.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,700.0 | 5.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,050.0 | 2,230.0 | 5.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,800.0 | 5.86× faster |
| Array method: sum | 3 elements | 668.5 | 113.7 | 5.88× faster |
| random.randint | 1,024 elements | 11,770.5 | 2,000.0 | 5.89× faster |
| Array method: mean | 1,024 elements | 2,873.0 | 488.0 | 5.89× faster |
| 2D vector cross product | pre-existing rows | 484.4 | 81.7 | 5.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,200.0 | 530.0 | 6.04× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,650.0 | 1,100.0 | 6.05× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,790.0 | 1,285.0 | 6.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,687.0 | 4,230.5 | 6.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,160.0 | 520.0 | 6.08× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 200.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,700.0 | 6.11× faster |
| sum | 1,024 elements | 1,750.4 | 284.0 | 6.16× faster |
| ravel multi index | 1,024 elements | 6,292.0 | 1,020.0 | 6.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,480.0 | 1,050.0 | 6.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,900.0 | 3,380.0 | 6.18× faster |
| array split | 1,024 elements | 7,449.5 | 1,202.5 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| Output reuse: round | 8 × 3, float64 | 1,120.0 | 180.0 | 6.22× faster |
| around | 3 elements | 1,146.0 | 184.0 | 6.23× faster |
| meshgrid | two 3-element vectors | 12,915.0 | 2,072.5 | 6.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,450.0 | 2,800.0 | 6.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 250.0 | 6.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,405.0 | 705.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| deg2rad | 1,024 elements | 1,972.3 | 314.6 | 6.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,455.0 | 1,025.0 | 6.30× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,960.0 | 2,850.0 | 6.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,573.5 | 3,423.0 | 6.30× faster |
| Output reuse: amin | 8 × 3, float64 | 2,270.0 | 360.0 | 6.31× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,750.0 | 11,525.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| operator.left shift | 1,024 elements | 1,787.3 | 282.2 | 6.33× faster |
| array | 1,024 elements | 36,079.0 | 5,696.2 | 6.33× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 205.0 | 6.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 2,800.0 | 6.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,415.0 | 690.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 1,000.0 | 6.40× faster |
| array split | 3 elements | 6,423.5 | 999.5 | 6.43× faster |
| Output reuse: amax | 8 × 3, float64 | 2,250.0 | 350.0 | 6.43× faster |
| split | 1,024 elements | 8,282.0 | 1,286.5 | 6.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,800.0 | 590.0 | 6.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,400.0 | 1,600.0 | 6.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,450.0 | 990.0 | 6.52× faster |
| split | 3 elements | 7,263.5 | 1,114.5 | 6.52× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,960.0 | 3,040.0 | 6.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,165.0 | 11,140.0 | 6.57× faster |
| radians | 1,024 elements | 1,997.9 | 304.0 | 6.57× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 850.0 | 6.59× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,910.0 | 9,690.0 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,645.0 | 4,485.0 | 6.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,250.0 | 1,700.0 | 6.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,550.0 | 2,800.0 | 6.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,100.0 | 6.64× faster |
| Array method: all | 3 elements | 1,390.7 | 209.5 | 6.64× faster |
| operator.matmul | 3 elements | 970.0 | 146.0 | 6.64× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,600.0 | 6.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,000.0 | 3,000.0 | 6.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,355.0 | 500.0 | 6.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| nansum | 1,024 elements, finite/NaN | 10,257.5 | 1,519.5 | 6.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,000.0 | 10,040.0 | 6.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,500.0 | 3,600.0 | 6.81× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 210.0 | 6.81× faster |
| argwhere | 1,024 elements | 7,362.4 | 1,078.9 | 6.82× faster |
| std | 1,024 elements | 13,135.0 | 1,912.5 | 6.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,900.0 | 2,600.0 | 6.88× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,415.0 | 930.0 | 6.90× faster |
| zeros like: dtype=float | 512 elements | 1,455.0 | 210.0 | 6.93× faster |
| Array method: mean | 3 elements | 2,404.5 | 345.5 | 6.96× faster |
| Array method: any | 1,024 elements | 2,568.0 | 368.0 | 6.98× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,200.0 | 315.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 860.0 | 7.14× faster |
| inner | 3 elements | 1,005.0 | 140.5 | 7.15× faster |
| Arguments: unique options | 512 elements | 34,140.0 | 4,740.0 | 7.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,490.0 | 900.0 | 7.21× faster |
| isposinf | 3 elements | 1,996.5 | 276.5 | 7.22× faster |
| ones | 1,024 elements | 1,358.0 | 188.0 | 7.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,850.0 | 670.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| cos | 1,024 elements | 4,098.2 | 565.2 | 7.25× faster |
| zeros like | 1,024 elements | 1,411.8 | 192.5 | 7.33× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,050.0 | 3,000.0 | 7.35× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,750.0 | 4,580.0 | 7.37× faster |
| ones like | 1,024 elements | 1,541.5 | 208.5 | 7.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,670.0 | 360.0 | 7.42× faster |
| Output reuse: sum | 8 × 3, float64 | 2,080.0 | 280.0 | 7.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 326,935.0 | 43,965.0 | 7.44× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,900.0 | 3,600.0 | 7.47× faster |
| ones like | 3 elements | 1,250.0 | 167.0 | 7.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,890.0 | 650.0 | 7.52× faster |
| sin | 1,024 elements | 4,155.6 | 552.1 | 7.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,390.0 | 450.0 | 7.53× faster |
| prod | 3 elements | 1,408.0 | 185.5 | 7.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,020.0 | 660.0 | 7.61× faster |
| cumsum | 3 elements | 1,606.0 | 210.0 | 7.65× faster |
| round | 3 elements | 1,091.2 | 142.5 | 7.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,520.0 | 850.0 | 7.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,550.0 | 3,200.0 | 7.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,550.0 | 3,200.0 | 7.67× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,380.0 | 440.0 | 7.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,385.0 | 950.0 | 7.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,200.0 | 3,100.0 | 7.81× faster |
| Output reuse: prod | 8 × 3, float64 | 2,030.0 | 260.0 | 7.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,900.0 | 7.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 1,900.0 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 900.0 | 8.00× faster |
| ones | 3 elements | 969.3 | 121.1 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,200.0 | 8.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,850.0 | 600.0 | 8.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,060.0 | 620.0 | 8.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 220.0 | 8.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,970.0 | 240.0 | 8.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,000.0 | 2,920.0 | 8.22× faster |
| isneginf | 3 elements | 1,530.5 | 186.0 | 8.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| indices | 2 × 2 | 2,934.0 | 355.0 | 8.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,395.0 | 410.0 | 8.28× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,070.0 | 610.0 | 8.31× faster |
| Arguments: interp period | 8 elements | 11,410.0 | 1,370.0 | 8.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.0 | 200.0 | 8.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,190.0 | 260.0 | 8.42× faster |
| zeros like | 3 elements | 1,126.2 | 131.0 | 8.60× faster |
| random.uniform | 3 elements | 1,968.5 | 228.0 | 8.63× faster |
| any | 3 elements | 2,212.5 | 256.0 | 8.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 450.0 | 8.67× faster |
| hstack | 3 elements | 1,740.3 | 200.2 | 8.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,000.0 | 230.0 | 8.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| mean | 1,024 elements | 3,435.5 | 392.0 | 8.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,480.0 | 615.0 | 8.91× faster |
| repeat | 1,024 elements | 7,061.5 | 791.5 | 8.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 160.0 | 8.94× faster |
| clip | 3 elements | 2,162.2 | 241.8 | 8.94× faster |
| outer | 3 elements | 2,318.0 | 259.0 | 8.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,260.0 | 250.0 | 9.04× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,735.0 | 190.0 | 9.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,920.0 | 210.0 | 9.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,510.0 | 600.0 | 9.18× faster |
| linspace | 1,024 elements | 6,717.7 | 725.7 | 9.26× faster |
| Output reuse: any | 8 × 3, float64 | 2,320.0 | 250.0 | 9.28× faster |
| diagflat | 32 elements | 5,115.5 | 549.5 | 9.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,970.0 | 210.0 | 9.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,050.0 | 3,180.0 | 9.45× faster |
| unique: return index | 8 elements | 5,800.0 | 610.0 | 9.51× faster |
| dot | 3 elements | 763.8 | 80.1 | 9.54× faster |
| 3D vector dot product | pre-existing rows | 759.0 | 79.3 | 9.57× faster |
| amin | 3 elements | 1,329.8 | 138.5 | 9.60× faster |
| amax | 3 elements | 1,318.5 | 137.0 | 9.62× faster |
| 2D vector dot product | pre-existing rows | 759.5 | 78.6 | 9.66× faster |
| ptp | 3 elements | 2,489.5 | 256.0 | 9.72× faster |
| tile | 1,024 elements | 3,645.5 | 374.5 | 9.73× faster |
| Output reuse: take | 512 × 3, float64 | 6,330.0 | 650.0 | 9.74× faster |
| linspace: dtype=int64 | 8 samples | 6,930.0 | 705.0 | 9.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,800.0 | 2,500.0 | 9.92× faster |
| interp.periodic | 3 elements | 10,760.0 | 1,074.5 | 10.01× faster |
| tan | 1,024 elements | 6,036.2 | 597.2 | 10.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 2,500.0 | 10.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,595.0 | 550.0 | 10.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,850.0 | 470.0 | 10.32× faster |
| cumprod | 3 elements | 1,559.5 | 150.4 | 10.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,335.0 | 1,960.0 | 10.38× faster |
| arccos | 1,024 elements | 6,501.3 | 626.6 | 10.38× faster |
| Output reuse: all | 512 × 3, float64 | 9,960.0 | 950.0 | 10.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,580.0 | 620.0 | 10.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,975.0 | 5,180.0 | 10.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,425.0 | 2,010.0 | 10.66× faster |
| linspace: dtype=float64 | 8 samples | 6,145.0 | 575.0 | 10.69× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,355.0 | 220.0 | 10.70× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,800.0 | 540.0 | 10.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,845.0 | 170.0 | 10.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,910.0 | 1,920.0 | 10.89× faster |
| sum | 3 elements | 1,376.6 | 126.4 | 10.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,180.0 | 200.0 | 10.90× faster |
| linspace: dtype=bool | 8 samples | 6,460.0 | 590.0 | 10.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,560.0 | 5,310.0 | 11.03× faster |
| diagflat | 3 elements | 4,765.5 | 430.0 | 11.08× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,735.0 | 5,560.0 | 11.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,680.0 | 5,010.0 | 11.11× faster |
| 2D vector squared length | pre-existing rows | 773.8 | 68.4 | 11.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,750.0 | 1,300.0 | 11.35× faster |
| unique: axis=0, return counts | 512 × 2 | 228,575.0 | 20,050.0 | 11.40× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,120.0 | 5,210.0 | 11.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,200.0 | 4,600.0 | 11.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,680.0 | 5,140.0 | 11.61× faster |
| squared length | 3 elements | 838.1 | 71.9 | 11.66× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,510.0 | 5,095.0 | 11.68× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,070.0 | 5,050.0 | 11.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,600.0 | 11.76× faster |
| 3D vector squared length | pre-existing rows | 818.2 | 69.5 | 11.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,500.0 | 380.0 | 11.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,660.0 | 390.0 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| linspace: retstep=True | 8 samples | 5,520.0 | 450.0 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,560.0 | 290.0 | 12.28× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,575.0 | 290.0 | 12.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,400.0 | 12.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,850.0 | 2,000.0 | 12.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,850.0 | 1,100.0 | 12.59× faster |
| nansum | 3 elements, finite/NaN | 4,535.5 | 360.0 | 12.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 1,000.0 | 12.60× faster |
| unique: axis=0, return index | 512 × 2 | 248,250.0 | 19,640.0 | 12.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,400.0 | 12.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,670.0 | 210.0 | 12.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 1,200.0 | 12.83× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,215.0 | 560.0 | 12.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 1,800.0 | 12.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,940.0 | 1,385.0 | 12.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 277,730.0 | 21,095.0 | 13.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,900.0 | 2,100.0 | 13.29× faster |
| mean | 3 elements | 2,964.5 | 222.0 | 13.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,100.0 | 1,800.0 | 13.39× faster |
| linspace: endpoint=False | 8 samples | 5,055.0 | 375.0 | 13.48× faster |
| unravel index | 1,024 elements | 15,401.5 | 1,130.5 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 1,150.0 | 13.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,780.0 | 270.0 | 14.00× faster |
| any | 1,024 elements | 3,594.0 | 256.5 | 14.01× faster |
| random.seed | seed value | 1,316.5 | 93.5 | 14.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 900.0 | 14.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,300.0 | 800.0 | 14.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 1,000.0 | 14.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 300.0 | 14.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,500.0 | 1,150.0 | 14.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,200.0 | 14.50× faster |
| all | 3 elements | 2,084.8 | 142.9 | 14.59× faster |
| tile | 3 elements | 3,091.0 | 207.5 | 14.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,040.0 | 3,910.0 | 15.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,675.0 | 3,875.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,060.0 | 1,780.0 | 15.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,350.0 | 3,820.0 | 15.54× faster |
| 3D vector distance | pre-existing rows | 2,145.5 | 136.7 | 15.69× faster |
| distance | 3 elements | 2,150.9 | 137.0 | 15.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,100.0 | 15.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,220.0 | 3,745.0 | 15.81× faster |
| 2D vector distance | pre-existing rows | 2,132.1 | 133.9 | 15.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,800.0 | 800.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,800.0 | 800.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 800.0 | 16.12× faster |
| argwhere | 3 elements | 2,475.0 | 152.8 | 16.20× faster |
| linalg.norm | 3 elements | 1,482.0 | 91.2 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,150.0 | 800.0 | 16.44× faster |
| 3D vector length (norm) | pre-existing rows | 1,491.4 | 90.7 | 16.44× faster |
| linalg.det | 3 × 3 | 3,083.0 | 186.7 | 16.51× faster |
| 2D vector length (norm) | pre-existing rows | 1,468.7 | 88.8 | 16.54× faster |
| determinant | 3 × 3 | 3,114.4 | 186.5 | 16.70× faster |
| 3D vector squared distance | pre-existing rows | 1,434.6 | 85.8 | 16.72× faster |
| Output reuse: mean | 8 × 3, float64 | 4,690.0 | 280.0 | 16.75× faster |
| squared distance | 3 elements | 1,453.2 | 86.1 | 16.88× faster |
| Output reuse: any | 512 × 3, float64 | 9,650.0 | 570.0 | 16.93× faster |
| 2D vector squared distance | pre-existing rows | 1,422.6 | 83.3 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| random.randint | 3 elements | 4,864.0 | 279.0 | 17.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,170.0 | 180.0 | 17.61× faster |
| roll | 1,024 elements | 9,744.0 | 553.0 | 17.62× faster |
| Output reuse: var | 8 × 3, float64 | 11,565.0 | 650.0 | 17.79× faster |
| unique | 1,024 elements | 14,270.5 | 798.6 | 17.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 300.0 | 18.00× faster |
| in-place mod | 1,024 elements | 9,100.0 | 500.0 | 18.20× faster |
| normalize | 3 elements | 2,443.1 | 128.4 | 19.03× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,815.0 | 200.0 | 19.08× faster |
| nanmin | 3 elements, finite/NaN | 3,061.5 | 159.5 | 19.19× faster |
| nanmax | 3 elements, finite/NaN | 2,980.0 | 155.0 | 19.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 600.0 | 19.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,550.0 | 700.0 | 19.36× faster |
| 3D vector normalization | pre-existing rows | 2,488.7 | 127.7 | 19.49× faster |
| Output reuse: std | 8 × 3, float64 | 11,910.0 | 610.0 | 19.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,485.0 | 2,875.0 | 19.65× faster |
| 2D vector normalization | pre-existing rows | 2,466.7 | 124.4 | 19.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,100.0 | 700.0 | 20.14× faster |
| unique: return counts | 8 elements | 10,545.0 | 520.0 | 20.28× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 72,060.0 | 3,530.0 | 20.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,335.0 | 750.0 | 20.45× faster |
| roll | 3 elements | 8,712.5 | 424.5 | 20.52× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,500.0 | 600.0 | 20.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,550.0 | 600.0 | 20.92× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,655.0 | 790.0 | 21.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,730.0 | 220.0 | 21.50× faster |
| linspace | 3 elements | 5,374.3 | 249.1 | 21.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,470.0 | 530.0 | 21.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,175.0 | 280.0 | 22.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,250.0 | 600.0 | 22.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,520.0 | 2,480.0 | 22.39× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,050.0 | 3,550.0 | 22.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,230.0 | 3,290.0 | 22.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,590.0 | 865.0 | 22.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,040.0 | 2,430.0 | 22.65× faster |
| Arguments: unique equal nan | 8 elements | 10,560.0 | 460.0 | 22.96× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,020.0 | 2,450.0 | 23.27× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,655.0 | 3,380.0 | 23.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,950.0 | 500.0 | 23.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,350.0 | 600.0 | 23.92× faster |
| Arguments: var correction | 8 × 3, float64 | 11,315.0 | 470.0 | 24.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,020.0 | 485.0 | 24.78× faster |
| Arguments: unique options | 8 elements | 20,495.0 | 810.0 | 25.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,395.0 | 440.0 | 25.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,510.0 | 440.0 | 26.16× faster |
| Array protocol: contains | 3 int64 elements | 1,787.8 | 68.1 | 26.25× faster |
| Arguments: std correction | 8 × 3, float64 | 11,755.0 | 445.0 | 26.42× faster |
| unique | 3 elements | 7,800.0 | 283.2 | 27.54× faster |
| isclose | 3 elements | 15,619.5 | 434.5 | 35.95× faster |
| std | 3 elements | 10,888.0 | 299.0 | 36.41× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,515.0 | 970.0 | 46.92× faster |
| unique: axis=0, return index | 8 × 2 | 34,220.0 | 630.0 | 54.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,640.0 | 890.0 | 58.02× faster |
| unique: axis=0, return counts | 8 × 2 | 40,615.0 | 640.0 | 63.46× faster |
| allclose | 3 elements | 17,751.5 | 265.5 | 66.86× faster |
| cross | 3 elements | 17,411.5 | 137.4 | 126.72× faster |
| 3D vector cross product | pre-existing rows | 19,147.0 | 136.7 | 140.07× faster |
| Array protocol: repr | 3 int64 elements | 21,737.5 | 109.4 | 198.70× faster |
| coplanar | 4 points | 23,473.0 | 67.5 | 347.75× faster |
| coplanar | 1,024 points | 1,446,700.0 | 2,030.5 | 712.48× faster |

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
