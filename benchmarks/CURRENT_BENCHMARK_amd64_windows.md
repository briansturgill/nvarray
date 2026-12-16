# nvarray full benchmark (amd64, windows)

**2026-12-16 06:36 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 92.5 | 95.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.5 | 95.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 94.0 | 95.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.9 | 54.3 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 54.3 | 54.1 | 1.00× faster |
| Array method: tobytes | 3 elements | 101.4 | 100.6 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,300.0 | 19,395.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 28,260.0 | 26,910.0 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,960.0 | 1.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,465.0 | 26,840.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,950.0 | 9,380.0 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,440.0 | 7,950.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,625.0 | 12,810.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,340.0 | 8,740.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,760.0 | 11,810.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,540.0 | 9,740.0 | 1.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| log1p | 1,024 elements | 7,821.0 | 7,142.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,881.5 | 17,215.5 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,000.0 | 1.10× faster |
| Output reuse: exp | 512 × 3, float64 | 7,960.0 | 7,220.0 | 1.10× faster |
| log2 | 1,024 elements | 9,311.0 | 8,423.5 | 1.11× faster |
| sinh | 1,024 elements | 8,800.5 | 7,955.5 | 1.11× faster |
| exp | 1,024 elements | 5,466.5 | 4,913.5 | 1.11× faster |
| log10 | 1,024 elements | 6,105.5 | 5,468.0 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 246.5 | 220.0 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,560.0 | 5,850.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,671.0 | 77,219.5 | 1.12× faster |
| Array method: tolist | 3 elements | 138.3 | 122.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,694.4 | 2,389.5 | 1.13× faster |
| expm1 | 1,024 elements | 6,579.5 | 5,825.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,237.0 | 65,693.5 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,405.0 | 7,420.0 | 1.13× faster |
| sin out | 512 elements | 3,070.0 | 2,710.0 | 1.13× faster |
| log | 1,024 elements | 5,810.0 | 5,120.0 | 1.13× faster |
| arcsin | 1,024 elements | 6,970.5 | 6,119.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 345.7 | 299.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 16,930.0 | 14,475.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 735.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,662.0 | 55,958.0 | 1.17× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 720.0 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,720.0 | 3,955.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,440.5 | 44,666.5 | 1.20× faster |
| Output reuse: log | 512 × 3, float64 | 8,730.0 | 7,270.0 | 1.20× faster |
| arctan | 1,024 elements | 6,038.0 | 5,004.5 | 1.21× faster |
| Array method: reshape | 1,024 elements | 214.2 | 175.7 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| minimum | 1,024 elements | 806.3 | 652.4 | 1.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,050.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 204.0 | 164.5 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,130.0 | 900.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,340.0 | 11,220.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,650.0 | 1,270.0 | 1.30× faster |
| Array method: transpose | 3 elements | 248.0 | 189.5 | 1.31× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,610.0 | 11,040.0 | 1.32× faster |
| Array method: transpose | 1,024 elements | 250.5 | 188.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 168.0 | 124.5 | 1.35× faster |
| Output reuse: sin | 512 × 3, float64 | 5,180.0 | 3,830.0 | 1.35× faster |
| maximum | 1,024 elements | 799.8 | 586.5 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,700.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| frombuffer | 1,024 elements | 329.0 | 235.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,442.9 | 2,447.1 | 1.41× faster |
| logical not | 1,024 elements | 1,187.0 | 839.9 | 1.41× faster |
| float64 | scalar 1,024 | 138.0 | 97.5 | 1.42× faster |
| Array method: reshape | 3 elements | 224.2 | 156.9 | 1.43× faster |
| iterable | 3 elements | 128.5 | 89.5 | 1.44× faster |
| isnan | 1,024 elements | 720.5 | 501.0 | 1.44× faster |
| divide | 1,024 elements | 988.8 | 685.8 | 1.44× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,070.0 | 4,205.0 | 1.44× faster |
| true divide | 1,024 elements | 1,038.2 | 716.0 | 1.45× faster |
| float64 | scalar 3 | 140.0 | 96.5 | 1.45× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| power | 3 elements | 490.3 | 333.7 | 1.47× faster |
| pow | 3 elements | 491.3 | 333.7 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| iterable | 1,024 elements | 131.5 | 89.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 455.0 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,600.0 | 1.50× faster |
| sqrt | 1,024 elements | 1,146.1 | 753.5 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,050.0 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| trunc | 1,024 elements | 795.0 | 511.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,600.0 | 13,800.0 | 1.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,835.0 | 1,810.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 14,200.0 | 1.57× faster |
| isfinite | 1,024 elements | 750.0 | 474.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,000.0 | 13,900.0 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| negative | 1,024 elements | 713.4 | 448.7 | 1.59× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,100.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 13,500.0 | 1.59× faster |
| sqrt out | 512 elements | 830.0 | 520.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 841.0 | 523.8 | 1.61× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| add | 3 elements | 441.9 | 274.7 | 1.61× faster |
| fmax | 1,024 elements | 906.5 | 563.0 | 1.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 750.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| fmin | 1,024 elements | 913.5 | 565.0 | 1.62× faster |
| floor | 1,024 elements | 722.2 | 446.6 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,200.0 | 1.64× faster |
| subtract | 3 elements | 432.5 | 264.2 | 1.64× faster |
| Array method: ravel | 1,024 elements | 148.0 | 90.4 | 1.64× faster |
| abs | 1,024 elements | 735.6 | 448.4 | 1.64× faster |
| ceil | 1,024 elements | 769.1 | 467.6 | 1.64× faster |
| mod | 3 elements | 473.7 | 287.9 | 1.65× faster |
| Array method: ravel | 3 elements | 148.6 | 90.3 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.0 | 935.0 | 1.65× faster |
| absolute | 1,024 elements | 739.1 | 448.1 | 1.65× faster |
| multiply | 3 elements | 451.5 | 273.6 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 874.3 | 522.5 | 1.67× faster |
| fmin.different | 1,024 elements | 863.5 | 515.0 | 1.68× faster |
| remainder | 3 elements | 483.7 | 288.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| linalg.norm | 1,024 elements | 1,509.9 | 890.6 | 1.70× faster |
| zeros | 3 elements | 187.8 | 110.5 | 1.70× faster |
| integer abs | 1,024 elements, int64 | 1,020.2 | 599.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 1,038.8 | 606.5 | 1.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,720.0 | 7,425.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 3,000.0 | 1.72× faster |
| Output reuse: exp | 8 × 3, float64 | 515.0 | 300.0 | 1.72× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,460.0 | 15,920.0 | 1.72× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| nvarray | 3 elements | 197.4 | 113.7 | 1.74× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,295.0 | 745.0 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 2,900.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,244.6 | 2,431.8 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,090.1 | 4,061.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,950.0 | 3,400.0 | 1.75× faster |
| Output reuse: arcsin | 8 × 3, float64 | 595.0 | 340.0 | 1.75× faster |
| signbit | 1,024 elements | 701.5 | 398.5 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,485.0 | 15,585.0 | 1.76× faster |
| empty | 3 elements | 196.5 | 111.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,700.0 | 1.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,550.0 | 16,100.0 | 1.77× faster |
| ndim | 1,024 elements | 214.0 | 120.5 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| zeros | 1,024 elements | 328.0 | 183.9 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,650.0 | 1.79× faster |
| var | 3 elements | 9,905.0 | 5,529.5 | 1.79× faster |
| ndim | 3 elements | 216.0 | 120.5 | 1.79× faster |
| fabs | 3 elements | 368.0 | 205.0 | 1.80× faster |
| interp.periodic | 1,024 elements | 47,114.0 | 26,223.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,500.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 3,500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 610.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,150.0 | 5,600.0 | 1.81× faster |
| Array method: astype | 1,024 elements | 1,002.8 | 551.9 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| logical and | 1,024 elements | 1,527.6 | 838.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 5,800.0 | 1.83× faster |
| trunc | 3 elements | 432.5 | 236.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 12,400.0 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 3,876.4 | 2,115.1 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,250.0 | 3,400.0 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 2,633.9 | 1,432.8 | 1.84× faster |
| Array method: max | 1,024 elements | 898.6 | 487.7 | 1.84× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,085.4 | 588.8 | 1.84× faster |
| divide | 3 elements | 406.6 | 220.3 | 1.85× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 390.0 | 1.85× faster |
| integer mod | 1,024 elements, int64 | 7,954.0 | 4,307.3 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,800.0 | 11,800.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,035.0 | 560.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,950.0 | 12,400.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,700.0 | 1.85× faster |
| integer remainder | 1,024 elements, int64 | 7,971.1 | 4,298.2 | 1.85× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,250.0 | 1.87× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 910.0 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 380.0 | 1.87× faster |
| true divide | 3 elements | 433.2 | 231.7 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,395.0 | 7,160.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,550.0 | 3,500.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 494.3 | 263.9 | 1.87× faster |
| normalize | 1,024 elements | 3,083.0 | 1,645.5 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,034.5 | 4,283.1 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,350.0 | 11,900.0 | 1.88× faster |
| empty like | 3 elements | 333.5 | 177.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 498.6 | 263.7 | 1.89× faster |
| fromiter | 3 elements | 590.0 | 312.0 | 1.89× faster |
| var | 1,024 elements | 12,163.0 | 6,425.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| size | 3 elements | 252.5 | 133.0 | 1.90× faster |
| floor divide | 3 elements | 475.5 | 249.5 | 1.91× faster |
| size | 1,024 elements | 253.5 | 133.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 2,771.4 | 1,447.5 | 1.91× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 390.0 | 1.92× faster |
| arcsinh | 3 elements | 478.0 | 248.5 | 1.92× faster |
| mod | 1,024 elements | 14,942.0 | 7,762.4 | 1.92× faster |
| not equal | 1,024 elements | 729.4 | 378.6 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,731.0 | 1,416.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,150.0 | 2,150.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| nvarray | 1,024 elements | 337.7 | 173.3 | 1.95× faster |
| isscalar | 3 elements | 658.0 | 337.5 | 1.95× faster |
| integer add | 3 elements, int64 | 414.4 | 212.4 | 1.95× faster |
| multiply | 1,024 elements | 802.6 | 411.1 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| isscalar | 1,024 elements | 659.0 | 337.5 | 1.95× faster |
| subtract | 1,024 elements | 799.4 | 409.0 | 1.95× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 660.0 | 1.95× faster |
| less equal | 1,024 elements | 716.8 | 365.9 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 250.0 | 1.96× faster |
| remainder | 1,024 elements | 15,285.0 | 7,776.7 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,500.0 | 1.97× faster |
| square | 3 elements | 402.0 | 203.5 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,600.0 | 8,900.0 | 1.98× faster |
| empty | 1,024 elements | 242.4 | 122.5 | 1.98× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,760.0 | 12,000.0 | 1.98× faster |
| array | 3 elements | 386.2 | 194.6 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 720.0 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,370.0 | 1,190.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 501.8 | 251.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 530.0 | 265.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,810.0 | 900.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,250.0 | 9,050.0 | 2.02× faster |
| left shift | 3 elements | 407.4 | 201.8 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,685.0 | 1,325.0 | 2.03× faster |
| log1p | 3 elements | 427.5 | 210.5 | 2.03× faster |
| frombuffer.writable | 1,024 elements | 237.0 | 116.5 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,900.0 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 265.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 422.9 | 207.3 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 700.0 | 2.04× faster |
| logical xor | 3 elements | 426.1 | 208.4 | 2.04× faster |
| sin out | 8 elements | 440.0 | 215.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,100.0 | 2.05× faster |
| sinh | 3 elements | 448.5 | 218.5 | 2.05× faster |
| bincount | 3 elements | 434.5 | 211.5 | 2.05× faster |
| Array method: min | 1,024 elements | 950.5 | 461.8 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,940.0 | 2,400.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,350.0 | 2.06× faster |
| pow | 1,024 elements | 18,339.0 | 8,899.6 | 2.06× faster |
| right shift | 3 elements | 431.8 | 209.5 | 2.06× faster |
| frombuffer.writable | 3 elements | 240.5 | 116.5 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 510.0 | 247.0 | 2.06× faster |
| rint | 3 elements | 412.0 | 199.5 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 450.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 8,900.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,600.0 | 8,500.0 | 2.07× faster |
| power | 1,024 elements | 18,371.0 | 8,866.4 | 2.07× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 410.0 | 2.07× faster |
| Output reuse: square | 8 × 3, float64 | 415.0 | 200.0 | 2.08× faster |
| greater | 1,024 elements | 698.5 | 336.5 | 2.08× faster |
| greater equal | 1,024 elements | 699.7 | 336.4 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,700.0 | 8,500.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,000.0 | 1,440.0 | 2.08× faster |
| logical or | 3 elements | 429.0 | 205.8 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 505.6 | 242.3 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.0 | 690.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| arctan | 3 elements | 419.5 | 201.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,250.0 | 9,200.0 | 2.09× faster |
| arcsin | 3 elements | 443.0 | 211.5 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 448.5 | 213.7 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 510.2 | 242.6 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 4,800.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,800.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 950.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| isinf | 1,024 elements | 760.0 | 360.0 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 6,125.4 | 2,900.1 | 2.11× faster |
| expm1 | 3 elements | 442.5 | 209.5 | 2.11× faster |
| equal | 1,024 elements | 712.5 | 337.1 | 2.11× faster |
| less | 1,024 elements | 702.7 | 332.1 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,350.0 | 3,000.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| exp | 3 elements | 433.5 | 204.5 | 2.12× faster |
| arctan2 | 1,024 elements | 13,572.0 | 6,395.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 449.1 | 211.5 | 2.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,995.0 | 1,410.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| log | 3 elements | 435.5 | 204.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 420.0 | 196.7 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,950.0 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,650.0 | 2,640.0 | 2.14× faster |
| deg2rad | 3 elements | 395.0 | 184.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 4,800.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 3,000.0 | 2.15× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| matmul | 1,024 elements | 1,056.3 | 491.3 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,100.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| in-place power | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 420.0 | 2.17× faster |
| arctan2 | 3 elements | 448.9 | 206.8 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,100.0 | 12,000.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,500.0 | 8,500.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,500.0 | 8,500.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| log10 | 3 elements | 439.0 | 201.5 | 2.18× faster |
| argmax | 1,024 elements | 1,339.5 | 614.5 | 2.18× faster |
| Array method: flatten | 3 elements | 295.7 | 135.5 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,420.0 | 650.0 | 2.18× faster |
| where(condition): 2d | 512 × 2 | 6,690.0 | 3,060.0 | 2.19× faster |
| degrees | 3 elements | 372.8 | 170.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| integer greater | 1,024 elements, int64 | 779.1 | 355.5 | 2.19× faster |
| Array method: copy | 3 elements | 295.1 | 134.2 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,450.0 | 12,000.0 | 2.20× faster |
| dot | 1,024 elements | 838.1 | 380.1 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,700.0 | 2.21× faster |
| radians | 3 elements | 388.7 | 176.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,050.0 | 5,900.0 | 2.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 420.0 | 2.21× faster |
| integer power | 3 elements, int64 | 414.8 | 187.3 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 12,000.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,500.0 | 11,500.0 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| where(condition): 1d | 512 elements | 2,020.0 | 910.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,450.0 | 1,100.0 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| integer less | 1,024 elements, int64 | 778.8 | 349.5 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,850.0 | 11,600.0 | 2.23× faster |
| integer pow | 3 elements, int64 | 417.7 | 187.2 | 2.23× faster |
| rad2deg | 3 elements | 381.9 | 171.1 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,800.0 | 12,000.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| integer greater equal | 1,024 elements, int64 | 791.9 | 353.5 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 799.7 | 356.9 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,660.0 | 740.0 | 2.24× faster |
| rint | 1,024 elements | 796.5 | 355.0 | 2.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,505.0 | 14,470.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 11,500.0 | 2.25× faster |
| signbit | 3 elements | 431.0 | 191.0 | 2.26× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 270.0 | 2.26× faster |
| integer remainder | 3 elements, int64 | 433.6 | 191.7 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| where(condition): 1d | 8 elements | 430.0 | 190.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,050.0 | 11,500.0 | 2.27× faster |
| bitwise and | 3 elements | 422.4 | 185.2 | 2.28× faster |
| integer mod | 3 elements, int64 | 432.6 | 189.5 | 2.28× faster |
| cumprod | 1,024 elements | 4,987.1 | 2,182.6 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| frombuffer | 3 elements | 266.5 | 116.0 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,900.0 | 3,000.0 | 2.30× faster |
| bitwise xor | 3 elements | 422.8 | 183.2 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| isnan | 3 elements | 441.5 | 190.5 | 2.32× faster |
| isinf | 3 elements | 451.0 | 193.5 | 2.33× faster |
| column stack | 1,024 elements | 3,481.0 | 1,492.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| bitwise or | 3 elements | 427.6 | 183.1 | 2.34× faster |
| integer equal | 3 elements, int64 | 420.6 | 179.9 | 2.34× faster |
| integer less | 3 elements, int64 | 424.9 | 180.9 | 2.35× faster |
| integer greater | 3 elements, int64 | 424.7 | 180.6 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| integer greater equal | 3 elements, int64 | 419.0 | 178.0 | 2.35× faster |
| isfinite | 3 elements | 445.0 | 189.0 | 2.35× faster |
| floor divide | 1,024 elements | 14,779.0 | 6,267.7 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,141.4 | 907.6 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 476.4 | 201.7 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 3,300.0 | 2.36× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,138.8 | 904.0 | 2.37× faster |
| hypot | 3 elements | 438.2 | 185.1 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer operator.add | 3 elements, int64 | 459.4 | 193.9 | 2.37× faster |
| integer not equal | 3 elements, int64 | 422.5 | 178.2 | 2.37× faster |
| Array method: astype | 3 elements | 375.4 | 158.1 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| floor | 3 elements | 392.9 | 165.4 | 2.38× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 740.0 | 2.38× faster |
| square | 1,024 elements | 733.0 | 308.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 429.2 | 180.0 | 2.38× faster |
| ceil | 3 elements | 409.2 | 171.4 | 2.39× faster |
| Output reuse: concatenate | 8 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| logical and | 3 elements | 421.5 | 176.2 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,800.0 | 2.39× faster |
| greater | 3 elements | 428.5 | 178.9 | 2.40× faster |
| not equal | 3 elements | 452.4 | 188.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| Output reuse: amax | 512 × 3, float64 | 16,385.0 | 6,820.0 | 2.40× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 390.0 | 2.41× faster |
| Output reuse: amin | 512 × 3, float64 | 16,360.0 | 6,780.0 | 2.41× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 310.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 470.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| copysign | 3 elements | 459.5 | 189.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,850.0 | 2.43× faster |
| integer equal | 1,024 elements, int64 | 739.5 | 303.9 | 2.43× faster |
| greater equal | 3 elements | 441.8 | 181.3 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| operator.matmul | 1,024 elements | 1,033.5 | 423.5 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,160.0 | 475.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,500.0 | 5,100.0 | 2.45× faster |
| round.decimals | 3 elements | 2,516.0 | 1,026.0 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,150.0 | 2,100.0 | 2.45× faster |
| inner | 1,024 elements | 1,052.5 | 429.0 | 2.45× faster |
| less equal | 3 elements | 428.9 | 174.6 | 2.46× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,155.0 | 470.0 | 2.46× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 615.0 | 250.0 | 2.46× faster |
| integer divmod | 3 elements, int64 | 1,063.8 | 432.3 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,800.0 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,840.0 | 1,555.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 496.2 | 200.8 | 2.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 1,800.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 8,250.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 380.0 | 2.47× faster |
| squeeze | 1 × 16 × 64 | 386.0 | 156.0 | 2.47× faster |
| integer not equal | 1,024 elements, int64 | 763.5 | 308.2 | 2.48× faster |
| equal | 3 elements | 432.6 | 174.5 | 2.48× faster |
| copy | 3 elements | 547.0 | 220.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 10,400.0 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 472.9 | 190.6 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,350.0 | 8,200.0 | 2.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,940.0 | 780.0 | 2.49× faster |
| reshape | 1,024 elements | 731.0 | 293.5 | 2.49× faster |
| integer operator.less | 1,024 elements, int64 | 838.2 | 336.5 | 2.49× faster |
| less | 3 elements | 438.6 | 176.0 | 2.49× faster |
| log2 | 3 elements | 539.0 | 216.0 | 2.50× faster |
| logical or | 1,024 elements | 1,548.2 | 619.8 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| indices | 32 × 32 | 4,143.5 | 1,656.5 | 2.50× faster |
| integer negative | 1,024 elements, int64 | 704.2 | 281.1 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,400.0 | 4,550.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,300.0 | 7,300.0 | 2.51× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 450.0 | 2.51× faster |
| linspace: dtype=float64 | 512 samples | 6,340.0 | 2,520.0 | 2.52× faster |
| fmin | 3 elements | 488.5 | 194.0 | 2.52× faster |
| operator.divmod | 3 elements | 1,154.7 | 458.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 7,200.0 | 2.53× faster |
| integer operator.power | 1,024 elements, int64 | 2,237.0 | 884.4 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: interp period | 512 elements | 21,580.0 | 8,490.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,550.0 | 1,000.0 | 2.55× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| nonzero | 3 elements | 603.5 | 235.0 | 2.57× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 393.0 | 153.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| diagonal | 32 × 32 | 731.5 | 284.0 | 2.58× faster |
| operator.left shift | 3 elements | 474.1 | 184.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,800.0 | 10,400.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,550.0 | 6,800.0 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| fmax | 3 elements | 490.0 | 189.5 | 2.59× faster |
| around.decimals | 3 elements | 2,528.0 | 977.0 | 2.59× faster |
| tan | 3 elements | 387.9 | 149.9 | 2.59× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 881.6 | 340.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,950.0 | 7,700.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 10,400.0 | 2.59× faster |
| arccos | 3 elements | 415.8 | 160.4 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,450.0 | 10,200.0 | 2.59× faster |
| nanmax | 1,024 elements, finite/NaN | 3,430.5 | 1,322.5 | 2.59× faster |
| transpose | 16 × 64 | 420.5 | 162.0 | 2.60× faster |
| minimum | 3 elements | 432.8 | 166.7 | 2.60× faster |
| transpose | 1 × 3 | 419.5 | 161.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| invert | 3 elements | 381.9 | 146.6 | 2.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,345.0 | 900.0 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 473.3 | 181.6 | 2.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 871.8 | 334.5 | 2.61× faster |
| bitwise not | 3 elements | 397.0 | 152.2 | 2.61× faster |
| operator.floordiv | 3 elements | 490.9 | 188.1 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| operator.right shift | 3 elements | 474.9 | 181.7 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,650.0 | 7,500.0 | 2.62× faster |
| Array method: flatten | 1,024 elements | 523.4 | 199.6 | 2.62× faster |
| bitwise invert | 3 elements | 399.0 | 152.1 | 2.62× faster |
| concatenate | 1,024 elements | 1,326.5 | 505.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Array method: copy | 1,024 elements | 531.5 | 202.2 | 2.63× faster |
| maximum | 3 elements | 439.1 | 166.9 | 2.63× faster |
| logical xor | 1,024 elements | 2,087.9 | 793.5 | 2.63× faster |
| integer positive | 3 elements, int64 | 384.5 | 146.1 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,500.0 | 2.64× faster |
| sin | 3 elements | 384.7 | 145.7 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 9,800.0 | 2.64× faster |
| positive | 3 elements | 396.3 | 149.9 | 2.64× faster |
| concatenate | 3 elements | 807.0 | 305.0 | 2.65× faster |
| shape | 3 elements | 239.5 | 90.5 | 2.65× faster |
| shape | 1,024 elements | 239.5 | 90.5 | 2.65× faster |
| cos | 3 elements | 400.7 | 151.4 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,300.0 | 9,550.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,300.0 | 2,000.0 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| Output reuse: sign | 512 × 3, float64 | 1,590.0 | 600.0 | 2.65× faster |
| squared length | 1,024 elements | 969.8 | 365.5 | 2.65× faster |
| integer operator.power | 3 elements, int64 | 457.3 | 172.0 | 2.66× faster |
| integer operator.negative | 1,024 elements, int64 | 712.1 | 267.8 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,800.0 | 9,700.0 | 2.66× faster |
| logical not | 3 elements | 387.9 | 145.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,600.0 | 6,600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| count nonzero | 3 elements | 316.0 | 118.5 | 2.67× faster |
| sign | 3 elements | 389.9 | 146.2 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.0 | 9,800.0 | 2.67× faster |
| integer subtract | 1,024 elements, int64 | 1,042.0 | 388.5 | 2.68× faster |
| nanmin | 1,024 elements, finite/NaN | 3,468.5 | 1,292.5 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| result type | 3 elements | 222.1 | 82.5 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| integer operator.greater | 1,024 elements, int64 | 894.9 | 331.1 | 2.70× faster |
| integer operator.remainder | 3 elements, int64 | 481.1 | 177.9 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| integer maximum | 3 elements, int64 | 426.2 | 157.3 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,950.0 | 2.72× faster |
| Output reuse: isinf | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| result type | 1,024 elements | 222.0 | 81.6 | 2.72× faster |
| operator.xor | 3 elements | 467.5 | 171.6 | 2.72× faster |
| reshape | 3 elements | 753.5 | 276.5 | 2.73× faster |
| atleast 1d | 1,024 elements | 307.0 | 112.5 | 2.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 472.2 | 172.7 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 427.9 | 155.8 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| atleast 2d | 1,024 elements | 555.5 | 202.0 | 2.75× faster |
| integer negative | 3 elements, int64 | 400.1 | 145.4 | 2.75× faster |
| atleast 2d | 3 elements | 554.0 | 201.0 | 2.76× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,850.0 | 5,750.0 | 2.76× faster |
| atleast 1d | 3 elements | 307.5 | 111.5 | 2.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 480.3 | 174.1 | 2.76× faster |
| add | 1,024 elements | 801.9 | 290.5 | 2.76× faster |
| bitwise not | 1,024 elements | 1,054.0 | 381.4 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 650.0 | 2.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 792.1 | 285.5 | 2.77× faster |
| integer absolute | 3 elements, int64 | 386.3 | 139.1 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,950.0 | 6,100.0 | 2.78× faster |
| bitwise invert | 1,024 elements | 1,067.3 | 383.8 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 1,600.0 | 2.78× faster |
| invert | 1,024 elements | 1,021.3 | 367.2 | 2.78× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,630.0 | 1,660.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| diagonal | 1 × 3 | 719.0 | 257.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 391.0 | 139.7 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| unravel index | 3 elements | 941.5 | 336.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,700.0 | 3,100.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| linspace: dtype=int64 | 512 samples | 8,330.0 | 2,960.0 | 2.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 1,005.0 | 2.82× faster |
| linspace: dtype=bool | 512 samples | 7,590.0 | 2,695.0 | 2.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,380.0 | 1,195.0 | 2.83× faster |
| array equiv | 3 elements | 1,847.5 | 652.5 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| squared distance | 1,024 elements | 1,981.1 | 698.2 | 2.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,585.0 | 910.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 481.0 | 169.2 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,250.0 | 6,050.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,800.0 | 2.86× faster |
| linspace: retstep=True | 512 samples | 5,990.0 | 2,085.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 474.5 | 164.8 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| empty like | 1,024 elements | 496.5 | 171.0 | 2.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,850.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,770.0 | 2,310.0 | 2.93× faster |
| interp.unordered | 1,024 elements | 38,119.0 | 13,004.0 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 476.6 | 162.2 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.equal | 1,024 elements, int64 | 862.5 | 292.7 | 2.95× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,225.0 | 1,430.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 4,500.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,000.0 | 5,400.0 | 2.96× faster |
| abs | 3 elements | 412.8 | 139.2 | 2.97× faster |
| Output reuse: invert | 512 × 3, int64 | 1,250.0 | 420.0 | 2.98× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,310.0 | 3,120.0 | 2.98× faster |
| sqrt | 3 elements | 380.9 | 127.5 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| absolute | 3 elements | 423.5 | 140.3 | 3.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,800.0 | 3.03× faster |
| array equal | 3 elements | 1,467.5 | 484.0 | 3.03× faster |
| integer operator.less equal | 3 elements, int64 | 470.3 | 154.7 | 3.04× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,400.4 | 460.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 1,200.0 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,000.0 | 985.0 | 3.05× faster |
| bincount | 1,024 elements | 1,567.0 | 514.0 | 3.05× faster |
| integer operator.less | 3 elements, int64 | 494.4 | 161.9 | 3.05× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,130.0 | 370.0 | 3.05× faster |
| where | 1,024 elements | 2,164.6 | 708.2 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| Output reuse: fmax | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| flip | 3 elements | 487.5 | 159.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| random.rand | 1,024 elements | 6,939.5 | 2,262.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,400.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| flip | 1,024 elements | 488.5 | 159.0 | 3.07× faster |
| negative | 3 elements | 412.0 | 134.0 | 3.07× faster |
| integer operator.invert | 1,024 elements, int64 | 1,064.1 | 344.9 | 3.09× faster |
| integer operator.positive | 3 elements, int64 | 410.8 | 133.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,400.0 | 3.09× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector absolute value | pre-existing rows | 428.3 | 138.3 | 3.10× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,280.0 | 2,350.0 | 3.10× faster |
| integer operator.invert | 3 elements, int64 | 411.2 | 132.7 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D vector absolute value | pre-existing rows | 428.8 | 138.2 | 3.10× faster |
| Arguments: index range | 512 × 3, float64 | 28,940.0 | 9,315.0 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,400.0 | 3.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 480.0 | 3.12× faster |
| arange | 3 elements | 451.9 | 144.3 | 3.13× faster |
| copy | 1,024 elements | 908.0 | 289.5 | 3.14× faster |
| vstack | 1,024 elements | 3,135.0 | 999.5 | 3.14× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,166.4 | 371.6 | 3.14× faster |
| integer operator.negative | 3 elements, int64 | 420.1 | 133.7 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,350.0 | 1,700.0 | 3.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,730.0 | 1,185.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| bitwise or | 1,024 elements | 1,072.0 | 337.3 | 3.18× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,050.0 | 330.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 2,100.0 | 660.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 1,900.0 | 3.18× faster |
| array equal | 1,024 elements | 2,105.0 | 660.5 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 2,100.0 | 3.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| squeeze | 1 × 3 | 376.5 | 117.5 | 3.20× faster |
| fmin.different | 3 elements | 460.0 | 143.5 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,700.0 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,850.0 | 1,200.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 528.0 | 164.5 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| vecdot | 1,024 elements | 999.0 | 311.0 | 3.21× faster |
| unique: return counts | 512 elements | 14,200.0 | 4,420.0 | 3.21× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 370.0 | 3.22× faster |
| take | 1,024 elements | 4,491.5 | 1,396.5 | 3.22× faster |
| round.decimals | 1,024 elements | 3,775.5 | 1,173.5 | 3.22× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,350.0 | 730.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,515.0 | 470.0 | 3.22× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,450.0 | 760.0 | 3.22× faster |
| integer operator.not equal | 3 elements, int64 | 485.8 | 150.6 | 3.23× faster |
| bool | scalar 1,024 | 295.5 | 91.5 | 3.23× faster |
| diag | 3 elements | 1,212.0 | 375.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,800.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,800.0 | 3.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,140.0 | 970.0 | 3.24× faster |
| divmod | 1,024 elements | 14,099.0 | 4,354.9 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,059.2 | 2,790.0 | 3.25× faster |
| operator.divmod | 1,024 elements | 9,152.8 | 2,817.4 | 3.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 400.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.0 | 1,800.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| array equiv | 1,024 elements | 2,633.0 | 810.0 | 3.25× faster |
| bool | scalar 3 | 296.5 | 91.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 535.0 | 164.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D vector addition | indexed row, tuple as left operand | 964.0 | 293.8 | 3.28× faster |
| Array method: max | 3 elements | 682.0 | 207.8 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,700.0 | 3.28× faster |
| Array method: prod | 1,024 elements | 1,780.0 | 542.0 | 3.28× faster |
| sign | 1,024 elements | 1,533.4 | 466.9 | 3.28× faster |
| Array method: prod | 3 elements | 696.5 | 212.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| Array method: min | 3 elements | 668.9 | 203.0 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| linspace: endpoint=False | 512 samples | 5,185.0 | 1,570.0 | 3.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.0 | 660.0 | 3.30× faster |
| around.decimals | 1,024 elements | 3,844.0 | 1,162.0 | 3.31× faster |
| vstack | 3 elements | 2,378.5 | 718.5 | 3.31× faster |
| 2D vector unary plus | pre-existing rows | 447.2 | 134.9 | 3.32× faster |
| argmin | 1,024 elements | 1,381.0 | 415.5 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,700.0 | 3.32× faster |
| Array method: all | 1,024 elements | 2,543.3 | 764.3 | 3.33× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,030.0 | 910.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| bitwise and | 1,024 elements | 1,125.9 | 336.9 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 418.2 | 125.1 | 3.34× faster |
| fliplr | 1,024 elements | 420.0 | 125.5 | 3.35× faster |
| column stack | 3 elements | 2,249.0 | 671.5 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Array method: sum | 1,024 elements | 963.3 | 287.2 | 3.35× faster |
| Arguments: fromiter count | 512 Python integers | 8,825.0 | 2,630.0 | 3.36× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,545.0 | 460.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,750.0 | 2,300.0 | 3.37× faster |
| bitwise xor | 1,024 elements | 1,131.6 | 335.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,007.0 | 9,746.3 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 1,400.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,250.0 | 4,200.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,720.0 | 800.0 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,950.0 | 4,100.0 | 3.40× faster |
| count nonzero | 1,024 elements | 1,053.5 | 309.5 | 3.40× faster |
| fliplr | 3 elements | 417.5 | 122.5 | 3.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,660.0 | 780.0 | 3.41× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 290.0 | 3.41× faster |
| diag | 32 elements | 1,639.5 | 480.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 331.5 | 97.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,550.0 | 3.42× faster |
| eye | 32 × 32 | 1,641.5 | 479.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| sort | 3 elements, non-monotonic | 1,037.5 | 302.0 | 3.44× faster |
| isclose | 1,024 elements | 19,838.0 | 5,753.0 | 3.45× faster |
| 3D vector unary plus | pre-existing rows | 469.5 | 136.1 | 3.45× faster |
| 2D vector addition | indexed row, tuple as right operand | 978.1 | 283.1 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,028.1 | 297.5 | 3.46× faster |
| Arguments: index range | 8 × 3, float64 | 2,350.0 | 680.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,500.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,230.0 | 2,090.0 | 3.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,355.0 | 390.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 4,200.0 | 3.48× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,571.0 | 2,447.5 | 3.50× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,134.3 | 323.6 | 3.51× faster |
| divmod | 3 elements | 1,122.2 | 320.1 | 3.51× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,580.0 | 450.0 | 3.51× faster |
| integer multiply | 1,024 elements, int64 | 1,138.0 | 324.1 | 3.51× faster |
| random.uniform | 1,024 elements | 8,971.0 | 2,547.0 | 3.52× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 740.0 | 210.0 | 3.52× faster |
| stack | 1,024 elements | 3,139.5 | 890.8 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,000.0 | 3,400.0 | 3.53× faster |
| Arguments: take clip | 8 × 3, float64 | 1,130.0 | 320.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,450.0 | 3,800.0 | 3.54× faster |
| Array protocol: iter | 1,024 int64 elements | 33,165.0 | 9,350.9 | 3.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.0 | 640.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 3,400.0 | 3.56× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,420.0 | 680.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,600.0 | 4,100.0 | 3.56× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,060.0 | 1,140.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,780.0 | 3,585.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,025.1 | 287.5 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,090.0 | 2,268.9 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 947.7 | 265.6 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,650.0 | 1,300.0 | 3.58× faster |
| moveaxis | 1 × 3 | 2,409.5 | 673.5 | 3.58× faster |
| Output reuse: sum | 512 × 3, float64 | 7,245.0 | 2,025.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,250.0 | 3,700.0 | 3.58× faster |
| ptp | 1,024 elements | 2,921.0 | 815.5 | 3.58× faster |
| integer add | 1,024 elements, int64 | 1,092.9 | 304.1 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 982.0 | 273.2 | 3.59× faster |
| diff | 3 elements | 2,017.0 | 561.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 979.3 | 272.1 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,300.0 | 3.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,700.0 | 470.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,007.8 | 278.6 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,000.9 | 276.0 | 3.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,560.0 | 430.0 | 3.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| cumsum | 1,024 elements | 4,290.5 | 1,180.5 | 3.63× faster |
| fromiter | 1,024 elements | 16,836.5 | 4,622.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 975.1 | 267.2 | 3.65× faster |
| ix  | 1,024 elements | 2,175.8 | 595.2 | 3.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,187.4 | 324.8 | 3.66× faster |
| Output reuse: var | 512 × 3, float64 | 28,825.0 | 7,880.0 | 3.66× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 440.0 | 3.66× faster |
| moveaxis | 16 × 64 | 2,474.0 | 676.0 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,029.1 | 280.9 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,300.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 450.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 1,400.0 | 3.68× faster |
| distance | 1,024 elements | 2,812.8 | 763.9 | 3.68× faster |
| intp | scalar 1,024 | 331.5 | 90.0 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,043.9 | 283.2 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,300.0 | 3.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 440.0 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,002.8 | 269.9 | 3.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,700.0 | 1,800.0 | 3.72× faster |
| operator.xor | 1,024 elements | 1,206.1 | 323.8 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,016.0 | 272.7 | 3.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 960.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,500.0 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| searchsorted | 3 elements | 1,244.5 | 332.5 | 3.74× faster |
| int64 | scalar 1,024 | 337.0 | 90.0 | 3.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,710.0 | 990.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 1,306.0 | 348.5 | 3.75× faster |
| allclose | 1,024 elements | 21,786.0 | 5,811.5 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| clip | 1,024 elements | 2,811.2 | 748.7 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,038.0 | 276.4 | 3.76× faster |
| argmin | 3 elements | 1,217.5 | 324.0 | 3.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,170.0 | 310.0 | 3.77× faster |
| intp | scalar 3 | 336.0 | 89.0 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| Arguments: var correction | 512 × 3, float64 | 25,905.0 | 6,855.0 | 3.78× faster |
| flatnonzero | 3 elements | 1,188.5 | 314.5 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,040.7 | 275.1 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| random.rand | 3 elements | 691.0 | 182.5 | 3.79× faster |
| broadcast arrays | 3 elements | 1,322.0 | 349.0 | 3.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 290.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,700.0 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| trace | 32 × 32 | 1,295.0 | 340.5 | 3.80× faster |
| ix  | 3 elements | 2,197.3 | 577.2 | 3.81× faster |
| amax | 1,024 elements | 1,642.6 | 431.0 | 3.81× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,490.0 | 390.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 3D vector negation | pre-existing rows | 460.7 | 120.4 | 3.83× faster |
| isneginf | 1,024 elements | 2,729.5 | 712.5 | 3.83× faster |
| int64 | scalar 3 | 341.0 | 89.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,500.0 | 390.0 | 3.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 3,800.0 | 3.87× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 710.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| Array protocol: iter | 3 int64 elements | 625.2 | 161.0 | 3.88× faster |
| rollaxis | 1 × 3 | 742.5 | 191.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,350.0 | 3.89× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,217.0 | 312.6 | 3.89× faster |
| amin | 1,024 elements | 1,618.3 | 415.1 | 3.90× faster |
| eye | 2 × 2 | 1,444.5 | 370.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.0 | 3,700.0 | 3.91× faster |
| arange | 1,024 elements | 825.7 | 211.3 | 3.91× faster |
| take | 3 elements | 1,058.5 | 270.5 | 3.91× faster |
| rollaxis | 16 × 64 | 747.5 | 191.0 | 3.91× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 600.0 | 3.92× faster |
| unique: return index | 512 elements | 17,365.0 | 4,425.0 | 3.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 5,500.0 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| positive | 1,024 elements | 832.8 | 211.5 | 3.94× faster |
| 2D vector negation | pre-existing rows | 474.1 | 120.4 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 190.0 | 3.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 3,000.0 | 3.97× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,310.0 | 330.0 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,550.0 | 1,900.0 | 3.97× faster |
| diff | 1,024 elements | 2,826.0 | 707.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 5,500.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 350.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,260.0 | 315.0 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 190.0 | 4.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,690.0 | 1,420.0 | 4.01× faster |
| Array protocol: contains | 1,024 int64 elements | 2,303.8 | 574.6 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 764.9 | 190.5 | 4.02× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| searchsorted | 1,024 elements | 15,628.0 | 3,866.0 | 4.04× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,395.0 | 345.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 1,900.0 | 4.05× faster |
| trace | 1 × 3 | 1,232.0 | 303.5 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 2,900.0 | 4.07× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,750.0 | 430.0 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| integer operator.add | 1,024 elements, int64 | 1,197.5 | 294.1 | 4.07× faster |
| meshgrid | two 32-element vectors | 14,478.5 | 3,554.5 | 4.07× faster |
| ravel multi index | 3 elements | 1,096.5 | 269.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 1,700.0 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,200.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 771.7 | 188.5 | 4.09× faster |
| identity | 2 × 2 | 1,690.0 | 412.5 | 4.10× faster |
| Array method: any | 3 elements | 1,442.5 | 352.0 | 4.10× faster |
| cross | 1,024 × 3 | 27,010.0 | 6,589.7 | 4.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 906.9 | 220.6 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,600.0 | 4.11× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,350.0 | 1,300.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,850.0 | 3,600.0 | 4.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 785.0 | 190.0 | 4.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,885.0 | 940.0 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,500.0 | 5,200.0 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,950.0 | 5,300.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,650.0 | 1,600.0 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,330.0 | 320.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: stack | 8 × 3, float64 | 2,755.0 | 660.0 | 4.17× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,670.0 | 400.0 | 4.17× faster |
| identity | 32 × 32 | 2,194.0 | 525.5 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,150.0 | 5,300.0 | 4.18× faster |
| rad2deg | 1,024 elements | 2,032.9 | 486.1 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 774.2 | 184.5 | 4.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 1,000.0 | 4.20× faster |
| stack | 3 elements | 2,424.8 | 576.3 | 4.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,950.0 | 700.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,500.0 | 5,100.0 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 1,600.0 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 1,120.0 | 4.22× faster |
| degrees | 1,024 elements | 2,042.0 | 481.3 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,840.0 | 1,140.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 810.9 | 190.5 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 775.7 | 182.0 | 4.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 778.0 | 182.3 | 4.27× faster |
| full | 3 elements | 837.0 | 195.5 | 4.28× faster |
| integer positive | 1,024 elements, int64 | 908.1 | 211.9 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,145.0 | 500.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 785.3 | 182.9 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.0 | 330.0 | 4.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| copysign | 1,024 elements | 2,918.0 | 675.5 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,845.0 | 1,120.0 | 4.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,230.0 | 1,670.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,750.0 | 5,000.0 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 812.6 | 186.3 | 4.36× faster |
| expand dims | 3 elements | 1,521.5 | 348.0 | 4.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 5,000.0 | 4.38× faster |
| 2D vector subtraction | existing row, tuple as left operand | 808.6 | 184.2 | 4.39× faster |
| interp.unordered | 3 elements | 1,119.5 | 255.0 | 4.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 5,100.0 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 821.6 | 186.9 | 4.40× faster |
| prod | 1,024 elements | 2,556.5 | 581.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 5,000.0 | 4.40× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,100.0 | 1,840.0 | 4.40× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,410.0 | 320.0 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 771.1 | 175.0 | 4.41× faster |
| 3D vector addition | existing row, tuple as left operand | 820.9 | 186.0 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,850.0 | 4,950.0 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 818.3 | 185.3 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| interp | 3 elements | 1,064.0 | 240.0 | 4.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,800.0 | 1,080.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,220.0 | 720.0 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,605.0 | 1,700.0 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,400.0 | 5,000.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 825.0 | 183.8 | 4.49× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,655.0 | 2,150.0 | 4.49× faster |
| vecdot | 3 elements | 869.0 | 193.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,770.0 | 2,170.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,400.0 | 2,300.0 | 4.52× faster |
| expand dims | 1,024 elements | 1,518.0 | 335.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,540.0 | 560.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 1,800.0 | 4.56× faster |
| determinant | 32 × 32 | 10,664.0 | 2,333.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,840.0 | 2,590.0 | 4.57× faster |
| full like | 3 elements | 1,180.0 | 257.5 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| outer | 1,024 elements | 17,048.5 | 3,701.0 | 4.61× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,020.0 | 1,730.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,040.0 | 440.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,925.0 | 630.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 650.0 | 4.69× faster |
| linalg.det | 32 × 32 | 10,994.0 | 2,342.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,650.0 | 4,600.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| integer true divide | 3 elements, int64 | 1,007.4 | 213.4 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| broadcast shapes | 1,024 elements | 1,401.5 | 296.0 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| broadcast shapes | 3 elements | 1,387.0 | 291.5 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 4,700.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 870.2 | 182.1 | 4.78× faster |
| all | 1,024 elements | 3,466.7 | 725.4 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.0 | 4,700.0 | 4.79× faster |
| integer divide | 3 elements, int64 | 1,024.0 | 213.7 | 4.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,150.0 | 1,700.0 | 4.79× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,780.0 | 6,000.0 | 4.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 500.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| round | 1,024 elements | 1,523.5 | 316.7 | 4.81× faster |
| Arguments: std correction | 512 × 3, float64 | 26,835.0 | 5,570.0 | 4.82× faster |
| integer operator.matmul | 3 elements, int64 | 904.8 | 187.4 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 836.8 | 173.3 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| integer operator.positive | 1,024 elements, int64 | 961.5 | 198.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| matmul | 3 elements | 931.1 | 191.6 | 4.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,160.0 | 650.0 | 4.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,200.0 | 4.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 450.0 | 4.87× faster |
| around | 1,024 elements | 1,541.0 | 314.0 | 4.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,500.0 | 4.91× faster |
| full | 1,024 elements | 1,165.5 | 237.0 | 4.92× faster |
| flatnonzero | 1,024 elements | 5,097.5 | 1,035.5 | 4.92× faster |
| full like | 1,024 elements | 1,497.5 | 304.0 | 4.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,450.0 | 900.0 | 4.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,715.0 | 750.0 | 4.95× faster |
| isposinf | 1,024 elements | 3,390.0 | 684.0 | 4.96× faster |
| nonzero | 1,024 elements | 4,738.5 | 954.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 680.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| repeat | 3 elements | 1,044.5 | 208.0 | 5.02× faster |
| Array method: mean | 1,024 elements | 2,471.5 | 488.0 | 5.06× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,470.0 | 5,620.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| hstack | 1,024 elements | 2,467.0 | 485.7 | 5.08× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,900.0 | 4,500.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,900.0 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,610.0 | 700.0 | 5.16× faster |
| broadcast to | 3 elements | 2,507.5 | 486.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 1,200.0 | 5.17× faster |
| where | 3 elements | 966.7 | 187.1 | 5.17× faster |
| Array method: sum | 3 elements | 637.6 | 123.4 | 5.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,740.0 | 530.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,750.0 | 1,300.0 | 5.19× faster |
| broadcast to | 1,024 elements | 2,523.0 | 485.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,460.0 | 5,645.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,800.0 | 5.22× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,835.0 | 1,880.0 | 5.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 2,500.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: stack | 512 × 3, float64 | 7,725.0 | 1,470.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 210.0 | 5.29× faster |
| Arguments: unique equal nan | 512 elements | 13,775.0 | 2,600.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: std | 512 × 3, float64 | 30,010.0 | 5,660.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,505.0 | 660.0 | 5.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,650.0 | 5,380.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| hypot | 1,024 elements | 5,444.8 | 1,018.0 | 5.35× faster |
| Arguments: take clip | 512 × 3, float64 | 6,240.0 | 1,160.0 | 5.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 1,800.0 | 5.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,965.0 | 550.0 | 5.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,650.0 | 4,200.0 | 5.39× faster |
| fabs | 1,024 elements | 2,585.0 | 479.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| meshgrid | two 3-element vectors | 12,339.5 | 2,284.0 | 5.40× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,900.0 | 5.41× faster |
| Array protocol: repr | 1,024 int64 elements | 35,445.5 | 6,536.9 | 5.42× faster |
| Output reuse: mean | 512 × 3, float64 | 10,720.0 | 1,975.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 4,000.0 | 5.44× faster |
| integer operator.true divide | 3 elements, int64 | 1,061.0 | 194.8 | 5.45× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,100.0 | 2,400.0 | 5.46× faster |
| argmax | 3 elements | 1,066.0 | 195.0 | 5.47× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,570.0 | 470.0 | 5.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 3,100.0 | 5.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,100.0 | 5.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,100.0 | 5.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,050.0 | 4,200.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,000.0 | 5.53× faster |
| interp | 1,024 elements | 7,888.0 | 1,415.0 | 5.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,385.0 | 1,145.0 | 5.58× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,680.0 | 2,270.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,600.0 | 820.0 | 5.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,550.0 | 2,950.0 | 5.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 3,000.0 | 5.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,610.0 | 815.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,700.0 | 5.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 3,100.0 | 5.71× faster |
| right shift | 1,024 elements | 1,996.4 | 347.9 | 5.74× faster |
| 2D vector cross product | pre-existing rows | 484.1 | 84.3 | 5.74× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,495.0 | 260.0 | 5.75× faster |
| left shift | 1,024 elements | 1,575.9 | 273.2 | 5.77× faster |
| array split | 1,024 elements | 6,974.5 | 1,208.0 | 5.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,900.0 | 5.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,900.0 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,850.0 | 1,700.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| around | 3 elements | 1,043.5 | 179.5 | 5.81× faster |
| sum | 1,024 elements | 1,771.3 | 304.6 | 5.82× faster |
| split | 3 elements | 6,856.5 | 1,170.5 | 5.86× faster |
| array split | 3 elements | 6,103.0 | 1,040.0 | 5.87× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,930.0 | 1,010.0 | 5.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 76,370.0 | 12,990.0 | 5.88× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,695.0 | 3,680.0 | 5.90× faster |
| random.randint | 1,024 elements | 12,129.5 | 2,057.0 | 5.90× faster |
| Output reuse: prod | 512 × 3, float64 | 6,725.0 | 1,140.0 | 5.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,680.0 | 960.0 | 5.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,100.0 | 4,400.0 | 5.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,800.0 | 3,000.0 | 5.93× faster |
| deg2rad | 1,024 elements | 2,090.5 | 352.1 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 1,600.0 | 5.94× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,920.0 | 3,350.0 | 5.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,700.0 | 790.0 | 5.95× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,740.0 | 1,130.0 | 5.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 3,100.0 | 6.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,850.0 | 640.0 | 6.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,525.0 | 750.0 | 6.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,450.0 | 900.0 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,600.0 | 6.06× faster |
| operator.right shift | 1,024 elements | 1,968.9 | 324.2 | 6.07× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,115.0 | 12,685.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| std | 1,024 elements | 12,210.0 | 1,976.5 | 6.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 800.0 | 6.19× faster |
| argsort | 3 elements, non-monotonic | 1,381.0 | 223.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,000.0 | 6.20× faster |
| radians | 1,024 elements | 2,045.2 | 328.6 | 6.22× faster |
| array | 1,024 elements | 37,290.5 | 5,991.0 | 6.22× faster |
| Array method: mean | 3 elements | 2,079.0 | 333.5 | 6.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,400.0 | 540.0 | 6.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,910.0 | 10,865.0 | 6.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,050.0 | 480.0 | 6.35× faster |
| operator.left shift | 1,024 elements | 1,669.0 | 262.4 | 6.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 3,000.0 | 6.37× faster |
| split | 1,024 elements | 8,087.5 | 1,267.5 | 6.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,750.0 | 900.0 | 6.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,550.0 | 2,900.0 | 6.40× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| zeros like: dtype=bool | 512 elements | 1,345.0 | 210.0 | 6.40× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,285.0 | 2,850.0 | 6.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,900.0 | 1,225.0 | 6.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,100.0 | 1,100.0 | 6.45× faster |
| operator.matmul | 3 elements | 928.5 | 143.5 | 6.47× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,955.0 | 920.0 | 6.47× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,505.0 | 4,400.0 | 6.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,400.0 | 3,300.0 | 6.48× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,360.0 | 10,965.0 | 6.51× faster |
| zeros like: dtype=float | 512 elements | 1,500.0 | 230.0 | 6.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,100.0 | 4,600.0 | 6.54× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| ravel multi index | 1,024 elements | 6,257.5 | 955.0 | 6.55× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,020.0 | 460.0 | 6.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,015.0 | 610.0 | 6.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 500.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,507.5 | 1,136.9 | 6.60× faster |
| Array method: all | 3 elements | 1,367.7 | 207.0 | 6.61× faster |
| Output reuse: amin | 8 × 3, float64 | 2,315.0 | 350.0 | 6.61× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,200.0 | 2,900.0 | 6.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,900.0 | 3,000.0 | 6.63× faster |
| Output reuse: amax | 8 × 3, float64 | 2,330.0 | 350.0 | 6.66× faster |
| nansum | 1,024 elements, finite/NaN | 10,097.5 | 1,516.5 | 6.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,995.0 | 2,970.0 | 6.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,300.0 | 3,300.0 | 6.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,893.5 | 3,830.5 | 6.76× faster |
| ones | 1,024 elements | 1,276.5 | 187.8 | 6.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,800.0 | 705.0 | 6.81× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,460.0 | 360.0 | 6.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,290.0 | 4,960.0 | 6.91× faster |
| ones like | 3 elements | 1,340.0 | 193.5 | 6.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,520.0 | 650.0 | 6.95× faster |
| Arguments: unique options | 512 elements | 33,410.0 | 4,780.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,235.0 | 460.0 | 7.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,560.0 | 3,480.0 | 7.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,150.0 | 870.0 | 7.07× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,490.0 | 910.0 | 7.13× faster |
| Array method: any | 1,024 elements | 2,507.5 | 349.0 | 7.18× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,480.0 | 1,030.0 | 7.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,745.0 | 240.0 | 7.27× faster |
| inner | 3 elements | 937.5 | 128.5 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,100.0 | 1,100.0 | 7.36× faster |
| Arguments: interp period | 8 elements | 11,010.0 | 1,495.0 | 7.36× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,070.0 | 280.0 | 7.39× faster |
| round | 3 elements | 1,070.2 | 144.4 | 7.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,400.0 | 7.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| prod | 3 elements | 1,398.5 | 186.5 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,900.0 | 3,700.0 | 7.54× faster |
| zeros like | 1,024 elements | 1,378.7 | 182.8 | 7.54× faster |
| ones | 3 elements | 954.1 | 126.5 | 7.54× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,400.0 | 7.56× faster |
| indices | 2 × 2 | 2,722.0 | 360.0 | 7.56× faster |
| sin | 1,024 elements | 4,266.7 | 562.4 | 7.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,010.0 | 660.0 | 7.59× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,698.0 | 2,848.0 | 7.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| Output reuse: sum | 8 × 3, float64 | 2,140.0 | 280.0 | 7.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 3,700.0 | 7.65× faster |
| cos | 1,024 elements | 4,437.8 | 579.4 | 7.66× faster |
| hstack | 3 elements | 1,774.0 | 231.0 | 7.68× faster |
| ones like | 1,024 elements | 1,839.5 | 239.5 | 7.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.0 | 2,000.0 | 7.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,480.0 | 41,375.0 | 7.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,045.0 | 650.0 | 7.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,010.0 | 640.0 | 7.83× faster |
| cumsum | 3 elements | 1,594.0 | 203.5 | 7.83× faster |
| Output reuse: prod | 8 × 3, float64 | 2,040.0 | 260.0 | 7.85× faster |
| mean | 1,024 elements | 3,063.0 | 389.0 | 7.87× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,705.0 | 850.0 | 7.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,750.0 | 600.0 | 7.92× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,980.0 | 250.0 | 7.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,900.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,450.0 | 430.0 | 8.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 17,150.0 | 2,100.0 | 8.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| random.uniform | 3 elements | 1,883.5 | 229.0 | 8.22× faster |
| isneginf | 3 elements | 1,554.0 | 187.0 | 8.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,135.0 | 3,595.0 | 8.38× faster |
| outer | 3 elements | 2,217.0 | 262.0 | 8.46× faster |
| clip | 3 elements | 2,115.4 | 249.8 | 8.47× faster |
| unique: return index | 8 elements | 5,870.0 | 690.0 | 8.51× faster |
| diagflat | 32 elements | 5,005.5 | 587.5 | 8.52× faster |
| dot | 3 elements | 741.1 | 86.3 | 8.59× faster |
| linspace | 1,024 elements | 6,423.4 | 743.3 | 8.64× faster |
| zeros like | 3 elements | 1,095.5 | 126.7 | 8.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| tile | 1,024 elements | 3,341.5 | 385.0 | 8.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,740.0 | 200.0 | 8.70× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 550.0 | 8.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| repeat | 1,024 elements | 6,976.5 | 791.5 | 8.81× faster |
| linspace: dtype=int64 | 8 samples | 6,700.0 | 760.0 | 8.82× faster |
| 3D vector dot product | pre-existing rows | 743.6 | 84.1 | 8.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 210.0 | 8.86× faster |
| 2D vector dot product | pre-existing rows | 742.2 | 83.6 | 8.88× faster |
| Output reuse: any | 8 × 3, float64 | 2,230.0 | 250.0 | 8.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,710.0 | 640.0 | 8.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,700.0 | 190.0 | 8.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| any | 3 elements | 2,247.5 | 249.5 | 9.01× faster |
| Output reuse: all | 8 × 3, float64 | 2,260.0 | 250.0 | 9.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,520.0 | 610.0 | 9.05× faster |
| interp.periodic | 3 elements | 10,025.5 | 1,095.0 | 9.16× faster |
| ptp | 3 elements | 2,389.5 | 258.5 | 9.24× faster |
| amax | 3 elements | 1,367.2 | 147.4 | 9.28× faster |
| amin | 3 elements | 1,366.8 | 146.3 | 9.34× faster |
| linspace: dtype=float64 | 8 samples | 5,900.0 | 630.0 | 9.37× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,620.0 | 600.0 | 9.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 500.0 | 9.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,515.0 | 160.0 | 9.47× faster |
| diagflat | 3 elements | 4,438.5 | 468.5 | 9.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,710.0 | 490.0 | 9.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: all | 512 × 3, float64 | 9,525.0 | 980.0 | 9.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,500.0 | 2,700.0 | 9.81× faster |
| Output reuse: take | 512 × 3, float64 | 6,290.0 | 640.0 | 9.83× faster |
| cumprod | 3 elements | 1,451.3 | 146.1 | 9.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,600.0 | 9.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| sum | 3 elements | 1,388.3 | 137.2 | 10.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,220.0 | 2,180.0 | 10.19× faster |
| unique: axis=0, return counts | 512 × 2 | 234,870.0 | 22,955.0 | 10.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,745.0 | 560.0 | 10.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 5,000.0 | 480.0 | 10.42× faster |
| linspace: dtype=bool | 8 samples | 6,305.0 | 600.0 | 10.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,560.0 | 2,050.0 | 10.52× faster |
| tan | 1,024 elements | 6,343.5 | 603.0 | 10.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,210.0 | 210.0 | 10.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,690.0 | 630.0 | 10.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,570.0 | 5,480.0 | 10.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,965.0 | 2,050.0 | 10.71× faster |
| arccos | 1,024 elements | 6,841.6 | 637.1 | 10.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,425.0 | 410.0 | 10.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,000.0 | 2,400.0 | 10.83× faster |
| isposinf | 3 elements | 2,015.5 | 184.5 | 10.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,890.0 | 5,370.0 | 10.97× faster |
| squared length | 3 elements | 813.0 | 73.9 | 11.00× faster |
| linspace: retstep=True | 8 samples | 5,300.0 | 480.0 | 11.04× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,430.0 | 220.0 | 11.05× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,315.0 | 390.0 | 11.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,765.0 | 5,580.0 | 11.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,420.0 | 5,545.0 | 11.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 1,200.0 | 11.08× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,215.0 | 5,510.0 | 11.11× faster |
| unique: axis=0, return index | 512 × 2 | 253,355.0 | 22,785.0 | 11.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,780.0 | 5,375.0 | 11.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 4,900.0 | 11.29× faster |
| 3D vector squared length | pre-existing rows | 800.1 | 70.7 | 11.32× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,500.0 | 2,600.0 | 11.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,550.0 | 400.0 | 11.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,295.0 | 5,460.0 | 11.41× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 57,100.0 | 5,000.0 | 11.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 273,110.0 | 23,640.0 | 11.55× faster |
| 2D vector squared length | pre-existing rows | 805.7 | 69.7 | 11.56× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,625.0 | 310.0 | 11.69× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 62,335.0 | 5,320.0 | 11.72× faster |
| mean | 3 elements | 2,590.0 | 221.0 | 11.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,540.0 | 300.0 | 11.80× faster |
| nansum | 3 elements, finite/NaN | 4,216.5 | 357.0 | 11.81× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,890.0 | 160.0 | 11.81× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,130.0 | 600.0 | 11.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,450.0 | 1,200.0 | 12.04× faster |
| linspace: endpoint=False | 8 samples | 4,845.0 | 400.0 | 12.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,100.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 1,100.0 | 12.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,550.0 | 1,100.0 | 12.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,710.0 | 220.0 | 12.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 400.0 | 12.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,200.0 | 1,900.0 | 12.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,050.0 | 1,400.0 | 12.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,100.0 | 1,400.0 | 12.93× faster |
| tile | 3 elements | 2,694.0 | 208.0 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 400.0 | 13.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,400.0 | 1,000.0 | 13.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 1,100.0 | 13.41× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,750.0 | 1,900.0 | 13.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,755.0 | 1,310.0 | 13.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,200.0 | 4,510.0 | 13.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,665.0 | 270.0 | 13.57× faster |
| unravel index | 1,024 elements | 15,603.0 | 1,132.5 | 13.78× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,695.0 | 1,935.0 | 13.80× faster |
| distance | 3 elements | 2,051.2 | 148.1 | 13.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 350.0 | 14.00× faster |
| all | 3 elements | 2,147.4 | 152.7 | 14.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,445.0 | 4,360.0 | 14.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,505.0 | 4,200.0 | 14.17× faster |
| 3D vector distance | pre-existing rows | 2,073.2 | 145.8 | 14.22× faster |
| linalg.norm | 3 elements | 1,388.8 | 97.3 | 14.27× faster |
| any | 1,024 elements | 3,587.5 | 248.5 | 14.44× faster |
| 2D vector distance | pre-existing rows | 2,054.8 | 142.3 | 14.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,450.0 | 1,200.0 | 14.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,200.0 | 14.58× faster |
| 3D vector length (norm) | pre-existing rows | 1,388.3 | 95.0 | 14.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,250.0 | 900.0 | 14.72× faster |
| squared distance | 3 elements | 1,353.8 | 91.8 | 14.75× faster |
| roll | 1,024 elements | 8,314.5 | 562.0 | 14.79× faster |
| 2D vector length (norm) | pre-existing rows | 1,391.1 | 93.6 | 14.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 900.0 | 15.00× faster |
| 3D vector squared distance | pre-existing rows | 1,345.6 | 89.7 | 15.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,220.0 | 4,110.0 | 15.14× faster |
| random.seed | seed value | 1,459.0 | 96.0 | 15.20× faster |
| argwhere | 3 elements | 2,413.1 | 157.7 | 15.30× faster |
| 2D vector squared distance | pre-existing rows | 1,336.1 | 86.9 | 15.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,055.0 | 195.0 | 15.67× faster |
| Output reuse: mean | 8 × 3, float64 | 4,550.0 | 290.0 | 15.69× faster |
| determinant | 3 × 3 | 2,847.0 | 176.4 | 16.14× faster |
| linalg.det | 3 × 3 | 2,859.4 | 176.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 800.0 | 16.56× faster |
| Output reuse: any | 512 × 3, float64 | 9,290.0 | 560.0 | 16.59× faster |
| random.randint | 3 elements | 4,794.0 | 286.5 | 16.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,605.0 | 215.0 | 16.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| normalize | 3 elements | 2,236.7 | 131.8 | 16.97× faster |
| unique | 1,024 elements | 13,867.0 | 800.3 | 17.33× faster |
| in-place mod | 1,024 elements | 8,700.0 | 500.0 | 17.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,950.0 | 800.0 | 17.44× faster |
| Output reuse: var | 8 × 3, float64 | 11,050.0 | 630.0 | 17.54× faster |
| 2D vector normalization | pre-existing rows | 2,316.2 | 129.8 | 17.84× faster |
| nanmax | 3 elements, finite/NaN | 2,920.0 | 163.0 | 17.91× faster |
| roll | 3 elements | 7,328.0 | 409.0 | 17.92× faster |
| 3D vector normalization | pre-existing rows | 2,337.0 | 130.1 | 17.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,550.0 | 800.0 | 18.19× faster |
| nanmin | 3 elements, finite/NaN | 2,978.0 | 163.5 | 18.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,900.0 | 700.0 | 18.43× faster |
| unique: return counts | 8 elements | 10,240.0 | 550.0 | 18.62× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,300.0 | 700.0 | 19.00× faster |
| Output reuse: std | 8 × 3, float64 | 11,630.0 | 610.0 | 19.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,630.0 | 240.0 | 19.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,700.0 | 600.0 | 19.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,185.0 | 720.0 | 19.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,770.0 | 840.0 | 19.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,800.0 | 4,095.0 | 20.46× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 77,040.0 | 3,760.0 | 20.49× faster |
| linspace | 3 elements | 5,262.2 | 255.2 | 20.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,790.0 | 280.0 | 20.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,125.0 | 2,830.0 | 20.89× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,800.0 | 700.0 | 21.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,900.0 | 700.0 | 21.29× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,160.0 | 2,665.0 | 21.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,390.0 | 950.0 | 21.46× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,645.0 | 490.0 | 21.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,640.0 | 2,580.0 | 21.95× faster |
| Arguments: var correction | 8 × 3, float64 | 10,510.0 | 470.0 | 22.36× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 78,315.0 | 3,450.0 | 22.70× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,740.0 | 2,580.0 | 23.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,465.0 | 3,640.0 | 23.20× faster |
| Arguments: unique options | 8 elements | 18,580.0 | 795.0 | 23.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,700.0 | 500.0 | 23.40× faster |
| Array protocol: contains | 3 int64 elements | 1,720.3 | 72.9 | 23.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,125.0 | 470.0 | 23.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,190.0 | 420.0 | 24.26× faster |
| Arguments: std correction | 8 × 3, float64 | 10,950.0 | 440.0 | 24.89× faster |
| Arguments: unique equal nan | 8 elements | 11,205.0 | 450.0 | 24.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,405.0 | 420.0 | 27.15× faster |
| unique | 3 elements | 7,700.0 | 273.2 | 28.18× faster |
| std | 3 elements | 10,053.0 | 296.0 | 33.96× faster |
| isclose | 3 elements | 15,243.5 | 437.0 | 34.88× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,470.0 | 965.0 | 44.01× faster |
| unique: axis=0, return index | 8 × 2 | 34,550.0 | 690.0 | 50.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,285.0 | 980.0 | 54.37× faster |
| unique: axis=0, return counts | 8 × 2 | 41,755.0 | 710.0 | 58.81× faster |
| allclose | 3 elements | 16,923.5 | 266.0 | 63.62× faster |
| cross | 3 elements | 17,638.0 | 142.8 | 123.52× faster |
| 3D vector cross product | pre-existing rows | 18,317.0 | 141.3 | 129.63× faster |
| Array protocol: repr | 3 int64 elements | 23,141.0 | 109.7 | 210.95× faster |
| coplanar | 4 points | 22,250.0 | 67.5 | 329.63× faster |
| coplanar | 1,024 points | 1,335,709.0 | 2,887.5 | 462.58× faster |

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
