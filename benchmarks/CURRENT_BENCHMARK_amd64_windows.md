# nvarray full benchmark (amd64, windows)

**2026-12-16 08:34 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.51× faster** · Average nvarray vs NumPy: **5.52× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| iterable **NumPy wins** | 1,024 elements | 137.0 | 177.0 | 1.29× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 93.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.7 | 52.9 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.1 | 52.8 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 93.5 | 92.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,455.0 | 19,310.0 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,340.0 | 9,730.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 103.2 | 97.1 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,300.0 | 12,460.0 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 7,770.0 | 7,255.0 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,340.0 | 8,670.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 28,125.0 | 25,980.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,495.0 | 11,510.0 | 1.09× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,890.0 | 25,660.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 7,990.0 | 7,340.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,885.0 | 9,070.0 | 1.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,690.0 | 7,860.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,450.0 | 8,530.0 | 1.11× faster |
| log10 | 1,024 elements | 6,002.5 | 5,417.5 | 1.11× faster |
| arcsinh | 1,024 elements | 18,769.0 | 16,932.0 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 248.4 | 223.4 | 1.11× faster |
| expm1 | 1,024 elements | 6,329.5 | 5,688.5 | 1.11× faster |
| sinh | 1,024 elements | 8,844.5 | 7,924.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,754.5 | 6,007.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,749.5 | 80,476.5 | 1.13× faster |
| sin out | 512 elements | 2,865.0 | 2,530.0 | 1.13× faster |
| Array method: tolist | 3 elements | 139.2 | 122.9 | 1.13× faster |
| log2 | 1,024 elements | 9,290.5 | 8,194.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,549.5 | 68,289.0 | 1.14× faster |
| log1p | 1,024 elements | 7,941.5 | 6,954.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: tan | 512 × 3, float64 | 6,580.0 | 5,725.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 342.2 | 295.8 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,681.2 | 2,309.1 | 1.16× faster |
| log | 1,024 elements | 5,800.0 | 4,993.0 | 1.16× faster |
| exp | 1,024 elements | 5,724.0 | 4,901.0 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,300.0 | 7,090.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,431.5 | 14,889.5 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,924.0 | 47,578.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 219.9 | 186.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 209.5 | 177.0 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,850.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,715.5 | 60,275.0 | 1.19× faster |
| arctan | 1,024 elements | 6,043.5 | 5,015.0 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,740.0 | 3,930.0 | 1.21× faster |
| invert | 3 elements | 374.8 | 306.3 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 251.0 | 201.5 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,160.0 | 900.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,650.0 | 1,280.0 | 1.29× faster |
| Array method: transpose | 3 elements | 253.0 | 196.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.0 | 131.5 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,860.0 | 10,510.0 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,970.0 | 10,520.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| sqrt | 1,024 elements | 1,154.9 | 862.7 | 1.34× faster |
| Output reuse: sin | 512 × 3, float64 | 5,120.0 | 3,770.0 | 1.36× faster |
| iterable | 3 elements | 126.0 | 92.5 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 630.0 | 1.37× faster |
| Array method: reshape | 3 elements | 219.4 | 160.4 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 570.0 | 1.47× faster |
| float64 | scalar 1,024 | 138.0 | 92.5 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| add | 3 elements | 420.0 | 279.1 | 1.50× faster |
| float64 | scalar 3 | 138.0 | 91.5 | 1.51× faster |
| pow | 3 elements | 485.2 | 318.7 | 1.52× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,506.2 | 2,301.4 | 1.52× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 570.0 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| multiply | 3 elements | 422.1 | 274.7 | 1.54× faster |
| power | 3 elements | 495.3 | 320.2 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 380.0 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| trunc | 1,024 elements | 792.0 | 497.5 | 1.59× faster |
| subtract | 3 elements | 429.7 | 269.0 | 1.60× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,200.0 | 750.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 610.0 | 380.0 | 1.61× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 1,090.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 151.7 | 93.8 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| sqrt out | 512 elements | 800.0 | 490.0 | 1.63× faster |
| Output reuse: clip | 512 × 3, float64 | 2,850.0 | 1,740.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| Array method: ravel | 3 elements | 151.5 | 92.0 | 1.65× faster |
| ceil | 1,024 elements | 701.8 | 422.7 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 435.0 | 260.0 | 1.67× faster |
| floor | 1,024 elements | 721.1 | 428.8 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,500.0 | 890.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,088.0 | 2,410.9 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| isfinite | 1,024 elements | 781.5 | 460.5 | 1.70× faster |
| nvarray | 3 elements | 192.0 | 113.0 | 1.70× faster |
| empty | 3 elements | 188.1 | 110.6 | 1.70× faster |
| fmax | 1,024 elements | 911.0 | 534.5 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 1,053.5 | 616.9 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,495.5 | 873.1 | 1.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,355.0 | 15,375.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| remainder | 3 elements | 476.7 | 276.3 | 1.73× faster |
| minimum | 1,024 elements | 858.9 | 497.5 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| zeros | 3 elements | 188.1 | 108.2 | 1.74× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,084.0 | 621.2 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,865.6 | 3,911.8 | 1.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,465.0 | 15,050.0 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| fmin.different | 1,024 elements | 882.5 | 496.5 | 1.78× faster |
| fmin | 1,024 elements | 927.0 | 521.0 | 1.78× faster |
| maximum | 1,024 elements | 862.8 | 482.4 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| negative | 1,024 elements | 691.3 | 384.2 | 1.80× faster |
| mod | 3 elements | 454.5 | 252.3 | 1.80× faster |
| trunc | 3 elements | 414.5 | 229.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| zeros | 1,024 elements | 330.7 | 182.2 | 1.82× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 600.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,565.0 | 15,125.0 | 1.82× faster |
| 3D vector addition | pre-existing rows | 473.5 | 259.8 | 1.82× faster |
| interp.periodic | 1,024 elements | 52,154.0 | 28,499.5 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| greater equal | 1,024 elements | 741.1 | 403.6 | 1.84× faster |
| 2D vector addition | pre-existing rows | 473.0 | 256.8 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 2,715.6 | 1,473.8 | 1.84× faster |
| true divide | 1,024 elements | 1,056.2 | 571.8 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,300.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| divide | 1,024 elements | 1,011.2 | 546.2 | 1.85× faster |
| logical and | 1,024 elements | 1,597.9 | 861.9 | 1.85× faster |
| integer true divide | 1,024 elements, int64 | 2,767.5 | 1,491.9 | 1.86× faster |
| fabs | 3 elements | 394.5 | 212.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| fromiter | 3 elements | 618.0 | 332.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,700.0 | 1.86× faster |
| Output reuse: isinf | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 550.0 | 1.87× faster |
| abs | 1,024 elements | 738.0 | 393.9 | 1.87× faster |
| ndim | 1,024 elements | 209.0 | 111.5 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| greater | 1,024 elements | 753.3 | 400.6 | 1.88× faster |
| size | 3 elements | 245.0 | 130.0 | 1.88× faster |
| integer remainder | 1,024 elements, int64 | 8,349.6 | 4,405.2 | 1.90× faster |
| size | 1,024 elements | 246.5 | 130.0 | 1.90× faster |
| arcsinh | 3 elements | 459.5 | 242.0 | 1.90× faster |
| integer mod | 1,024 elements, int64 | 8,376.5 | 4,410.0 | 1.90× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| absolute | 1,024 elements | 750.7 | 393.8 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,500.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 479.5 | 249.6 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| ndim | 3 elements | 209.5 | 108.5 | 1.93× faster |
| normalize | 1,024 elements | 3,184.1 | 1,646.6 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,640.0 | 12,200.0 | 1.94× faster |
| Array method: min | 1,024 elements | 943.0 | 486.4 | 1.94× faster |
| log2 | 3 elements | 440.5 | 227.0 | 1.94× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,482.8 | 4,367.2 | 1.94× faster |
| isscalar | 1,024 elements | 645.0 | 332.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 478.0 | 245.9 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| arcsin | 3 elements | 804.0 | 413.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,705.1 | 1,902.2 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 390.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,050.0 | 5,150.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,390.0 | 1,220.0 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,900.0 | 1.97× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,790.0 | 910.0 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 481.0 | 243.7 | 1.97× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| nvarray | 1,024 elements | 334.1 | 168.2 | 1.99× faster |
| logical xor | 3 elements | 437.4 | 219.5 | 1.99× faster |
| empty | 1,024 elements | 239.4 | 120.1 | 1.99× faster |
| isscalar | 3 elements | 661.0 | 331.5 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 482.0 | 241.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 850.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Array method: max | 1,024 elements | 940.6 | 469.8 | 2.00× faster |
| arctan | 3 elements | 397.5 | 198.5 | 2.00× faster |
| array | 3 elements | 382.2 | 190.7 | 2.00× faster |
| floor divide | 3 elements | 483.9 | 240.4 | 2.01× faster |
| less | 1,024 elements | 751.4 | 373.0 | 2.01× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,350.0 | 670.0 | 2.01× faster |
| equal | 1,024 elements | 699.8 | 345.6 | 2.02× faster |
| pow | 1,024 elements | 17,962.0 | 8,865.5 | 2.03× faster |
| sinh | 3 elements | 437.0 | 215.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,400.0 | 2.03× faster |
| signbit | 1,024 elements | 703.0 | 345.5 | 2.03× faster |
| frombuffer.writable | 3 elements | 248.0 | 121.5 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,850.0 | 900.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| multiply | 1,024 elements | 811.9 | 394.5 | 2.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 830.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 470.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,550.0 | 2.06× faster |
| empty like | 3 elements | 363.5 | 176.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,050.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| power | 1,024 elements | 17,969.0 | 8,683.0 | 2.07× faster |
| log10 | 3 elements | 428.0 | 206.5 | 2.07× faster |
| not equal | 1,024 elements | 715.2 | 344.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| logical or | 3 elements | 433.6 | 207.7 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,400.0 | 2.09× faster |
| left shift | 3 elements | 424.1 | 202.9 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| integer add | 3 elements, int64 | 438.0 | 209.0 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 700.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| exp | 3 elements | 430.5 | 204.5 | 2.11× faster |
| rint | 3 elements | 427.5 | 203.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| frombuffer.writable | 1,024 elements | 251.0 | 119.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,100.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 442.6 | 209.5 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,625.0 | 1,240.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 439.5 | 206.7 | 2.13× faster |
| deg2rad | 3 elements | 361.7 | 170.0 | 2.13× faster |
| subtract | 1,024 elements | 839.1 | 394.3 | 2.13× faster |
| bincount | 3 elements | 452.5 | 212.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,600.0 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| arctan2 | 1,024 elements | 13,377.0 | 6,265.1 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,900.0 | 2.14× faster |
| right shift | 3 elements | 428.0 | 200.1 | 2.14× faster |
| log1p | 3 elements | 415.0 | 194.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 9,350.0 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,215.0 | 2,430.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 442.5 | 206.0 | 2.15× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,870.0 | 870.0 | 2.15× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,570.0 | 730.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 4,550.0 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 5,962.2 | 2,767.9 | 2.15× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 450.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| square | 3 elements | 405.0 | 187.5 | 2.16× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,530.0 | 2,560.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,100.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,500.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| isfinite | 3 elements | 435.0 | 199.5 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 9,300.0 | 2.18× faster |
| expm1 | 3 elements | 438.0 | 200.5 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,550.0 | 2.20× faster |
| radians | 3 elements | 375.6 | 170.8 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| Array method: flatten | 3 elements | 301.5 | 136.9 | 2.20× faster |
| log | 3 elements | 440.5 | 200.0 | 2.20× faster |
| less equal | 1,024 elements | 760.1 | 344.5 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 420.0 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,315.0 | 14,525.0 | 2.22× faster |
| Array method: copy | 3 elements | 301.4 | 135.4 | 2.23× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,195.0 | 1,430.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 380.0 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 1,022.5 | 456.9 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,550.0 | 12,300.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 8,300.0 | 2.24× faster |
| empty like | 1,024 elements | 378.0 | 168.5 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,900.0 | 5,300.0 | 2.25× faster |
| degrees | 3 elements | 363.2 | 161.7 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,150.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,650.0 | 8,300.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| isinf | 1,024 elements | 783.0 | 347.5 | 2.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,510.0 | 670.0 | 2.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 310.0 | 2.26× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,600.0 | 12,200.0 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer subtract | 3 elements, int64 | 442.6 | 195.2 | 2.27× faster |
| cumprod | 1,024 elements | 5,130.5 | 2,261.2 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,200.0 | 2.27× faster |
| arctan2 | 3 elements | 458.2 | 201.5 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,300.0 | 12,000.0 | 2.27× faster |
| Output reuse: add | 512 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| integer maximum | 1,024 elements, int64 | 849.3 | 372.6 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| frombuffer | 3 elements | 258.0 | 113.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| rint | 1,024 elements | 786.5 | 343.5 | 2.29× faster |
| rad2deg | 3 elements | 379.0 | 165.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 424.1 | 184.8 | 2.29× faster |
| where(condition): 1d | 512 elements | 1,975.0 | 860.0 | 2.30× faster |
| bitwise and | 3 elements | 410.3 | 178.6 | 2.30× faster |
| integer power | 3 elements, int64 | 425.1 | 185.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.0 | 8,500.0 | 2.30× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 300.0 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| where(condition): 2d | 512 × 2 | 6,525.0 | 2,830.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 442.0 | 191.1 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer remainder | 3 elements, int64 | 442.8 | 191.1 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| frombuffer | 1,024 elements | 260.5 | 112.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 2,300.0 | 2.33× faster |
| isnan | 3 elements | 438.0 | 188.0 | 2.33× faster |
| integer greater equal | 1,024 elements, int64 | 837.8 | 359.3 | 2.33× faster |
| bitwise xor | 3 elements | 412.5 | 176.8 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,850.0 | 11,500.0 | 2.33× faster |
| integer less | 1,024 elements, int64 | 833.4 | 356.8 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 2,050.0 | 2.34× faster |
| matmul | 1,024 elements | 1,133.0 | 482.7 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 11,500.0 | 2.35× faster |
| integer less equal | 1,024 elements, int64 | 836.4 | 355.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| nanmax | 1,024 elements, finite/NaN | 3,390.5 | 1,440.5 | 2.35× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 280.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,379.7 | 1,433.2 | 2.36× faster |
| argmax | 1,024 elements | 1,329.0 | 563.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 431.5 | 182.5 | 2.36× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,500.0 | 11,200.0 | 2.37× faster |
| floor | 3 elements | 379.8 | 160.5 | 2.37× faster |
| Output reuse: amax | 512 × 3, float64 | 16,165.0 | 6,820.0 | 2.37× faster |
| Output reuse: amin | 512 × 3, float64 | 16,130.0 | 6,805.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| signbit | 3 elements | 446.5 | 188.0 | 2.38× faster |
| hypot | 3 elements | 433.0 | 182.3 | 2.38× faster |
| integer greater | 1,024 elements, int64 | 843.9 | 355.0 | 2.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,650.0 | 11,200.0 | 2.38× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| isinf | 3 elements | 444.5 | 186.0 | 2.39× faster |
| integer less equal | 3 elements, int64 | 433.1 | 180.7 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,300.0 | 2.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,285.0 | 1,370.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 433.9 | 180.6 | 2.40× faster |
| round.decimals | 3 elements | 2,597.5 | 1,079.5 | 2.41× faster |
| concatenate | 3 elements | 797.0 | 331.0 | 2.41× faster |
| bitwise or | 3 elements | 428.1 | 177.7 | 2.41× faster |
| integer not equal | 3 elements, int64 | 430.8 | 178.8 | 2.41× faster |
| integer less | 3 elements, int64 | 436.6 | 181.1 | 2.41× faster |
| sqrt out | 8 elements | 410.0 | 170.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| around.decimals | 3 elements | 2,637.5 | 1,093.5 | 2.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| integer greater | 3 elements, int64 | 433.8 | 179.6 | 2.42× faster |
| nanmin | 1,024 elements, finite/NaN | 3,480.0 | 1,438.5 | 2.42× faster |
| logical and | 3 elements | 436.3 | 180.3 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,650.0 | 2.42× faster |
| less | 3 elements | 441.2 | 181.9 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,233.1 | 920.6 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 510.0 | 210.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,780.0 | 730.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,700.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| column stack | 1,024 elements | 3,570.5 | 1,460.0 | 2.45× faster |
| mod | 1,024 elements | 18,083.5 | 7,389.2 | 2.45× faster |
| less equal | 3 elements | 442.4 | 180.6 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| ceil | 3 elements | 387.2 | 158.0 | 2.45× faster |
| greater equal | 3 elements | 444.1 | 181.1 | 2.45× faster |
| integer positive | 3 elements, int64 | 389.8 | 158.5 | 2.46× faster |
| 3D vector component-wise division | pre-existing rows | 478.2 | 194.3 | 2.46× faster |
| dot | 1,024 elements | 913.1 | 370.3 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| remainder | 1,024 elements | 19,524.0 | 7,909.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 210.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,050.0 | 8,900.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,600.0 | 2.48× faster |
| equal | 3 elements | 433.6 | 174.9 | 2.48× faster |
| integer negative | 1,024 elements, int64 | 708.8 | 285.1 | 2.49× faster |
| copysign | 3 elements | 452.5 | 182.0 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 471.8 | 189.6 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 476.8 | 191.4 | 2.49× faster |
| not equal | 3 elements | 444.8 | 178.4 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,950.0 | 8,400.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,625.0 | 1,450.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 800.0 | 2.50× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 340.0 | 2.50× faster |
| logical not | 1,024 elements | 1,168.0 | 466.4 | 2.50× faster |
| copy | 3 elements | 530.5 | 211.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,100.0 | 10,750.0 | 2.52× faster |
| integer equal | 1,024 elements, int64 | 782.2 | 310.2 | 2.52× faster |
| positive | 3 elements | 384.2 | 152.1 | 2.53× faster |
| logical or | 1,024 elements | 1,597.6 | 632.4 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| greater | 3 elements | 457.6 | 181.1 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| fmax | 3 elements | 472.0 | 186.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 10,700.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 7,500.0 | 2.53× faster |
| Array method: astype | 1,024 elements | 1,511.4 | 596.3 | 2.53× faster |
| Array method: astype | 3 elements | 401.3 | 158.1 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| integer operator.multiply | 3 elements, int64 | 476.1 | 187.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,650.0 | 2.55× faster |
| integer not equal | 1,024 elements, int64 | 786.2 | 308.7 | 2.55× faster |
| count nonzero | 3 elements | 318.5 | 125.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| inner | 1,024 elements | 1,074.0 | 419.5 | 2.56× faster |
| integer operator.power | 1,024 elements, int64 | 2,298.1 | 897.6 | 2.56× faster |
| transpose | 1 × 3 | 403.5 | 157.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| minimum | 3 elements | 442.3 | 172.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,700.0 | 2.57× faster |
| tan | 3 elements | 396.2 | 153.8 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 10,350.0 | 2.58× faster |
| arccos | 3 elements | 410.5 | 159.1 | 2.58× faster |
| Output reuse: less equal | 512 × 3, float64 | 955.0 | 370.0 | 2.58× faster |
| reshape | 1,024 elements | 737.0 | 285.5 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,550.0 | 2.59× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| squeeze | 1 × 16 × 64 | 380.5 | 147.0 | 2.59× faster |
| maximum | 3 elements | 445.0 | 171.9 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,900.0 | 7,300.0 | 2.59× faster |
| operator.right shift | 3 elements | 466.2 | 180.0 | 2.59× faster |
| nonzero | 3 elements | 600.0 | 231.5 | 2.59× faster |
| result type | 1,024 elements | 218.3 | 84.2 | 2.59× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,500.0 | 10,200.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.less | 1,024 elements, int64 | 871.8 | 335.3 | 2.60× faster |
| Arguments: interp period | 512 elements | 21,870.0 | 8,400.0 | 2.60× faster |
| transpose | 16 × 64 | 407.5 | 156.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| integer power | 1,024 elements, int64 | 2,403.8 | 920.6 | 2.61× faster |
| operator.floordiv | 3 elements | 506.7 | 193.9 | 2.61× faster |
| reshape | 3 elements | 757.5 | 289.5 | 2.62× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| result type | 3 elements | 218.7 | 83.3 | 2.63× faster |
| squared length | 1,024 elements | 938.7 | 357.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,800.0 | 8,300.0 | 2.63× faster |
| interp.unordered | 1,024 elements | 38,300.5 | 14,578.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 439.5 | 167.0 | 2.63× faster |
| bitwise invert | 3 elements | 389.8 | 147.7 | 2.64× faster |
| cos | 3 elements | 371.3 | 140.6 | 2.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,275.0 | 860.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| operator.divmod | 3 elements | 1,223.9 | 462.3 | 2.65× faster |
| shape | 3 elements | 238.5 | 90.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.0 | 6,750.0 | 2.65× faster |
| atleast 1d | 1,024 elements | 301.0 | 113.5 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,250.0 | 1,600.0 | 2.66× faster |
| atleast 1d | 3 elements | 301.5 | 113.5 | 2.66× faster |
| fmin | 3 elements | 477.0 | 179.5 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,600.0 | 7,750.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,850.0 | 2,200.0 | 2.66× faster |
| logical xor | 1,024 elements | 2,161.2 | 812.1 | 2.66× faster |
| operator.left shift | 3 elements | 473.6 | 177.8 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 390.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 902.1 | 337.8 | 2.67× faster |
| sin | 3 elements | 387.7 | 145.0 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 430.0 | 2.67× faster |
| linspace: dtype=float64 | 512 samples | 6,210.0 | 2,320.0 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| atleast 2d | 3 elements | 551.5 | 205.5 | 2.68× faster |
| atleast 2d | 1,024 elements | 553.0 | 206.0 | 2.68× faster |
| shape | 1,024 elements | 239.0 | 89.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| operator.matmul | 1,024 elements | 1,137.0 | 423.0 | 2.69× faster |
| integer minimum | 3 elements, int64 | 435.0 | 161.7 | 2.69× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,400.0 | 520.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 7,650.0 | 2.69× faster |
| integer abs | 1,024 elements, int64 | 1,736.5 | 642.9 | 2.70× faster |
| isnan | 1,024 elements | 752.0 | 278.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,400.0 | 9,750.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 2,250.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,500.0 | 9,750.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,600.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 433.7 | 159.5 | 2.72× faster |
| integer operator.greater | 1,024 elements, int64 | 920.2 | 337.4 | 2.73× faster |
| integer operator.power | 3 elements, int64 | 469.5 | 171.4 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,350.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 200.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 928.1 | 337.3 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 486.7 | 176.8 | 2.75× faster |
| Output reuse: sign | 512 × 3, float64 | 1,570.0 | 570.0 | 2.75× faster |
| integer abs | 3 elements, int64 | 392.4 | 142.2 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| integer operator.negative | 1,024 elements, int64 | 759.1 | 274.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 9,650.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| integer absolute | 3 elements, int64 | 392.3 | 141.5 | 2.77× faster |
| integer operator.subtract | 3 elements, int64 | 493.0 | 177.7 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| operator.xor | 3 elements | 462.1 | 166.2 | 2.78× faster |
| integer divmod | 3 elements, int64 | 1,206.1 | 433.5 | 2.78× faster |
| integer operator.bitwise and | 3 elements, int64 | 473.3 | 170.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 6,600.0 | 2.79× faster |
| sign | 3 elements | 398.4 | 142.4 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| integer subtract | 1,024 elements, int64 | 1,092.8 | 389.7 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,800.0 | 2.81× faster |
| Array method: prod | 1,024 elements | 1,900.5 | 676.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 1,900.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,100.0 | 5,700.0 | 2.82× faster |
| bitwise not | 1,024 elements | 992.7 | 351.4 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| bitwise invert | 1,024 elements | 1,069.7 | 376.8 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| integer negative | 3 elements, int64 | 418.9 | 146.3 | 2.86× faster |
| linspace: retstep=True | 512 samples | 5,785.0 | 2,020.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,450.0 | 1,900.0 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 491.4 | 171.1 | 2.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,180.0 | 410.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,450.0 | 9,500.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,670.0 | 1,610.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,550.0 | 2.90× faster |
| diagonal | 32 × 32 | 746.5 | 257.0 | 2.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: invert | 512 × 3, int64 | 1,195.0 | 410.0 | 2.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| unravel index | 3 elements | 975.0 | 333.5 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 479.5 | 163.8 | 2.93× faster |
| true divide | 3 elements | 429.9 | 146.3 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 479.6 | 163.2 | 2.94× faster |
| add | 1,024 elements | 795.0 | 270.5 | 2.94× faster |
| Array method: flatten | 1,024 elements | 599.2 | 203.8 | 2.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,000.0 | 340.0 | 2.94× faster |
| diagonal | 1 × 3 | 756.0 | 257.0 | 2.94× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 350.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.less equal | 3 elements, int64 | 478.0 | 162.3 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 481.3 | 163.4 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,900.0 | 2.95× faster |
| linspace: dtype=int64 | 512 samples | 7,990.0 | 2,710.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,000.0 | 2.95× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,005.0 | 340.0 | 2.96× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.0 | 1,010.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,350.0 | 2.96× faster |
| abs | 3 elements | 405.3 | 136.7 | 2.96× faster |
| absolute | 3 elements | 406.5 | 137.1 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 475.1 | 160.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| divide | 3 elements | 414.3 | 139.2 | 2.98× faster |
| random.rand | 1,024 elements | 7,234.0 | 2,422.0 | 2.99× faster |
| integer operator.not equal | 3 elements, int64 | 481.7 | 161.2 | 2.99× faster |
| linspace: dtype=bool | 512 samples | 7,475.0 | 2,500.0 | 2.99× faster |
| floor divide | 1,024 elements | 19,009.0 | 6,344.1 | 3.00× faster |
| squared distance | 1,024 elements | 2,073.8 | 692.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| array equal | 3 elements | 1,387.5 | 460.5 | 3.01× faster |
| 3D vector absolute value | pre-existing rows | 404.9 | 134.1 | 3.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 871.3 | 288.4 | 3.02× faster |
| invert | 1,024 elements | 1,099.4 | 363.7 | 3.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,555.0 | 845.0 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| sqrt | 3 elements | 379.1 | 125.1 | 3.03× faster |
| Array method: copy | 1,024 elements | 616.3 | 203.0 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 404.2 | 132.9 | 3.04× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| flip | 3 elements | 479.5 | 157.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| integer operator.equal | 1,024 elements, int64 | 881.8 | 288.5 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| negative | 3 elements | 395.0 | 129.1 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| Array method: prod | 3 elements | 701.5 | 229.0 | 3.06× faster |
| flip | 1,024 elements | 479.5 | 156.5 | 3.06× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,600.0 | 1,490.0 | 3.09× faster |
| concatenate | 1,024 elements | 1,588.0 | 514.0 | 3.09× faster |
| integer operator.invert | 1,024 elements, int64 | 1,116.3 | 361.3 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,500.0 | 1,130.0 | 3.10× faster |
| square | 1,024 elements | 790.0 | 255.0 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 418.5 | 135.0 | 3.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,110.0 | 1,000.0 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 450.0 | 3.11× faster |
| logical not | 3 elements | 384.0 | 123.4 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,250.0 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,476.8 | 473.0 | 3.12× faster |
| integer operator.invert | 3 elements, int64 | 420.4 | 134.6 | 3.12× faster |
| integer operator.negative | 3 elements, int64 | 428.5 | 136.9 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| indices | 32 × 32 | 4,078.5 | 1,301.0 | 3.13× faster |
| argmin | 1,024 elements | 1,368.5 | 436.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 1,750.0 | 3.14× faster |
| bitwise not | 3 elements | 485.6 | 153.8 | 3.16× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,170.0 | 370.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| fmin.different | 3 elements | 426.5 | 134.5 | 3.17× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,200.0 | 5,100.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| unique: return counts | 512 elements | 13,730.0 | 4,310.0 | 3.19× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,800.0 | 3.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,425.0 | 760.0 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 542.5 | 170.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| vstack | 3 elements | 2,387.0 | 745.5 | 3.20× faster |
| array equal | 1,024 elements | 1,976.5 | 616.0 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,650.0 | 3.21× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,700.0 | 3.21× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,193.0 | 371.1 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| bitwise or | 1,024 elements | 1,082.6 | 334.7 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| count nonzero | 1,024 elements | 1,055.5 | 326.0 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,550.0 | 1,400.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| where | 1,024 elements | 2,288.5 | 703.1 | 3.25× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,530.0 | 470.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,280.0 | 700.0 | 3.26× faster |
| bitwise xor | 1,024 elements | 1,082.7 | 332.4 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 1,700.0 | 3.26× faster |
| 3D vector unary plus | pre-existing rows | 428.2 | 131.1 | 3.27× faster |
| 2D vector unary plus | pre-existing rows | 426.6 | 130.5 | 3.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 700.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,945.0 | 1,200.0 | 3.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,770.0 | 840.0 | 3.30× faster |
| round.decimals | 1,024 elements | 4,134.5 | 1,253.5 | 3.30× faster |
| bool | scalar 3 | 285.5 | 86.5 | 3.30× faster |
| linspace: endpoint=False | 512 samples | 4,940.0 | 1,495.0 | 3.30× faster |
| operator.divmod | 1,024 elements | 9,360.0 | 2,831.9 | 3.31× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,300.0 | 3.31× faster |
| bool | scalar 1,024 | 288.0 | 87.0 | 3.31× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 450.0 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.0 | 3.31× faster |
| Arguments: index range | 512 × 3, float64 | 30,520.0 | 9,210.0 | 3.31× faster |
| integer divmod | 1,024 elements, int64 | 9,460.3 | 2,854.6 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,800.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,050.0 | 3.32× faster |
| around.decimals | 1,024 elements | 4,183.5 | 1,259.5 | 3.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,945.0 | 2,090.0 | 3.32× faster |
| bitwise and | 1,024 elements | 1,113.0 | 334.6 | 3.33× faster |
| diag | 3 elements | 1,228.5 | 369.0 | 3.33× faster |
| copy | 1,024 elements | 926.0 | 278.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,670.0 | 800.0 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 424.5 | 127.1 | 3.34× faster |
| bincount | 1,024 elements | 1,589.0 | 475.5 | 3.34× faster |
| divmod | 1,024 elements | 14,111.0 | 4,218.8 | 3.34× faster |
| eye | 32 × 32 | 1,643.0 | 491.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,100.0 | 3.36× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,583.0 | 9,679.7 | 3.37× faster |
| fliplr | 3 elements | 412.5 | 122.5 | 3.37× faster |
| fliplr | 1,024 elements | 412.5 | 122.5 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,530.0 | 750.0 | 3.37× faster |
| diag | 32 elements | 1,583.5 | 469.0 | 3.38× faster |
| Arguments: fromiter count | 512 Python integers | 9,190.0 | 2,720.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,435.0 | 719.5 | 3.38× faster |
| column stack | 3 elements | 2,208.5 | 651.5 | 3.39× faster |
| Array method: max | 3 elements | 707.1 | 208.2 | 3.40× faster |
| Array method: all | 1,024 elements | 2,607.0 | 767.2 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| arange | 3 elements | 483.4 | 142.1 | 3.40× faster |
| Array protocol: iter | 1,024 int64 elements | 32,252.0 | 9,473.4 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,700.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,400.0 | 704.0 | 3.41× faster |
| sort | 3 elements, non-monotonic | 1,033.0 | 303.0 | 3.41× faster |
| Output reuse: clip | 8 × 3, float64 | 2,150.0 | 630.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,100.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 4,000.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 3,700.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| frombuffer.offset | 3 elements | 578.0 | 168.0 | 3.44× faster |
| Array method: min | 3 elements | 698.1 | 202.8 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,600.0 | 3.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,550.0 | 1,900.0 | 3.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,490.0 | 430.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,050.0 | 4,050.0 | 3.47× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,180.0 | 340.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 4,000.0 | 3.48× faster |
| array equiv | 1,024 elements | 2,575.5 | 740.0 | 3.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,100.0 | 890.0 | 3.48× faster |
| diff | 3 elements | 2,002.0 | 572.5 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 500.0 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,600.0 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| isclose | 1,024 elements | 19,557.5 | 5,577.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 3,500.0 | 3.51× faster |
| array equiv | 3 elements | 1,924.5 | 547.0 | 3.52× faster |
| integer floor divide | 1,024 elements, int64 | 8,218.7 | 2,333.7 | 3.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,550.0 | 440.0 | 3.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 1,900.0 | 3.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,305.0 | 370.0 | 3.53× faster |
| random.uniform | 1,024 elements | 9,419.5 | 2,670.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,650.0 | 1,600.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 280.0 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| vstack | 1,024 elements | 3,531.0 | 993.0 | 3.56× faster |
| ptp | 1,024 elements | 2,913.0 | 817.5 | 3.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,010.0 | 2,240.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,060.0 | 2,810.0 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 971.7 | 271.4 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 3,600.0 | 3.58× faster |
| Arguments: index range | 8 × 3, float64 | 2,475.0 | 690.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D vector addition | indexed row, tuple as left operand | 956.5 | 266.0 | 3.60× faster |
| squeeze | 1 × 3 | 397.5 | 110.5 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 965.2 | 268.1 | 3.60× faster |
| operator.floordiv | 1,024 elements | 8,758.3 | 2,429.1 | 3.61× faster |
| vecdot | 1,024 elements | 1,032.0 | 285.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| trace | 32 × 32 | 1,259.0 | 347.0 | 3.63× faster |
| flatnonzero | 3 elements | 1,125.0 | 310.0 | 3.63× faster |
| random.rand | 3 elements | 688.0 | 189.5 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 7,355.0 | 2,020.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,006.3 | 276.1 | 3.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 200.0 | 3.65× faster |
| fromiter | 1,024 elements | 18,097.0 | 4,956.0 | 3.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 385.5 | 105.5 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 976.9 | 267.0 | 3.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,415.0 | 660.0 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 999.8 | 273.0 | 3.66× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,260.0 | 890.0 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 945.9 | 258.2 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D vector negation | pre-existing rows | 436.9 | 119.1 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,050.0 | 4,100.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 4,100.0 | 3.68× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 999.5 | 271.1 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,018.0 | 276.1 | 3.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,985.0 | 1,080.0 | 3.69× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 420.0 | 3.69× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,033.7 | 279.7 | 3.70× faster |
| 3D vector addition | indexed row, tuple as left operand | 995.6 | 269.2 | 3.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| sign | 1,024 elements | 1,550.7 | 416.7 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,450.0 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,000.0 | 3.73× faster |
| broadcast arrays | 1,024 elements | 1,306.5 | 350.5 | 3.73× faster |
| ix  | 1,024 elements | 2,215.0 | 594.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 995.0 | 266.8 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| copysign | 1,024 elements | 2,752.0 | 736.5 | 3.74× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| int64 | scalar 1,024 | 316.0 | 84.5 | 3.74× faster |
| intp | scalar 1,024 | 318.0 | 85.0 | 3.74× faster |
| stack | 1,024 elements | 3,173.0 | 846.8 | 3.75× faster |
| amin | 1,024 elements | 1,599.2 | 426.6 | 3.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,800.0 | 3.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 600.0 | 3.75× faster |
| Arguments: take clip | 8 × 3, float64 | 1,200.0 | 320.0 | 3.75× faster |
| ix  | 3 elements | 2,158.8 | 574.8 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,850.0 | 3,950.0 | 3.76× faster |
| cross | 1,024 × 3 | 26,472.5 | 7,040.1 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,005.9 | 267.5 | 3.76× faster |
| broadcast arrays | 3 elements | 1,309.5 | 348.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 993.1 | 263.8 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 994.1 | 263.1 | 3.78× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,305.0 | 610.0 | 3.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| Array method: sum | 1,024 elements | 1,081.9 | 285.4 | 3.79× faster |
| 3D vector negation | pre-existing rows | 454.4 | 119.8 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 2,000.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,500.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| clip | 1,024 elements | 2,790.5 | 731.3 | 3.82× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,274.2 | 333.5 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,095.0 | 2,640.0 | 3.82× faster |
| cumsum | 1,024 elements | 4,518.5 | 1,179.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,850.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 3,100.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,900.0 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,200.0 | 3.84× faster |
| intp | scalar 3 | 323.0 | 84.0 | 3.85× faster |
| int64 | scalar 3 | 325.0 | 84.5 | 3.85× faster |
| divmod | 3 elements | 1,204.6 | 312.8 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,565.0 | 3,520.0 | 3.85× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,900.0 | 1,530.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,510.0 | 910.0 | 3.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 920.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Array protocol: iter | 3 int64 elements | 610.7 | 157.6 | 3.88× faster |
| integer add | 1,024 elements, int64 | 1,193.2 | 307.9 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,400.0 | 3.88× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,830.0 | 470.0 | 3.89× faster |
| eye | 2 × 2 | 1,459.0 | 374.5 | 3.90× faster |
| allclose | 1,024 elements | 22,148.0 | 5,681.5 | 3.90× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,950.0 | 500.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,057.6 | 271.0 | 3.90× faster |
| take | 3 elements | 1,026.5 | 263.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,650.0 | 1,700.0 | 3.91× faster |
| operator.xor | 1,024 elements | 1,246.1 | 318.3 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,920.0 | 490.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| unique: return index | 512 elements | 16,360.0 | 4,170.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| distance | 1,024 elements | 2,991.1 | 760.5 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| arange | 1,024 elements | 826.5 | 209.9 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,875.0 | 1,745.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,400.0 | 3.94× faster |
| amax | 1,024 elements | 1,626.8 | 412.5 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| positive | 1,024 elements | 818.9 | 206.8 | 3.96× faster |
| rollaxis | 16 × 64 | 735.0 | 185.5 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,650.0 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,750.0 | 1,700.0 | 3.97× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,050.0 | 5,300.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,950.0 | 3,000.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 450.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,300.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 350.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,120.0 | 280.0 | 4.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 190.0 | 4.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 190.0 | 4.00× faster |
| integer operator.add | 1,024 elements, int64 | 1,189.4 | 297.3 | 4.00× faster |
| trace | 1 × 3 | 1,214.5 | 302.5 | 4.01× faster |
| Array method: any | 3 elements | 1,547.0 | 385.0 | 4.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,300.0 | 4.03× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,255.0 | 310.0 | 4.05× faster |
| identity | 32 × 32 | 2,226.0 | 549.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| identity | 2 × 2 | 1,682.5 | 414.5 | 4.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,250.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 755.5 | 185.1 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: stack | 8 × 3, float64 | 2,700.0 | 660.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 3,000.0 | 4.10× faster |
| rollaxis | 1 × 3 | 761.0 | 185.5 | 4.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| determinant | 32 × 32 | 10,871.5 | 2,643.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,530.0 | 370.0 | 4.14× faster |
| searchsorted | 1,024 elements | 15,938.5 | 3,852.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,450.0 | 1,800.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,740.0 | 420.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| Array protocol: contains | 1,024 int64 elements | 2,305.6 | 554.4 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,335.0 | 320.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,550.0 | 850.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 5,100.0 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,000.0 | 4.18× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 660.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,200.0 | 5,300.0 | 4.19× faster |
| 3D vector addition | existing row, tuple as right operand | 794.8 | 189.7 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 755.5 | 180.0 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| Output reuse: round | 512 × 3, float64 | 1,680.0 | 400.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 5,000.0 | 4.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| meshgrid | two 32-element vectors | 13,737.0 | 3,246.0 | 4.23× faster |
| diff | 1,024 elements | 2,906.0 | 685.0 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 793.4 | 186.6 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,070.0 | 4.25× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,840.0 | 430.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,760.0 | 1,110.0 | 4.29× faster |
| stack | 3 elements | 2,392.8 | 557.7 | 4.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,205.0 | 2,610.0 | 4.29× faster |
| linalg.det | 32 × 32 | 11,454.0 | 2,665.9 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 762.2 | 177.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,650.0 | 3,400.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 763.0 | 176.5 | 4.32× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,450.0 | 1,490.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| expand dims | 1,024 elements | 1,465.0 | 338.0 | 4.33× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,310.0 | 1,685.0 | 4.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,150.0 | 2,800.0 | 4.34× faster |
| 2D vector addition | existing row, tuple as left operand | 760.7 | 175.3 | 4.34× faster |
| Arguments: take clip | 512 × 3, float64 | 6,340.0 | 1,460.0 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as right operand | 767.8 | 176.7 | 4.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,350.0 | 3,300.0 | 4.35× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,435.0 | 330.0 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 760.4 | 174.8 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 400.0 | 4.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 400.0 | 4.38× faster |
| expand dims | 3 elements | 1,480.0 | 338.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,930.0 | 2,260.0 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,110.0 | 1,845.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,740.0 | 850.0 | 4.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,100.0 | 3,200.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,150.0 | 4.42× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 5,000.0 | 4.42× faster |
| full like | 3 elements | 1,137.0 | 257.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as right operand | 797.1 | 180.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 798.0 | 179.9 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,490.0 | 560.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| full | 3 elements | 869.0 | 195.0 | 4.46× faster |
| 3D vector addition | existing row, tuple as left operand | 795.3 | 178.4 | 4.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,695.0 | 380.0 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 801.3 | 179.5 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,250.0 | 5,200.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 807.2 | 180.4 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,300.0 | 5,200.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,440.0 | 320.0 | 4.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,440.0 | 320.0 | 4.50× faster |
| integer divide | 3 elements, int64 | 1,027.6 | 228.2 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 771.1 | 171.1 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,020.0 | 4.51× faster |
| integer true divide | 3 elements, int64 | 1,030.2 | 228.3 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,550.0 | 4,950.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 900.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 5,200.0 | 4.56× faster |
| prod | 1,024 elements | 2,588.5 | 567.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.0 | 5,200.0 | 4.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,740.0 | 380.0 | 4.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,430.0 | 530.0 | 4.58× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,120.0 | 680.0 | 4.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,000.0 | 4.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,610.0 | 350.0 | 4.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,140.0 | 465.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.0 | 5,000.0 | 4.63× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 804.3 | 173.1 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,250.0 | 5,000.0 | 4.65× faster |
| rad2deg | 1,024 elements | 2,016.3 | 433.6 | 4.65× faster |
| isneginf | 1,024 elements | 2,637.0 | 566.0 | 4.66× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,665.0 | 1,430.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,200.0 | 4.68× faster |
| ravel multi index | 3 elements | 1,248.0 | 266.5 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 5,000.0 | 4.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 1,700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,600.0 | 5,000.0 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,830.0 | 1,020.0 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,200.0 | 5,100.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,200.0 | 5,100.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| outer | 1,024 elements | 17,178.5 | 3,616.0 | 4.75× faster |
| interp.unordered | 3 elements | 951.0 | 199.5 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,450.0 | 4,900.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 250.0 | 4.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,250.0 | 1,300.0 | 4.81× faster |
| all | 1,024 elements | 3,516.1 | 728.9 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| broadcast to | 1,024 elements | 2,326.5 | 480.5 | 4.84× faster |
| broadcast shapes | 1,024 elements | 1,351.5 | 279.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| degrees | 1,024 elements | 1,967.7 | 403.8 | 4.87× faster |
| Output reuse: std | 512 × 3, float64 | 29,695.0 | 6,075.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,840.0 | 580.0 | 4.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,400.0 | 4.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| integer positive | 1,024 elements, int64 | 1,055.7 | 214.9 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,600.0 | 4,800.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,150.0 | 1,250.0 | 4.92× faster |
| full like | 1,024 elements | 1,498.0 | 303.5 | 4.94× faster |
| broadcast to | 3 elements | 2,322.5 | 469.5 | 4.95× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,150.0 | 4.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,510.0 | 705.0 | 4.98× faster |
| broadcast shapes | 3 elements | 1,387.5 | 278.5 | 4.98× faster |
| around | 1,024 elements | 1,732.0 | 346.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,000.0 | 1,800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,500.0 | 4,700.0 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| flatnonzero | 1,024 elements | 5,082.5 | 1,015.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,050.0 | 1,800.0 | 5.03× faster |
| interp | 3 elements | 1,076.0 | 213.5 | 5.04× faster |
| matmul | 3 elements | 965.2 | 191.2 | 5.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,050.0 | 1,000.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| repeat | 3 elements | 1,014.5 | 199.5 | 5.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,400.0 | 4,600.0 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 4,400.0 | 5.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,365.0 | 660.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 995.3 | 195.1 | 5.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,245.0 | 440.0 | 5.10× faster |
| full | 1,024 elements | 1,217.5 | 238.5 | 5.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,320.0 | 650.0 | 5.11× faster |
| nonzero | 1,024 elements | 4,788.0 | 934.0 | 5.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 4,500.0 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,790.0 | 5,765.0 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,920.0 | 1,530.0 | 5.18× faster |
| Array method: mean | 1,024 elements | 2,704.5 | 521.5 | 5.19× faster |
| Output reuse: var | 512 × 3, float64 | 29,420.0 | 5,670.0 | 5.19× faster |
| searchsorted | 3 elements | 1,036.5 | 199.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,690.6 | 324.3 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,800.0 | 5.22× faster |
| Array protocol: repr | 1,024 int64 elements | 32,996.0 | 6,273.9 | 5.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,375.0 | 640.0 | 5.27× faster |
| vecdot | 3 elements | 954.5 | 180.5 | 5.29× faster |
| Arguments: std correction | 512 × 3, float64 | 30,410.0 | 5,745.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: mean | 512 × 3, float64 | 10,495.0 | 1,980.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,150.0 | 5.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,610.0 | 5,750.0 | 5.32× faster |
| Arguments: var correction | 512 × 3, float64 | 29,470.0 | 5,535.0 | 5.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,875.0 | 5,760.0 | 5.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,365.0 | 5,475.0 | 5.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 2,200.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: unique equal nan | 512 elements | 14,590.0 | 2,720.0 | 5.36× faster |
| hstack | 1,024 elements | 2,523.4 | 469.9 | 5.37× faster |
| round | 1,024 elements | 1,569.9 | 292.2 | 5.37× faster |
| where | 3 elements | 1,009.1 | 187.6 | 5.38× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 2,600.0 | 5.38× faster |
| integer multiply | 1,024 elements, int64 | 1,754.9 | 325.1 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,150.0 | 2,800.0 | 5.41× faster |
| fabs | 1,024 elements | 2,504.5 | 462.5 | 5.42× faster |
| integer operator.positive | 1,024 elements, int64 | 1,087.7 | 200.7 | 5.42× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,260.0 | 1,890.0 | 5.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,000.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| isposinf | 1,024 elements | 3,406.5 | 623.5 | 5.46× faster |
| hypot | 1,024 elements | 5,481.6 | 997.1 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,405.0 | 1,345.0 | 5.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,810.0 | 510.0 | 5.51× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,700.0 | 5.52× faster |
| around | 3 elements | 1,100.5 | 199.0 | 5.53× faster |
| Output reuse: stack | 512 × 3, float64 | 7,750.0 | 1,400.0 | 5.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 3,900.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,200.0 | 4,000.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| meshgrid | two 3-element vectors | 11,891.5 | 2,140.0 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,800.0 | 4,100.0 | 5.56× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 3,000.0 | 5.57× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,740.0 | 311.9 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 3,900.0 | 5.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,590.0 | 2,240.0 | 5.62× faster |
| interp | 1,024 elements | 7,845.0 | 1,394.5 | 5.63× faster |
| integer operator.true divide | 3 elements, int64 | 1,103.1 | 195.3 | 5.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,650.0 | 1,000.0 | 5.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,940.0 | 520.0 | 5.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,800.0 | 5.68× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 2,300.0 | 5.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 700.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 550.0 | 5.73× faster |
| Array method: sum | 3 elements | 653.4 | 113.8 | 5.74× faster |
| argmax | 3 elements | 1,082.5 | 188.5 | 5.74× faster |
| right shift | 1,024 elements | 1,982.6 | 343.9 | 5.77× faster |
| argmin | 3 elements | 1,076.5 | 186.0 | 5.79× faster |
| random.randint | 1,024 elements | 12,259.0 | 2,107.0 | 5.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,700.0 | 3,900.0 | 5.82× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,680.0 | 630.0 | 5.84× faster |
| array split | 1,024 elements | 6,807.0 | 1,164.5 | 5.85× faster |
| 2D vector cross product | pre-existing rows | 481.3 | 82.3 | 5.85× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| Output reuse: prod | 512 × 3, float64 | 6,595.0 | 1,125.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 1,200.0 | 5.88× faster |
| sum | 1,024 elements | 1,756.4 | 298.8 | 5.88× faster |
| split | 1,024 elements | 7,611.5 | 1,294.5 | 5.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 2,700.0 | 5.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 750.0 | 5.91× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,345.0 | 3,780.0 | 5.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,570.0 | 770.0 | 5.94× faster |
| left shift | 1,024 elements | 1,642.9 | 276.8 | 5.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,700.0 | 5.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,800.0 | 1,300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,065.0 | 1,010.0 | 6.00× faster |
| array | 1,024 elements | 37,519.5 | 6,237.7 | 6.01× faster |
| operator.right shift | 1,024 elements | 1,951.7 | 324.0 | 6.02× faster |
| argsort | 3 elements, non-monotonic | 1,323.0 | 219.5 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,050.0 | 1,500.0 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,050.0 | 1,500.0 | 6.03× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,745.0 | 620.0 | 6.04× faster |
| integer operator.matmul | 3 elements, int64 | 1,026.6 | 169.6 | 6.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,500.0 | 6.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,505.0 | 740.0 | 6.09× faster |
| split | 3 elements | 6,625.0 | 1,087.5 | 6.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,520.0 | 11,885.0 | 6.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 800.0 | 6.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,555.0 | 4,166.5 | 6.13× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 2,800.0 | 6.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,230.0 | 200.0 | 6.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,915.0 | 960.0 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,250.0 | 1,500.0 | 6.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 850.0 | 6.18× faster |
| array split | 3 elements | 6,094.0 | 985.5 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,060.0 | 3,230.0 | 6.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,286.0 | 3,426.0 | 6.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,800.0 | 6.21× faster |
| Output reuse: round | 8 × 3, float64 | 1,120.0 | 180.0 | 6.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 3,000.0 | 6.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,000.0 | 1,600.0 | 6.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,000.0 | 800.0 | 6.25× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,385.0 | 2,120.0 | 6.31× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| Output reuse: amin | 8 × 3, float64 | 2,400.0 | 380.0 | 6.32× faster |
| deg2rad | 1,024 elements | 1,952.8 | 309.0 | 6.32× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,405.0 | 2,120.0 | 6.32× faster |
| take | 1,024 elements | 4,632.5 | 732.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,730.0 | 1,220.0 | 6.34× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,100.0 | 3,800.0 | 6.34× faster |
| Array method: mean | 3 elements | 2,209.0 | 347.5 | 6.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 400.0 | 6.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 900.0 | 6.44× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 33,550.0 | 5,200.0 | 6.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,425.0 | 10,280.0 | 6.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,600.0 | 710.0 | 6.48× faster |
| Output reuse: prod | 8 × 3, float64 | 2,010.0 | 310.0 | 6.48× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,605.0 | 10,410.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| radians | 1,024 elements | 2,017.2 | 305.7 | 6.60× faster |
| argwhere | 1,024 elements | 7,550.4 | 1,140.3 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,510.0 | 2,790.0 | 6.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,255.0 | 11,485.0 | 6.64× faster |
| Output reuse: amax | 8 × 3, float64 | 2,430.0 | 365.0 | 6.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,650.0 | 2,800.0 | 6.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 3,000.0 | 6.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,240.0 | 485.0 | 6.68× faster |
| Array method: all | 3 elements | 1,390.2 | 207.2 | 6.71× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,000.0 | 890.0 | 6.74× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 3,100.0 | 6.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 200.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| ones | 1,024 elements | 1,270.1 | 186.8 | 6.80× faster |
| nansum | 1,024 elements, finite/NaN | 10,111.5 | 1,486.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 1,100.0 | 6.82× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,845.0 | 2,900.0 | 6.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,470.0 | 360.0 | 6.86× faster |
| ravel multi index | 1,024 elements | 6,288.5 | 909.5 | 6.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,050.0 | 6.95× faster |
| operator.matmul | 3 elements | 965.5 | 138.5 | 6.97× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,715.0 | 960.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,600.0 | 2,800.0 | 7.00× faster |
| ones like | 3 elements | 1,300.5 | 185.0 | 7.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,460.0 | 4,190.0 | 7.03× faster |
| Array method: any | 1,024 elements | 2,821.0 | 401.0 | 7.03× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 210.0 | 7.05× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 210.0 | 7.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,480.0 | 210.0 | 7.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,100.0 | 2,700.0 | 7.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,250.0 | 600.0 | 7.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,190.0 | 450.0 | 7.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,750.0 | 670.0 | 7.09× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,270.0 | 460.0 | 7.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,570.0 | 4,570.0 | 7.13× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,425.0 | 900.0 | 7.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,875.0 | 540.0 | 7.18× faster |
| operator.left shift | 1,024 elements | 1,898.8 | 264.6 | 7.18× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,725.0 | 240.0 | 7.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 1,000.0 | 7.20× faster |
| prod | 3 elements | 1,383.0 | 191.0 | 7.24× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,135.0 | 3,330.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,350.0 | 600.0 | 7.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 8,750.0 | 1,200.0 | 7.29× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,100.0 | 3,700.0 | 7.32× faster |
| inner | 3 elements | 930.0 | 126.5 | 7.35× faster |
| ones like | 1,024 elements | 1,725.0 | 233.5 | 7.39× faster |
| Arguments: unique options | 512 elements | 34,150.0 | 4,620.0 | 7.39× faster |
| Output reuse: sum | 8 × 3, float64 | 2,145.0 | 290.0 | 7.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,000.0 | 7.40× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,300.0 | 850.0 | 7.41× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,550.0 | 880.0 | 7.44× faster |
| sin | 1,024 elements | 4,158.3 | 554.8 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,500.0 | 3,400.0 | 7.50× faster |
| round | 3 elements | 1,069.7 | 142.1 | 7.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,550.0 | 1,000.0 | 7.55× faster |
| cos | 1,024 elements | 4,115.0 | 544.0 | 7.56× faster |
| zeros like | 1,024 elements | 1,410.3 | 185.7 | 7.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,680.0 | 220.0 | 7.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,830.0 | 630.0 | 7.67× faster |
| ones | 3 elements | 941.4 | 122.3 | 7.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 323,270.0 | 41,985.0 | 7.70× faster |
| Arguments: interp period | 8 elements | 10,995.0 | 1,420.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,600.0 | 2,000.0 | 7.80× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,040.0 | 260.0 | 7.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,745.0 | 600.0 | 7.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,100.0 | 3,300.0 | 7.91× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,060.0 | 260.0 | 7.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,870.0 | 990.0 | 7.95× faster |
| mean | 1,024 elements | 3,154.0 | 396.5 | 7.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,300.0 | 7.97× faster |
| indices | 2 × 2 | 2,722.0 | 341.5 | 7.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,720.0 | 590.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,450.0 | 430.0 | 8.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,200.0 | 270.0 | 8.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,975.0 | 600.0 | 8.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| cumsum | 3 elements | 1,683.5 | 201.0 | 8.38× faster |
| clip | 3 elements | 2,087.1 | 248.8 | 8.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,830.0 | 3,430.0 | 8.41× faster |
| Output reuse: all | 8 × 3, float64 | 2,285.0 | 270.0 | 8.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,300.0 | 1,800.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,050.0 | 240.0 | 8.54× faster |
| isneginf | 3 elements | 1,433.0 | 166.0 | 8.63× faster |
| Output reuse: take | 8 × 3, float64 | 1,825.0 | 210.0 | 8.69× faster |
| unique: return index | 8 elements | 5,565.0 | 640.0 | 8.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,310.0 | 610.0 | 8.70× faster |
| linspace | 1,024 elements | 6,408.0 | 734.9 | 8.72× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,660.0 | 190.0 | 8.74× faster |
| hstack | 3 elements | 1,739.7 | 197.1 | 8.83× faster |
| diagflat | 32 elements | 4,850.0 | 547.5 | 8.86× faster |
| random.uniform | 3 elements | 2,141.5 | 241.5 | 8.87× faster |
| any | 3 elements | 2,303.0 | 259.5 | 8.87× faster |
| Output reuse: any | 8 × 3, float64 | 2,310.0 | 260.0 | 8.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,385.0 | 380.0 | 8.91× faster |
| zeros like | 3 elements | 1,126.3 | 126.4 | 8.91× faster |
| linspace: dtype=int64 | 8 samples | 6,250.0 | 700.0 | 8.93× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,190.0 | 580.0 | 8.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D vector dot product | pre-existing rows | 715.6 | 79.0 | 9.06× faster |
| 3D vector dot product | pre-existing rows | 726.7 | 79.8 | 9.11× faster |
| ptp | 3 elements | 2,406.0 | 261.0 | 9.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,030.0 | 220.0 | 9.23× faster |
| repeat | 1,024 elements | 7,140.5 | 766.5 | 9.32× faster |
| dot | 3 elements | 763.4 | 81.6 | 9.36× faster |
| interp.periodic | 3 elements | 11,667.5 | 1,246.0 | 9.36× faster |
| amin | 3 elements | 1,330.2 | 141.7 | 9.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,900.0 | 200.0 | 9.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| amax | 3 elements | 1,374.2 | 142.6 | 9.64× faster |
| diagflat | 3 elements | 4,262.5 | 442.0 | 9.64× faster |
| tile | 1,024 elements | 3,332.5 | 344.5 | 9.67× faster |
| outer | 3 elements | 2,312.0 | 239.0 | 9.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,340.0 | 550.0 | 9.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,040.0 | 210.0 | 9.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 1,400.0 | 9.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,970.0 | 500.0 | 9.94× faster |
| Output reuse: take | 512 × 3, float64 | 6,075.0 | 610.0 | 9.96× faster |
| isposinf | 3 elements | 1,755.0 | 176.0 | 9.97× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,600.0 | 10.00× faster |
| std | 1,024 elements | 12,314.5 | 1,225.5 | 10.05× faster |
| sum | 3 elements | 1,407.0 | 138.0 | 10.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,985.0 | 2,050.0 | 10.24× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,050.0 | 200.0 | 10.25× faster |
| cumprod | 3 elements | 1,488.1 | 144.1 | 10.33× faster |
| var | 1,024 elements | 11,618.0 | 1,122.0 | 10.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,245.0 | 1,950.0 | 10.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,255.0 | 5,500.0 | 10.41× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,100.0 | 2,500.0 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 1,300.0 | 10.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,490.0 | 5,470.0 | 10.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,185.0 | 1,920.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 1,300.0 | 10.58× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,985.0 | 470.0 | 10.61× faster |
| linspace: dtype=float64 | 8 samples | 5,630.0 | 530.0 | 10.62× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,165.0 | 390.0 | 10.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 1,300.0 | 10.69× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,250.0 | 2,350.0 | 10.74× faster |
| Output reuse: all | 512 × 3, float64 | 10,150.0 | 940.0 | 10.80× faster |
| arccos | 1,024 elements | 6,726.1 | 620.2 | 10.85× faster |
| linspace: dtype=bool | 8 samples | 5,900.0 | 540.0 | 10.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,865.0 | 5,450.0 | 10.98× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,445.0 | 220.0 | 11.11× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,705.0 | 5,550.0 | 11.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,600.0 | 5,000.0 | 11.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,235.0 | 380.0 | 11.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,705.0 | 600.0 | 11.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,000.0 | 2,500.0 | 11.20× faster |
| tan | 1,024 elements | 6,583.0 | 584.2 | 11.27× faster |
| unique: axis=0, return counts | 512 × 2 | 224,165.0 | 19,885.0 | 11.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,075.0 | 270.0 | 11.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,790.0 | 5,160.0 | 11.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,950.0 | 1,300.0 | 11.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,170.0 | 5,140.0 | 11.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,085.0 | 5,115.0 | 11.55× faster |
| 3D vector squared length | pre-existing rows | 804.1 | 69.4 | 11.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,950.0 | 1,200.0 | 11.62× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,800.0 | 4,700.0 | 11.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| squared length | 3 elements | 822.9 | 70.5 | 11.67× faster |
| mean | 3 elements | 2,606.0 | 222.5 | 11.71× faster |
| nansum | 3 elements, finite/NaN | 4,289.0 | 365.5 | 11.73× faster |
| 2D vector squared length | pre-existing rows | 802.0 | 68.3 | 11.74× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,540.0 | 5,060.0 | 11.77× faster |
| linspace: endpoint=False | 8 samples | 4,515.0 | 380.0 | 11.88× faster |
| linspace: retstep=True | 8 samples | 5,040.0 | 420.0 | 12.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,720.0 | 310.0 | 12.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,000.0 | 1,400.0 | 12.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,685.0 | 220.0 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 1,200.0 | 12.25× faster |
| unique: axis=0, return index | 512 × 2 | 241,775.0 | 19,730.0 | 12.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,740.0 | 300.0 | 12.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,050.0 | 400.0 | 12.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,400.0 | 12.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| unravel index | 1,024 elements | 15,491.0 | 1,211.5 | 12.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 1,000.0 | 13.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,370.0 | 1,320.0 | 13.16× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 261,935.0 | 19,865.0 | 13.19× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,245.0 | 530.0 | 13.67× faster |
| tile | 3 elements | 2,790.5 | 200.0 | 13.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 900.0 | 14.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,800.0 | 270.0 | 14.07× faster |
| any | 1,024 elements | 3,678.5 | 260.0 | 14.15× faster |
| 3D vector distance | pre-existing rows | 1,957.8 | 136.9 | 14.30× faster |
| random.seed | seed value | 1,418.5 | 99.0 | 14.33× faster |
| linalg.norm | 3 elements | 1,352.7 | 93.6 | 14.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,200.0 | 14.50× faster |
| 3D vector length (norm) | pre-existing rows | 1,338.9 | 91.3 | 14.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,710.0 | 1,750.0 | 14.69× faster |
| distance | 3 elements | 2,069.5 | 140.4 | 14.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 900.0 | 14.78× faster |
| all | 3 elements | 2,231.7 | 150.8 | 14.80× faster |
| 2D vector length (norm) | pre-existing rows | 1,351.4 | 91.0 | 14.85× faster |
| squared distance | 3 elements | 1,333.5 | 89.2 | 14.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| argwhere | 3 elements | 2,367.9 | 157.1 | 15.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,415.0 | 3,920.0 | 15.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,505.0 | 3,910.0 | 15.22× faster |
| roll | 1,024 elements | 8,310.0 | 541.5 | 15.35× faster |
| 3D vector squared distance | pre-existing rows | 1,359.9 | 87.5 | 15.54× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,890.0 | 185.0 | 15.62× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,800.0 | 3,820.0 | 15.65× faster |
| Output reuse: mean | 8 × 3, float64 | 4,540.0 | 290.0 | 15.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 2D vector distance | pre-existing rows | 2,128.0 | 133.8 | 15.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,805.0 | 3,760.0 | 15.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,100.0 | 15.91× faster |
| 2D vector squared distance | pre-existing rows | 1,351.8 | 84.9 | 15.92× faster |
| linalg.det | 3 × 3 | 2,971.8 | 186.0 | 15.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 300.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| determinant | 3 × 3 | 2,981.4 | 184.8 | 16.13× faster |
| random.randint | 3 elements | 4,898.5 | 300.5 | 16.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.0 | 800.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| Output reuse: any | 512 × 3, float64 | 9,460.0 | 570.0 | 16.60× faster |
| in-place mod | 1,024 elements | 8,400.0 | 500.0 | 16.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,400.0 | 200.0 | 17.00× faster |
| Output reuse: std | 8 × 3, float64 | 11,600.0 | 670.0 | 17.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| unique | 1,024 elements | 13,781.0 | 776.2 | 17.75× faster |
| roll | 3 elements | 7,382.0 | 415.0 | 17.79× faster |
| normalize | 3 elements | 2,294.4 | 128.9 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| nanmax | 3 elements, finite/NaN | 2,858.5 | 159.0 | 17.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| Output reuse: var | 8 × 3, float64 | 11,425.0 | 630.0 | 18.13× faster |
| 3D vector normalization | pre-existing rows | 2,282.8 | 125.4 | 18.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 2D vector normalization | pre-existing rows | 2,278.2 | 123.2 | 18.49× faster |
| unique: return counts | 8 elements | 10,000.0 | 540.0 | 18.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| nanmin | 3 elements, finite/NaN | 3,055.0 | 159.5 | 19.15× faster |
| linspace | 3 elements | 5,056.5 | 260.8 | 19.39× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,185.0 | 2,870.0 | 19.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,800.0 | 600.0 | 19.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 76,155.0 | 3,780.0 | 20.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 600.0 | 20.17× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,350.0 | 560.0 | 20.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 600.0 | 20.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,590.0 | 760.0 | 20.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,670.0 | 710.0 | 20.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,500.0 | 600.0 | 20.83× faster |
| Arguments: var correction | 8 × 3, float64 | 11,285.0 | 540.0 | 20.90× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,855.0 | 2,680.0 | 21.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,980.0 | 880.0 | 21.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 17,500.0 | 800.0 | 21.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,865.0 | 220.0 | 22.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,015.0 | 2,480.0 | 22.18× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,600.0 | 3,300.0 | 22.61× faster |
| Arguments: unique equal nan | 8 elements | 10,245.0 | 450.0 | 22.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,960.0 | 3,530.0 | 22.93× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,950.0 | 600.0 | 23.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 500.0 | 23.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,200.0 | 600.0 | 23.67× faster |
| Array protocol: contains | 3 int64 elements | 1,658.3 | 69.5 | 23.86× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,005.0 | 2,380.0 | 23.95× faster |
| Arguments: unique options | 8 elements | 19,235.0 | 800.0 | 24.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,515.0 | 3,370.0 | 24.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,780.0 | 480.0 | 24.54× faster |
| Arguments: std correction | 8 × 3, float64 | 11,640.0 | 450.0 | 25.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,200.0 | 430.0 | 26.05× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,730.0 | 440.0 | 26.66× faster |
| unique | 3 elements | 7,700.0 | 266.4 | 28.90× faster |
| isclose | 3 elements | 15,259.5 | 418.0 | 36.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,570.0 | 1,000.0 | 43.57× faster |
| std | 3 elements | 10,365.5 | 218.0 | 47.55× faster |
| unique: axis=0, return index | 8 × 2 | 32,050.0 | 650.0 | 49.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,555.0 | 920.0 | 53.86× faster |
| unique: axis=0, return counts | 8 × 2 | 38,785.0 | 650.0 | 59.67× faster |
| allclose | 3 elements | 17,254.0 | 264.5 | 65.23× faster |
| var | 3 elements | 10,579.5 | 160.5 | 65.92× faster |
| cross | 3 elements | 17,618.0 | 139.3 | 126.48× faster |
| 3D vector cross product | pre-existing rows | 18,462.0 | 134.7 | 137.06× faster |
| Array protocol: repr | 3 int64 elements | 21,976.0 | 107.6 | 204.24× faster |
| coplanar | 4 points | 23,443.0 | 72.5 | 323.35× faster |
| coplanar | 1,024 points | 1,439,815.0 | 2,063.0 | 697.92× faster |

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
