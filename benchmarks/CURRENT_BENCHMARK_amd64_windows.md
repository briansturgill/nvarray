# nvarray full benchmark (amd64, windows)

**2026-12-16 04:22 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.19× faster** · Average nvarray vs NumPy: **5.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 113.5 | 1.22× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.5 | 114.0 | 1.22× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 96.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 94.0 | 95.5 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 52.8 | 52.6 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 52.7 | 52.4 | 1.01× faster |
| Array method: tolist | 3 elements | 139.0 | 136.3 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 265.0 | 257.6 | 1.03× faster |
| Output reuse: exp | 512 × 3, float64 | 7,805.0 | 7,410.0 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,280.0 | 9,740.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,440.0 | 25,960.0 | 1.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,505.0 | 11,795.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,375.0 | 8,750.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 104.7 | 97.6 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,850.0 | 25,950.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,355.0 | 18,880.0 | 1.08× faster |
| arcsinh | 1,024 elements | 18,827.5 | 17,396.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,990.0 | 7,340.0 | 1.09× faster |
| log2 | 1,024 elements | 9,068.5 | 8,303.5 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,650.0 | 12,445.0 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,930.0 | 8,940.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| expm1 | 1,024 elements | 6,396.0 | 5,723.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,049.0 | 79,642.5 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 6,430.0 | 5,740.0 | 1.12× faster |
| sinh | 1,024 elements | 8,718.5 | 7,759.5 | 1.12× faster |
| arcsin | 1,024 elements | 6,831.5 | 6,057.0 | 1.13× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,855.0 | 7,850.0 | 1.13× faster |
| log10 | 1,024 elements | 6,046.0 | 5,357.0 | 1.13× faster |
| sin out | 512 elements | 2,940.0 | 2,595.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,490.0 | 8,290.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,507.5 | 66,703.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,306.5 | 59,269.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 338.6 | 293.3 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,105.0 | 7,000.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,376.5 | 14,745.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,709.6 | 2,289.2 | 1.18× faster |
| log1p | 1,024 elements | 8,575.0 | 7,228.0 | 1.19× faster |
| exp | 1,024 elements | 5,718.5 | 4,799.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.5 | 168.0 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,979.0 | 46,489.5 | 1.23× faster |
| arctan | 1,024 elements | 6,066.0 | 4,943.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 3 elements | 255.5 | 207.5 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,680.0 | 3,800.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,250.0 | 11,490.0 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,310.0 | 11,490.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 221.2 | 177.4 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| log | 1,024 elements | 6,379.5 | 5,088.5 | 1.25× faster |
| Array method: transpose | 1,024 elements | 257.0 | 200.5 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,280.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| fmin.different | 1,024 elements | 845.0 | 650.0 | 1.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,800.0 | 1.32× faster |
| Output reuse: sin | 512 × 3, float64 | 5,030.0 | 3,795.0 | 1.33× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,810.0 | 2,110.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.5 | 131.5 | 1.33× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,535.0 | 1,150.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| fmax | 1,024 elements | 893.5 | 662.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 640.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,320.0 | 1,705.0 | 1.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,580.0 | 1,155.0 | 1.37× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| fmin | 1,024 elements | 893.0 | 646.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| Array method: reshape | 3 elements | 220.9 | 158.3 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| frombuffer.writable | 1,024 elements | 251.5 | 179.5 | 1.40× faster |
| float64 | scalar 3 | 134.0 | 95.5 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| ceil | 1,024 elements | 745.6 | 527.8 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,375.5 | 2,374.9 | 1.42× faster |
| maximum | 1,024 elements | 836.1 | 587.5 | 1.42× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,800.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 860.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| floor | 1,024 elements | 758.0 | 526.4 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| true divide | 1,024 elements | 1,005.0 | 697.3 | 1.44× faster |
| float64 | scalar 1,024 | 135.0 | 93.5 | 1.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| logical not | 1,024 elements | 1,217.8 | 841.1 | 1.45× faster |
| divide | 1,024 elements | 1,022.1 | 704.4 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,750.0 | 1.45× faster |
| iterable | 1,024 elements | 126.5 | 86.5 | 1.46× faster |
| frombuffer.writable | 3 elements | 251.5 | 171.5 | 1.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,000.0 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| minimum | 1,024 elements | 856.7 | 580.1 | 1.48× faster |
| isnan | 1,024 elements | 752.5 | 507.5 | 1.48× faster |
| iterable | 3 elements | 130.5 | 88.0 | 1.48× faster |
| sqrt | 1,024 elements | 1,287.9 | 861.5 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,370.0 | 910.0 | 1.51× faster |
| add | 3 elements | 433.5 | 286.9 | 1.51× faster |
| power | 3 elements | 477.7 | 315.8 | 1.51× faster |
| pow | 3 elements | 480.8 | 316.1 | 1.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,990.0 | 18,400.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 550.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 3,500.0 | 1.54× faster |
| trunc | 1,024 elements | 797.0 | 513.5 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,570.0 | 19,565.0 | 1.56× faster |
| multiply | 3 elements | 430.8 | 275.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 824.8 | 526.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,810.0 | 1,150.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,400.0 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,660.0 | 2,930.0 | 1.59× faster |
| sqrt out | 512 elements | 830.0 | 520.0 | 1.60× faster |
| logical xor | 1,024 elements | 2,094.8 | 1,311.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| integer minimum | 1,024 elements, int64 | 854.3 | 533.5 | 1.60× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 810.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| subtract | 3 elements | 422.6 | 262.0 | 1.61× faster |
| Array method: ravel | 3 elements | 153.3 | 95.0 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 185.5 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.0 | 185.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 154.3 | 93.7 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 660.0 | 1.65× faster |
| mod | 3 elements | 458.8 | 277.8 | 1.65× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| nvarray | 3 elements | 190.5 | 114.2 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,850.0 | 1,705.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,400.0 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| frombuffer | 3 elements | 277.5 | 165.5 | 1.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,260.0 | 750.0 | 1.68× faster |
| remainder | 3 elements | 463.0 | 275.2 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 900.0 | 1.69× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,440.0 | 3,810.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 13,550.0 | 1.70× faster |
| integer abs | 1,024 elements, int64 | 1,058.5 | 623.1 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,710.0 | 1,005.0 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,139.4 | 4,192.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| empty | 3 elements | 185.2 | 108.7 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| frombuffer | 1,024 elements | 280.0 | 163.5 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| bitwise or | 1,024 elements | 1,158.5 | 674.5 | 1.72× faster |
| isfinite | 1,024 elements | 775.0 | 451.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,650.0 | 2,700.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 3,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,150.0 | 13,400.0 | 1.73× faster |
| sign | 1,024 elements | 1,577.6 | 911.5 | 1.73× faster |
| integer true divide | 1,024 elements, int64 | 2,756.4 | 1,591.8 | 1.73× faster |
| trunc | 3 elements | 412.5 | 238.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| logical or | 1,024 elements | 1,543.7 | 887.7 | 1.74× faster |
| where(condition): 1d | 8 elements | 470.0 | 270.0 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,344.9 | 2,494.5 | 1.74× faster |
| flip | 1,024 elements | 498.5 | 286.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,400.0 | 13,400.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,950.0 | 13,600.0 | 1.76× faster |
| flip | 3 elements | 513.0 | 291.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,400.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| signbit | 1,024 elements | 725.5 | 410.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,631.5 | 1,484.6 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,930.0 | 7,285.0 | 1.77× faster |
| around.decimals | 1,024 elements | 4,119.5 | 2,316.5 | 1.78× faster |
| zeros | 3 elements | 191.6 | 107.4 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,050.0 | 12,900.0 | 1.79× faster |
| negative | 1,024 elements | 713.8 | 398.3 | 1.79× faster |
| fabs | 3 elements | 370.0 | 206.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 12,900.0 | 1.80× faster |
| var | 1,024 elements | 11,964.0 | 6,648.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| diagonal | 1 × 3 | 699.0 | 385.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,684.0 | 1,471.7 | 1.82× faster |
| floor divide | 3 elements | 472.7 | 259.1 | 1.82× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 970.0 | 1.82× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,206.6 | 661.1 | 1.83× faster |
| fmax | 3 elements | 466.5 | 255.5 | 1.83× faster |
| fmin | 3 elements | 466.5 | 255.5 | 1.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,610.0 | 15,110.0 | 1.83× faster |
| diagonal | 32 × 32 | 706.5 | 386.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 1,108.7 | 604.9 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| square | 3 elements | 435.5 | 237.5 | 1.83× faster |
| logical and | 1,024 elements | 1,558.8 | 848.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,850.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| round.decimals | 1,024 elements | 4,270.5 | 2,316.0 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,050.0 | 15,195.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 473.5 | 255.6 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,400.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 3,400.0 | 1.85× faster |
| Output reuse: round | 512 × 3, float64 | 1,670.0 | 900.0 | 1.86× faster |
| empty like | 3 elements | 336.0 | 181.0 | 1.86× faster |
| divide | 3 elements | 419.9 | 225.9 | 1.86× faster |
| integer remainder | 1,024 elements, int64 | 8,102.8 | 4,348.6 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| ndim | 3 elements | 209.0 | 112.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| true divide | 3 elements | 416.0 | 222.7 | 1.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,900.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 471.1 | 251.6 | 1.87× faster |
| zeros | 1,024 elements | 336.7 | 179.8 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,950.0 | 5,300.0 | 1.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,142.7 | 4,335.4 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 51,624.5 | 27,416.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 469.9 | 249.1 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| size | 3 elements | 246.5 | 130.5 | 1.89× faster |
| ndim | 1,024 elements | 209.0 | 110.5 | 1.89× faster |
| size | 1,024 elements | 247.0 | 130.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| integer mod | 1,024 elements, int64 | 8,172.2 | 4,315.7 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,900.0 | 1.89× faster |
| arcsinh | 3 elements | 460.5 | 243.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,616.7 | 849.1 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| abs | 1,024 elements | 744.7 | 390.6 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,890.0 | 15,150.0 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 430.0 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 430.0 | 1.91× faster |
| absolute | 1,024 elements | 758.6 | 397.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,580.0 | 7,080.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| Array method: min | 1,024 elements | 935.3 | 486.9 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 480.3 | 249.5 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 420.0 | 1.93× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,113.3 | 577.1 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 474.3 | 245.4 | 1.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,000.0 | 1.93× faster |
| in-place mod | 1,024 elements | 8,900.0 | 4,600.0 | 1.93× faster |
| fmin.different | 3 elements | 425.5 | 219.5 | 1.94× faster |
| sinh | 3 elements | 447.0 | 230.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| not equal | 1,024 elements | 715.0 | 367.2 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 477.4 | 244.9 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 12,200.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,958.0 | 2,024.9 | 1.95× faster |
| integer power | 1,024 elements, int64 | 2,199.1 | 1,124.8 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 2,199.2 | 1,124.7 | 1.96× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,700.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 540.0 | 1.96× faster |
| var | 3 elements | 9,827.5 | 4,991.0 | 1.97× faster |
| isscalar | 3 elements | 646.0 | 328.0 | 1.97× faster |
| isscalar | 1,024 elements | 628.5 | 318.5 | 1.97× faster |
| Array method: max | 1,024 elements | 939.8 | 474.4 | 1.98× faster |
| mod | 1,024 elements | 15,006.5 | 7,572.0 | 1.98× faster |
| less equal | 1,024 elements | 722.5 | 364.5 | 1.98× faster |
| rint | 3 elements | 410.0 | 206.5 | 1.99× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,830.0 | 1,425.0 | 1.99× faster |
| subtract | 1,024 elements | 797.3 | 400.5 | 1.99× faster |
| empty | 1,024 elements | 234.2 | 117.4 | 1.99× faster |
| arcsin | 3 elements | 429.0 | 215.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,365.0 | 2,680.0 | 2.00× faster |
| nvarray | 1,024 elements | 329.3 | 164.4 | 2.00× faster |
| arctan | 3 elements | 397.5 | 198.0 | 2.01× faster |
| add | 1,024 elements | 832.7 | 414.7 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,300.0 | 11,600.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,100.0 | 11,500.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,800.0 | 11,350.0 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,380.0 | 14,610.0 | 2.01× faster |
| remainder | 1,024 elements | 14,834.0 | 7,371.7 | 2.01× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,730.0 | 11,745.0 | 2.02× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 430.0 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,530.0 | 1,250.0 | 2.02× faster |
| log1p | 3 elements | 409.0 | 202.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,900.0 | 11,800.0 | 2.03× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 385.0 | 2.03× faster |
| integer add | 3 elements, int64 | 429.1 | 211.4 | 2.03× faster |
| exp | 3 elements | 429.5 | 211.5 | 2.03× faster |
| bitwise xor | 1,024 elements | 1,137.2 | 559.6 | 2.03× faster |
| power | 1,024 elements | 17,799.5 | 8,747.5 | 2.03× faster |
| expm1 | 3 elements | 431.0 | 211.5 | 2.04× faster |
| pow | 1,024 elements | 17,600.0 | 8,630.9 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.0 | 11,600.0 | 2.04× faster |
| sin out | 8 elements | 440.0 | 215.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| log2 | 3 elements | 441.0 | 215.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 1,133.6 | 552.1 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,850.0 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 360.0 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 360.0 | 2.06× faster |
| multiply | 1,024 elements | 796.8 | 387.5 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| log | 3 elements | 425.0 | 206.5 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,284.7 | 1,109.7 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.0 | 11,200.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| normalize | 1,024 elements | 3,336.0 | 1,611.8 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,700.0 | 2.07× faster |
| where(condition): 2d | 8 × 2 | 790.0 | 380.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 11,000.0 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,780.0 | 2,775.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 2,900.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| logical xor | 3 elements | 423.2 | 202.5 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.7 | 211.9 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| left shift | 3 elements | 423.5 | 201.2 | 2.10× faster |
| Array method: flatten | 3 elements | 283.7 | 134.7 | 2.11× faster |
| right shift | 3 elements | 422.6 | 200.6 | 2.11× faster |
| array | 3 elements | 399.0 | 189.1 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| fromiter | 3 elements | 706.5 | 334.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| Array method: copy | 3 elements | 280.1 | 132.0 | 2.12× faster |
| log10 | 3 elements | 434.5 | 204.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| greater equal | 1,024 elements | 704.5 | 331.2 | 2.13× faster |
| arctan2 | 1,024 elements | 13,899.0 | 6,529.3 | 2.13× faster |
| bitwise and | 1,024 elements | 1,177.6 | 553.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 8,850.0 | 2.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 455.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 3,400.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| logical or | 3 elements | 431.2 | 202.0 | 2.13× faster |
| signbit | 3 elements | 430.5 | 201.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 441.2 | 206.4 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 3,600.0 | 2.14× faster |
| rad2deg | 3 elements | 391.8 | 183.1 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 3,100.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 423.7 | 197.5 | 2.15× faster |
| isinf | 1,024 elements | 759.5 | 354.0 | 2.15× faster |
| atleast 2d | 3 elements | 614.5 | 286.0 | 2.15× faster |
| less | 1,024 elements | 727.7 | 338.6 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| degrees | 3 elements | 392.3 | 182.2 | 2.15× faster |
| equal | 1,024 elements | 733.7 | 340.7 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 6,140.4 | 2,847.0 | 2.16× faster |
| atleast 2d | 1,024 elements | 617.0 | 286.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,550.0 | 5,350.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| integer multiply | 3 elements, int64 | 425.6 | 196.1 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,750.0 | 2.17× faster |
| greater | 1,024 elements | 743.2 | 341.9 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 380.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,450.0 | 8,900.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 9,100.0 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 620.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,600.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,250.0 | 9,200.0 | 2.20× faster |
| deg2rad | 3 elements | 393.3 | 178.5 | 2.20× faster |
| argmax | 1,024 elements | 1,314.5 | 596.5 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 240.0 | 2.21× faster |
| operator.xor | 1,024 elements | 1,246.5 | 564.4 | 2.21× faster |
| radians | 3 elements | 391.1 | 176.8 | 2.21× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,209.6 | 546.5 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| arctan2 | 3 elements | 465.8 | 209.4 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,000.0 | 2.23× faster |
| isnan | 3 elements | 454.5 | 202.5 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 367.0 | 163.5 | 2.24× faster |
| where(condition): 1d | 512 elements | 2,180.0 | 970.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,450.0 | 12,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| bincount | 3 elements | 500.5 | 222.0 | 2.25× faster |
| rint | 1,024 elements | 791.0 | 350.5 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,550.0 | 8,200.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,630.0 | 720.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,800.0 | 8,300.0 | 2.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,655.0 | 730.0 | 2.27× faster |
| integer power | 3 elements, int64 | 421.0 | 185.2 | 2.27× faster |
| integer less | 1,024 elements, int64 | 811.8 | 357.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 808.1 | 355.3 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,550.0 | 12,100.0 | 2.28× faster |
| isfinite | 3 elements | 443.0 | 194.5 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 471.7 | 207.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,250.0 | 11,500.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,050.0 | 4,400.0 | 2.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,210.0 | 2,280.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,600.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,750.0 | 2.29× faster |
| integer mod | 3 elements, int64 | 439.4 | 191.8 | 2.29× faster |
| isinf | 3 elements | 440.0 | 191.5 | 2.30× faster |
| matmul | 1,024 elements | 1,080.5 | 469.9 | 2.30× faster |
| transpose | 16 × 64 | 422.0 | 183.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,600.0 | 12,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,930.0 | 13,855.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 442.3 | 191.8 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 431.7 | 186.8 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| square | 1,024 elements | 830.5 | 359.0 | 2.31× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,235.0 | 533.7 | 2.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,690.0 | 730.0 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,150.0 | 2,650.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,700.0 | 11,900.0 | 2.33× faster |
| integer less | 3 elements, int64 | 429.9 | 184.5 | 2.33× faster |
| cumprod | 1,024 elements | 5,099.0 | 2,187.1 | 2.33× faster |
| bitwise xor | 3 elements | 429.0 | 183.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 437.0 | 186.7 | 2.34× faster |
| integer less equal | 1,024 elements, int64 | 835.9 | 356.4 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,400.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,900.0 | 11,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,750.0 | 11,350.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 8,400.0 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,910.0 | 2,080.0 | 2.36× faster |
| bitwise or | 3 elements | 440.3 | 186.4 | 2.36× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,630.0 | 690.0 | 2.36× faster |
| integer greater equal | 1,024 elements, int64 | 834.6 | 353.2 | 2.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| transpose | 1 × 3 | 403.0 | 170.5 | 2.36× faster |
| integer equal | 3 elements, int64 | 427.5 | 180.3 | 2.37× faster |
| bitwise and | 3 elements | 435.8 | 183.8 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 469.8 | 197.8 | 2.38× faster |
| Output reuse: rint | 8 × 3, float64 | 405.0 | 170.0 | 2.38× faster |
| integer greater | 3 elements, int64 | 430.8 | 180.8 | 2.38× faster |
| floor divide | 1,024 elements | 15,054.5 | 6,317.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,550.0 | 2.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,320.0 | 1,390.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| copysign | 3 elements | 438.5 | 183.5 | 2.39× faster |
| hypot | 3 elements | 420.7 | 176.0 | 2.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| reshape | 1,024 elements | 725.5 | 302.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| ceil | 3 elements | 399.9 | 166.3 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| integer not equal | 3 elements, int64 | 440.9 | 183.0 | 2.41× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.0 | 415.0 | 2.41× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 600.0 | 2.42× faster |
| Array method: astype | 3 elements | 378.8 | 156.7 | 2.42× faster |
| integer less equal | 3 elements, int64 | 431.5 | 178.5 | 2.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,790.0 | 740.0 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 701.9 | 289.9 | 2.42× faster |
| logical and | 3 elements | 429.1 | 177.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| floor | 3 elements | 404.4 | 166.2 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| around.decimals | 3 elements | 2,741.0 | 1,123.5 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| not equal | 3 elements | 441.0 | 180.6 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| dot | 1,024 elements | 870.6 | 355.5 | 2.45× faster |
| integer operator.subtract | 3 elements, int64 | 470.7 | 192.1 | 2.45× faster |
| Output reuse: amin | 512 × 3, float64 | 16,075.0 | 6,550.0 | 2.45× faster |
| Array method: astype | 1,024 elements | 1,101.3 | 448.5 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,750.0 | 2.46× faster |
| sin | 3 elements | 403.3 | 164.1 | 2.46× faster |
| column stack | 1,024 elements | 3,565.0 | 1,449.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 463.8 | 188.5 | 2.46× faster |
| less equal | 3 elements | 433.4 | 176.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| equal | 3 elements | 445.6 | 180.6 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| less | 3 elements | 438.4 | 177.3 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 400.0 | 2.48× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| operator.left shift | 3 elements | 469.7 | 189.4 | 2.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,450.0 | 3,000.0 | 2.48× faster |
| greater | 3 elements | 450.4 | 181.0 | 2.49× faster |
| Output reuse: add | 512 × 3, float64 | 1,170.0 | 470.0 | 2.49× faster |
| Output reuse: amax | 512 × 3, float64 | 16,045.0 | 6,440.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| concatenate | 3 elements | 784.5 | 312.5 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 2,900.0 | 2.52× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,035.0 | 1,600.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,800.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,400.0 | 2.54× faster |
| Arguments: bincount weights | 8 elements | 710.0 | 280.0 | 2.54× faster |
| integer not equal | 1,024 elements, int64 | 805.2 | 317.3 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 5,000.0 | 2.54× faster |
| integer equal | 1,024 elements, int64 | 780.7 | 306.9 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| nonzero | 3 elements | 583.0 | 229.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,150.0 | 7,500.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| copy | 3 elements | 566.5 | 221.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| arccos | 3 elements | 412.9 | 160.9 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 440.0 | 2.57× faster |
| interp.unordered | 1,024 elements | 38,139.5 | 14,843.5 | 2.57× faster |
| integer divmod | 3 elements, int64 | 1,097.3 | 426.8 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| operator.matmul | 1,024 elements | 1,065.0 | 413.5 | 2.58× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| operator.divmod | 3 elements | 1,165.0 | 451.6 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| round.decimals | 3 elements | 2,715.5 | 1,051.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,200.0 | 8,200.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 6,520.0 | 2,520.0 | 2.59× faster |
| Array method: copy | 1,024 elements | 532.1 | 205.5 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,450.0 | 2,100.0 | 2.60× faster |
| Array method: flatten | 1,024 elements | 530.4 | 204.2 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,170.0 | 450.0 | 2.60× faster |
| integer operator.negative | 1,024 elements, int64 | 711.8 | 273.6 | 2.60× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 380.0 | 2.61× faster |
| minimum | 3 elements | 436.7 | 167.4 | 2.61× faster |
| invert | 1,024 elements | 1,055.2 | 404.3 | 2.61× faster |
| operator.floordiv | 3 elements | 495.8 | 189.9 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,100.0 | 3,100.0 | 2.61× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,815.0 | 1,460.0 | 2.61× faster |
| greater equal | 3 elements | 449.5 | 171.9 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,000.0 | 10,700.0 | 2.62× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 469.9 | 179.3 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| bitwise not | 1,024 elements | 1,052.5 | 400.9 | 2.63× faster |
| operator.right shift | 3 elements | 480.5 | 183.0 | 2.63× faster |
| maximum | 3 elements | 436.0 | 166.0 | 2.63× faster |
| bitwise invert | 1,024 elements | 1,052.7 | 400.4 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| tan | 3 elements | 397.6 | 151.0 | 2.63× faster |
| concatenate | 1,024 elements | 1,302.5 | 494.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,350.0 | 8,100.0 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 3,386.5 | 1,281.5 | 2.64× faster |
| bitwise not | 3 elements | 393.9 | 149.0 | 2.64× faster |
| result type | 3 elements | 216.4 | 81.8 | 2.65× faster |
| result type | 1,024 elements | 216.5 | 81.8 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| count nonzero | 3 elements | 308.5 | 116.5 | 2.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| logical not | 3 elements | 397.8 | 150.1 | 2.65× faster |
| inner | 1,024 elements | 1,099.5 | 414.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 10,100.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,400.0 | 10,300.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 384.5 | 144.4 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| unravel index | 3 elements | 902.5 | 338.0 | 2.67× faster |
| integer operator.less | 1,024 elements, int64 | 903.8 | 338.3 | 2.67× faster |
| bitwise invert | 3 elements | 392.2 | 146.6 | 2.68× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| reshape | 3 elements | 753.5 | 281.0 | 2.68× faster |
| cos | 3 elements | 396.8 | 147.9 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 425.5 | 158.5 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,600.0 | 3,200.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 7,400.0 | 2.69× faster |
| invert | 3 elements | 394.3 | 146.6 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,400.0 | 7,200.0 | 2.69× faster |
| 2D vector absolute value | pre-existing rows | 406.8 | 150.9 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 919.7 | 339.9 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,450.0 | 9,750.0 | 2.71× faster |
| sign | 3 elements | 405.7 | 149.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 910.5 | 334.9 | 2.72× faster |
| Output reuse: sign | 512 × 3, float64 | 1,550.0 | 570.0 | 2.72× faster |
| integer operator.greater | 1,024 elements, int64 | 909.7 | 334.5 | 2.72× faster |
| shape | 3 elements | 238.0 | 87.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,800.0 | 10,200.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 6,600.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.0 | 7,700.0 | 2.73× faster |
| integer negative | 3 elements, int64 | 398.8 | 145.9 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 9,800.0 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 481.1 | 175.8 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,850.0 | 9,800.0 | 2.74× faster |
| shape | 1,024 elements | 237.5 | 86.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 9,500.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| positive | 3 elements | 397.5 | 144.5 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| operator.xor | 3 elements | 473.1 | 171.1 | 2.77× faster |
| squared length | 1,024 elements | 945.4 | 341.8 | 2.77× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 440.0 | 2.77× faster |
| integer absolute | 3 elements, int64 | 390.8 | 140.8 | 2.78× faster |
| nanmax | 1,024 elements, finite/NaN | 3,518.5 | 1,267.5 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,550.0 | 5,950.0 | 2.78× faster |
| indices | 32 × 32 | 4,339.0 | 1,555.5 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,600.0 | 5,950.0 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 471.0 | 168.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,408.8 | 502.3 | 2.80× faster |
| integer operator.bitwise and | 3 elements, int64 | 480.9 | 171.4 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 800.0 | 2.81× faster |
| integer operator.bitwise or | 3 elements, int64 | 486.1 | 172.7 | 2.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,590.0 | 920.0 | 2.82× faster |
| integer maximum | 3 elements, int64 | 433.4 | 153.8 | 2.82× faster |
| integer abs | 3 elements, int64 | 394.3 | 139.9 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,650.0 | 6,600.0 | 2.83× faster |
| empty like | 1,024 elements | 503.0 | 178.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,300.0 | 5,750.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| Arguments: interp period | 512 elements | 21,535.0 | 7,575.0 | 2.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 861.2 | 300.8 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| integer subtract | 1,024 elements, int64 | 1,157.2 | 401.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 4,600.0 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| integer minimum | 3 elements, int64 | 450.2 | 154.6 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,800.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.invert | 1,024 elements, int64 | 1,083.0 | 371.3 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 473.7 | 161.5 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: invert | 512 × 3, int64 | 1,250.0 | 425.0 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 476.7 | 162.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,120.0 | 380.0 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 479.1 | 162.5 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 478.0 | 161.8 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 407.4 | 137.5 | 2.96× faster |
| integer operator.greater equal | 3 elements, int64 | 476.9 | 160.9 | 2.96× faster |
| sqrt | 3 elements | 394.2 | 132.9 | 2.97× faster |
| Array protocol: contains | 1,024 int64 elements | 2,411.4 | 809.7 | 2.98× faster |
| integer operator.equal | 1,024 elements, int64 | 865.9 | 289.4 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| frombuffer.offset | 1,024 elements | 559.5 | 185.0 | 3.02× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,660.0 | 2,200.0 | 3.03× faster |
| frombuffer.offset | 3 elements | 552.5 | 182.5 | 3.03× faster |
| abs | 3 elements | 407.4 | 134.5 | 3.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,450.0 | 3.03× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,400.0 | 3.04× faster |
| squared distance | 1,024 elements | 2,058.2 | 677.7 | 3.04× faster |
| where | 1,024 elements | 2,198.0 | 722.9 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,140.3 | 374.6 | 3.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,400.0 | 4,400.0 | 3.05× faster |
| Array method: prod | 1,024 elements | 1,834.0 | 600.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| absolute | 3 elements | 410.9 | 134.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| random.rand | 1,024 elements | 7,261.0 | 2,366.5 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,065.0 | 670.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| copy | 1,024 elements | 905.5 | 293.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,950.0 | 1,600.0 | 3.09× faster |
| negative | 3 elements | 413.4 | 133.4 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| integer operator.invert | 3 elements, int64 | 414.8 | 133.5 | 3.11× faster |
| Array method: prod | 3 elements | 723.0 | 232.5 | 3.11× faster |
| argmin | 1,024 elements | 1,335.5 | 428.5 | 3.12× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,655.0 | 1,170.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,160.0 | 2,290.0 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| integer operator.less equal | 3 elements, int64 | 505.1 | 160.5 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| integer operator.negative | 3 elements, int64 | 421.1 | 133.6 | 3.15× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,555.0 | 810.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 979.5 | 310.0 | 3.16× faster |
| Output reuse: clip | 8 × 3, float64 | 2,150.0 | 680.0 | 3.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,650.0 | 1,150.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 417.7 | 131.1 | 3.19× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.0 | 370.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,570.0 | 490.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| Output reuse: add | 8 × 3, float64 | 705.0 | 220.0 | 3.20× faster |
| operator.divmod | 1,024 elements | 9,308.3 | 2,903.1 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 9,232.5 | 2,877.8 | 3.21× faster |
| bool | scalar 1,024 | 287.5 | 89.5 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| Array method: all | 1,024 elements | 2,552.5 | 794.1 | 3.21× faster |
| 3D vector unary plus | pre-existing rows | 427.7 | 133.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,625.0 | 1,120.0 | 3.24× faster |
| vecdot | 1,024 elements | 962.5 | 296.5 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 6,960.0 | 2,140.0 | 3.25× faster |
| take | 1,024 elements | 4,531.5 | 1,393.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D vector unary plus | pre-existing rows | 426.2 | 130.4 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| divmod | 1,024 elements | 14,264.0 | 4,345.0 | 3.28× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,480.0 | 755.0 | 3.28× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,060.0 | 3,060.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| squeeze | 1 × 3 | 372.5 | 113.0 | 3.30× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,465.0 | 4,690.0 | 3.30× faster |
| bincount | 1,024 elements | 1,626.5 | 492.0 | 3.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,755.0 | 530.0 | 3.31× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,235.0 | 975.0 | 3.32× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| fliplr | 3 elements | 437.5 | 131.0 | 3.34× faster |
| eye | 32 × 32 | 1,647.5 | 493.0 | 3.34× faster |
| fliplr | 1,024 elements | 438.0 | 131.0 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 419.8 | 125.5 | 3.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,426.0 | 9,681.0 | 3.35× faster |
| array equiv | 3 elements | 1,961.5 | 584.0 | 3.36× faster |
| random.rand | 3 elements | 659.5 | 196.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,390.0 | 710.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 1,500.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: index range | 512 × 3, float64 | 30,120.0 | 8,940.0 | 3.37× faster |
| arange | 3 elements | 469.6 | 139.3 | 3.37× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 450.0 | 3.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,640.0 | 775.0 | 3.41× faster |
| diag | 3 elements | 1,329.5 | 390.0 | 3.41× faster |
| linspace: dtype=int64 | 512 samples | 8,560.0 | 2,510.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| integer add | 1,024 elements, int64 | 1,082.5 | 316.5 | 3.42× faster |
| diag | 32 elements | 1,702.0 | 497.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: sum | 512 × 3, float64 | 7,175.0 | 2,090.0 | 3.43× faster |
| isclose | 1,024 elements | 20,193.5 | 5,882.0 | 3.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,900.0 | 2,300.0 | 3.43× faster |
| count nonzero | 1,024 elements | 1,049.5 | 305.5 | 3.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,030.0 | 590.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,457.5 | 713.0 | 3.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,175.0 | 630.0 | 3.45× faster |
| integer floor divide | 1,024 elements, int64 | 8,048.0 | 2,330.4 | 3.45× faster |
| vstack | 1,024 elements | 3,278.5 | 946.0 | 3.47× faster |
| moveaxis | 16 × 64 | 2,535.5 | 731.5 | 3.47× faster |
| linspace: endpoint=False | 512 samples | 5,550.0 | 1,600.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| Array method: max | 3 elements | 712.9 | 205.2 | 3.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,007.3 | 289.2 | 3.48× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,550.0 | 3.48× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,110.0 | 2,040.0 | 3.49× faster |
| Array method: min | 3 elements | 717.6 | 205.3 | 3.50× faster |
| fromiter | 1,024 elements | 17,996.0 | 5,143.5 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| linspace: dtype=bool | 512 samples | 8,155.0 | 2,330.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| unique: return counts | 512 elements | 15,550.0 | 4,440.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,381.5 | 2,674.5 | 3.51× faster |
| array equal | 3 elements | 1,418.5 | 404.0 | 3.51× faster |
| flatnonzero | 3 elements | 1,150.0 | 327.5 | 3.51× faster |
| linspace: retstep=True | 512 samples | 6,535.0 | 1,860.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,012.6 | 286.4 | 3.54× faster |
| Array protocol: iter | 1,024 int64 elements | 32,953.0 | 9,294.0 | 3.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,042.6 | 293.5 | 3.55× faster |
| Output reuse: positive | 512 × 3, float64 | 995.0 | 280.0 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,320.0 | 370.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 420.0 | 3.57× faster |
| Arguments: index range | 8 × 3, float64 | 2,430.0 | 680.0 | 3.57× faster |
| Array method: sum | 1,024 elements | 977.5 | 273.4 | 3.58× faster |
| vstack | 3 elements | 2,555.5 | 714.5 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,029.2 | 287.5 | 3.58× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.5 | 104.5 | 3.58× faster |
| operator.floordiv | 1,024 elements | 8,288.4 | 2,312.5 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,034.3 | 288.4 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 991.4 | 276.1 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,100.0 | 3.59× faster |
| column stack | 3 elements | 2,313.5 | 643.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,033.8 | 286.9 | 3.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,550.0 | 430.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,039.0 | 288.2 | 3.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,210.0 | 890.0 | 3.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 840.0 | 3.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,530.0 | 1,255.0 | 3.61× faster |
| Arguments: fromiter count | 512 Python integers | 9,640.0 | 2,670.0 | 3.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.0 | 1,250.0 | 3.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 760.0 | 210.0 | 3.62× faster |
| divmod | 3 elements | 1,147.9 | 316.8 | 3.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 725.0 | 200.0 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,063.2 | 293.0 | 3.63× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,052.7 | 290.0 | 3.63× faster |
| cumsum | 1,024 elements | 4,366.5 | 1,196.5 | 3.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,081.2 | 293.8 | 3.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,089.0 | 295.3 | 3.69× faster |
| 3D vector negation | pre-existing rows | 442.4 | 119.9 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,063.4 | 288.1 | 3.69× faster |
| 2D vector negation | pre-existing rows | 441.3 | 119.3 | 3.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.0 | 1,270.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| allclose | 1,024 elements | 22,113.5 | 5,964.0 | 3.71× faster |
| ptp | 1,024 elements | 3,044.5 | 820.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,500.0 | 3.71× faster |
| eye | 2 × 2 | 1,419.5 | 382.0 | 3.72× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,475.0 | 3,620.0 | 3.72× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,230.0 | 330.0 | 3.73× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,600.0 | 3,900.0 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,600.0 | 3,900.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 1,600.0 | 3.75× faster |
| trace | 32 × 32 | 1,294.5 | 345.0 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 210.0 | 3.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,615.0 | 960.0 | 3.77× faster |
| array equiv | 1,024 elements | 2,762.0 | 732.0 | 3.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| amin | 1,024 elements | 1,577.9 | 415.9 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,071.5 | 282.4 | 3.79× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,885.0 | 760.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,500.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 300.0 | 3.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.0 | 950.0 | 3.81× faster |
| diff | 3 elements | 2,201.0 | 577.0 | 3.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,910.0 | 500.0 | 3.82× faster |
| Array method: any | 3 elements | 1,410.5 | 369.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,035.9 | 270.7 | 3.83× faster |
| ix  | 1,024 elements | 2,217.9 | 579.1 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,600.0 | 3,800.0 | 3.84× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Arguments: take clip | 8 × 3, float64 | 1,270.0 | 330.0 | 3.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,890.0 | 750.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| integer operator.add | 1,024 elements, int64 | 1,187.8 | 307.6 | 3.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,700.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,069.8 | 276.8 | 3.86× faster |
| stack | 1,024 elements | 3,274.8 | 847.3 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,150.0 | 3,400.0 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,600.0 | 3,500.0 | 3.89× faster |
| int64 | scalar 1,024 | 330.5 | 85.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| copysign | 1,024 elements | 2,822.0 | 722.5 | 3.91× faster |
| Array protocol: iter | 3 int64 elements | 617.0 | 157.8 | 3.91× faster |
| clip | 1,024 elements | 2,770.5 | 708.5 | 3.91× faster |
| identity | 2 × 2 | 1,637.5 | 416.0 | 3.94× faster |
| ix  | 3 elements | 2,211.4 | 561.7 | 3.94× faster |
| int64 | scalar 3 | 339.0 | 86.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,850.0 | 3.95× faster |
| amax | 1,024 elements | 1,580.4 | 400.5 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,820.0 | 460.0 | 3.96× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 5,200.0 | 3.96× faster |
| arange | 1,024 elements | 811.2 | 204.6 | 3.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,550.0 | 1,900.0 | 3.97× faster |
| intp | scalar 1,024 | 338.5 | 85.0 | 3.98× faster |
| intp | scalar 3 | 335.5 | 84.0 | 3.99× faster |
| unique: return index | 512 elements | 17,850.0 | 4,465.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| distance | 1,024 elements | 2,953.0 | 738.0 | 4.00× faster |
| identity | 32 × 32 | 2,180.0 | 544.5 | 4.00× faster |
| rollaxis | 1 × 3 | 792.5 | 197.5 | 4.01× faster |
| ravel multi index | 3 elements | 1,101.0 | 274.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 880.6 | 219.1 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,100.0 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,950.0 | 3,200.0 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 5,100.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| broadcast arrays | 1,024 elements | 1,455.0 | 358.0 | 4.06× faster |
| positive | 1,024 elements | 864.2 | 212.5 | 4.07× faster |
| take | 3 elements | 1,047.5 | 257.5 | 4.07× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 570.0 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 410.0 | 4.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,850.0 | 3,400.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 3,800.0 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,400.0 | 4.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.0 | 330.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,100.0 | 4.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,100.0 | 4.10× faster |
| broadcast arrays | 3 elements | 1,459.5 | 356.0 | 4.10× faster |
| rollaxis | 16 × 64 | 802.0 | 195.5 | 4.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,000.0 | 3,900.0 | 4.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 5,250.0 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,400.0 | 4.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,780.0 | 1,160.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,050.0 | 5,100.0 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,100.0 | 4.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 650.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,085.0 | 1,705.0 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,100.0 | 4.16× faster |
| trace | 1 × 3 | 1,297.5 | 311.5 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 3,600.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 5,500.0 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,965.0 | 2,610.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 950.0 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 780.4 | 185.2 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,600.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,890.0 | 920.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,000.0 | 4.23× faster |
| cross | 1,024 × 3 | 26,692.5 | 6,298.8 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 768.5 | 181.1 | 4.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,300.0 | 3,600.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as right operand | 820.0 | 192.1 | 4.27× faster |
| 3D vector addition | existing row, tuple as right operand | 833.7 | 195.3 | 4.27× faster |
| searchsorted | 1,024 elements | 15,661.5 | 3,659.0 | 4.28× faster |
| 3D vector subtraction | existing row, tuple as right operand | 836.1 | 195.3 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 817.0 | 190.6 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 829.8 | 193.2 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.2 | 186.4 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| array equal | 1,024 elements | 2,539.5 | 588.5 | 4.32× faster |
| Arguments: take clip | 512 × 3, float64 | 6,180.0 | 1,430.0 | 4.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 310.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,900.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 826.1 | 190.1 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 820.8 | 188.6 | 4.35× faster |
| isneginf | 1,024 elements | 2,775.0 | 637.0 | 4.36× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,280.0 | 1,440.0 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 825.3 | 189.2 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,900.0 | 4.37× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,665.0 | 610.0 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 5,400.0 | 4.37× faster |
| bool | scalar 3 | 393.5 | 90.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,400.0 | 4.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,150.0 | 3,000.0 | 4.38× faster |
| rad2deg | 1,024 elements | 2,047.4 | 466.7 | 4.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,460.0 | 560.0 | 4.39× faster |
| prod | 1,024 elements | 2,581.0 | 587.5 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 2,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| meshgrid | two 32-element vectors | 14,281.5 | 3,229.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| full like | 3 elements | 1,200.0 | 270.0 | 4.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,350.0 | 4.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 784.3 | 175.6 | 4.47× faster |
| degrees | 1,024 elements | 2,057.8 | 460.4 | 4.47× faster |
| diff | 1,024 elements | 3,088.5 | 691.0 | 4.47× faster |
| Output reuse: stack | 8 × 3, float64 | 3,000.0 | 670.0 | 4.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,155.0 | 480.0 | 4.49× faster |
| integer positive | 1,024 elements, int64 | 942.4 | 209.6 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 2,800.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 180.0 | 4.50× faster |
| full | 3 elements | 916.0 | 203.5 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,300.0 | 4.52× faster |
| integer divide | 3 elements, int64 | 995.3 | 220.1 | 4.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 2,800.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,990.0 | 1,760.0 | 4.54× faster |
| integer true divide | 3 elements, int64 | 1,021.3 | 224.9 | 4.54× faster |
| 3D vector addition | existing row, tuple as left operand | 852.7 | 187.7 | 4.54× faster |
| expand dims | 1,024 elements | 1,546.0 | 340.0 | 4.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 180.0 | 4.56× faster |
| 2D vector addition | existing row, tuple as left operand | 842.0 | 184.7 | 4.56× faster |
| all | 1,024 elements | 3,296.0 | 722.9 | 4.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 844.6 | 185.2 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 821.8 | 179.6 | 4.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,300.0 | 4.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,925.0 | 420.0 | 4.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 410.0 | 4.61× faster |
| interp | 3 elements | 1,046.0 | 226.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| expand dims | 3 elements | 1,580.0 | 337.5 | 4.68× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,975.0 | 420.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,100.0 | 4.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,255.0 | 690.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,500.0 | 1,800.0 | 4.72× faster |
| interp.unordered | 3 elements | 990.0 | 209.5 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,560.0 | 750.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| vecdot | 3 elements | 845.5 | 178.0 | 4.75× faster |
| determinant | 32 × 32 | 10,903.0 | 2,288.0 | 4.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,150.0 | 1,700.0 | 4.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,530.0 | 1,980.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,350.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| full | 1,024 elements | 1,236.5 | 255.5 | 4.84× faster |
| full like | 1,024 elements | 1,558.0 | 321.5 | 4.85× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,725.0 | 4,480.0 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| integer operator.positive | 1,024 elements, int64 | 965.5 | 198.6 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,350.0 | 1,300.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,075.0 | 2,060.0 | 4.89× faster |
| nonzero | 1,024 elements | 4,622.5 | 943.5 | 4.90× faster |
| around | 1,024 elements | 1,649.0 | 336.5 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| where | 3 elements | 955.8 | 193.9 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,450.0 | 4.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.0 | 445.0 | 4.94× faster |
| matmul | 3 elements | 933.9 | 188.5 | 4.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,400.0 | 4.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,470.0 | 700.0 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 650.0 | 4.97× faster |
| stack | 3 elements | 2,497.6 | 502.0 | 4.98× faster |
| broadcast shapes | 3 elements | 1,389.0 | 279.0 | 4.98× faster |
| Output reuse: std | 512 × 3, float64 | 30,085.0 | 6,040.0 | 4.98× faster |
| broadcast shapes | 1,024 elements | 1,394.0 | 279.5 | 4.99× faster |
| linalg.det | 32 × 32 | 11,389.5 | 2,283.0 | 4.99× faster |
| flatnonzero | 1,024 elements | 5,213.5 | 1,044.0 | 4.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| isposinf | 1,024 elements | 3,397.0 | 679.0 | 5.00× faster |
| broadcast to | 3 elements | 2,463.0 | 491.5 | 5.01× faster |
| broadcast to | 1,024 elements | 2,468.0 | 492.0 | 5.02× faster |
| Output reuse: var | 512 × 3, float64 | 29,180.0 | 5,810.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| outer | 1,024 elements | 16,951.5 | 3,335.0 | 5.08× faster |
| Arguments: var correction | 512 × 3, float64 | 29,105.0 | 5,720.0 | 5.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,710.0 | 530.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 1,300.0 | 5.12× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,745.0 | 5,760.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| round | 1,024 elements | 1,539.4 | 296.9 | 5.18× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 210.0 | 5.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,100.0 | 5.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 660.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: mean | 512 × 3, float64 | 10,820.0 | 2,080.0 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 2,100.0 | 400.0 | 5.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,410.0 | 5,790.0 | 5.25× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| hypot | 1,024 elements | 5,217.3 | 989.9 | 5.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 1,800.0 | 5.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,060.0 | 5,885.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,250.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,100.0 | 2,100.0 | 5.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,150.0 | 1,540.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 2,300.0 | 5.30× faster |
| integer operator.true divide | 3 elements, int64 | 1,048.0 | 197.1 | 5.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,765.0 | 1,460.0 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| searchsorted | 3 elements | 1,115.5 | 209.0 | 5.34× faster |
| hstack | 1,024 elements | 2,602.1 | 487.0 | 5.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,800.0 | 5.36× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,540.0 | 660.0 | 5.36× faster |
| fabs | 1,024 elements | 2,395.0 | 446.5 | 5.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,810.0 | 5,550.0 | 5.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 3,900.0 | 5.38× faster |
| argsort | 3 elements, non-monotonic | 1,265.5 | 235.0 | 5.39× faster |
| Array protocol: repr | 1,024 int64 elements | 33,688.0 | 6,251.8 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| repeat | 3 elements | 1,137.0 | 210.0 | 5.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 830.0 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,000.0 | 5.42× faster |
| Output reuse: stack | 512 × 3, float64 | 7,885.0 | 1,450.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,800.0 | 5.44× faster |
| argmax | 3 elements | 1,035.5 | 190.0 | 5.45× faster |
| Arguments: std correction | 512 × 3, float64 | 30,915.0 | 5,670.0 | 5.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,310.0 | 790.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 3,950.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 927.8 | 169.5 | 5.47× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,610.0 | 1,750.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 1,800.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,450.0 | 3,900.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,410.0 | 800.0 | 5.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,000.0 | 5.53× faster |
| argmin | 3 elements | 1,048.5 | 189.5 | 5.53× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,950.0 | 350.0 | 5.57× faster |
| Arguments: unique equal nan | 512 elements | 14,020.0 | 2,515.0 | 5.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,750.0 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 1,200.0 | 5.62× faster |
| Output reuse: radians | 512 × 3, float64 | 2,760.0 | 490.0 | 5.63× faster |
| random.randint | 1,024 elements | 12,096.0 | 2,142.5 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| left shift | 1,024 elements | 1,613.0 | 282.8 | 5.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,700.0 | 5.70× faster |
| right shift | 1,024 elements | 1,950.1 | 341.4 | 5.71× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,875.0 | 500.0 | 5.75× faster |
| interp | 1,024 elements | 7,946.5 | 1,381.5 | 5.75× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,550.0 | 2,700.0 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,605.0 | 2,180.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,050.0 | 5.81× faster |
| Output reuse: prod | 512 × 3, float64 | 6,570.0 | 1,130.0 | 5.81× faster |
| repeat | 1,024 elements | 6,903.5 | 1,186.0 | 5.82× faster |
| Array method: mean | 1,024 elements | 3,013.0 | 516.0 | 5.84× faster |
| Array method: sum | 3 elements | 663.5 | 112.9 | 5.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 260.0 | 5.88× faster |
| sum | 1,024 elements | 1,712.5 | 290.6 | 5.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 950.0 | 5.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 950.0 | 5.89× faster |
| 2D vector cross product | pre-existing rows | 486.7 | 82.5 | 5.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,350.0 | 2,750.0 | 5.95× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 210.0 | 5.95× faster |
| std | 1,024 elements | 12,714.0 | 2,135.0 | 5.96× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,960.0 | 3,350.0 | 5.96× faster |
| around | 3 elements | 1,148.0 | 192.5 | 5.96× faster |
| meshgrid | two 3-element vectors | 12,574.0 | 2,100.0 | 5.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,750.0 | 6.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,810.0 | 630.0 | 6.05× faster |
| array split | 1,024 elements | 7,408.0 | 1,221.0 | 6.07× faster |
| split | 1,024 elements | 8,046.5 | 1,321.0 | 6.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,465.0 | 730.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,600.0 | 6.13× faster |
| zeros like: dtype=int | 8 elements | 1,290.0 | 210.0 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,850.0 | 1,600.0 | 6.16× faster |
| Output reuse: amax | 8 × 3, float64 | 2,230.0 | 360.0 | 6.19× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,363.0 | 4,087.0 | 6.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,105.0 | 3,060.0 | 6.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,540.0 | 11,900.0 | 6.26× faster |
| split | 3 elements | 7,314.5 | 1,165.0 | 6.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,040.0 | 11,935.0 | 6.29× faster |
| array | 1,024 elements | 35,896.0 | 5,700.8 | 6.30× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,600.0 | 3,100.0 | 6.32× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,755.0 | 1,225.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,400.0 | 1,800.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,100.0 | 2,700.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,845.0 | 10,530.0 | 6.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,156.5 | 3,316.0 | 6.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,200.0 | 500.0 | 6.40× faster |
| radians | 1,024 elements | 2,045.4 | 319.3 | 6.41× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,650.0 | 2,900.0 | 6.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,700.0 | 2,900.0 | 6.45× faster |
| operator.right shift | 1,024 elements | 2,093.8 | 324.2 | 6.46× faster |
| Array method: mean | 3 elements | 2,461.5 | 379.5 | 6.49× faster |
| deg2rad | 1,024 elements | 2,036.1 | 313.3 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,750.0 | 1,500.0 | 6.50× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,450.0 | 2,970.0 | 6.55× faster |
| Output reuse: amin | 8 × 3, float64 | 2,235.0 | 340.0 | 6.57× faster |
| array split | 3 elements | 6,561.5 | 998.0 | 6.57× faster |
| Array method: all | 3 elements | 1,374.4 | 209.0 | 6.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 850.0 | 6.59× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,530.0 | 990.0 | 6.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,150.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,519.6 | 1,137.0 | 6.61× faster |
| nansum | 1,024 elements, finite/NaN | 10,122.5 | 1,527.5 | 6.63× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,200.0 | 3,800.0 | 6.63× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,255.0 | 490.0 | 6.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,785.0 | 1,020.0 | 6.65× faster |
| operator.left shift | 1,024 elements | 1,798.5 | 269.6 | 6.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 2,800.0 | 6.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,890.0 | 580.0 | 6.71× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,425.0 | 10,330.0 | 6.72× faster |
| ravel multi index | 1,024 elements | 6,190.0 | 921.0 | 6.72× faster |
| operator.matmul | 3 elements | 961.0 | 142.5 | 6.74× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,560.0 | 970.0 | 6.76× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,410.0 | 500.0 | 6.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,600.0 | 6.85× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 210.0 | 6.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,070.0 | 4,775.0 | 6.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,430.0 | 925.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| prod | 3 elements | 1,373.5 | 196.0 | 7.01× faster |
| ones | 1,024 elements | 1,285.5 | 182.5 | 7.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,150.0 | 870.0 | 7.07× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,645.0 | 370.0 | 7.15× faster |
| Array method: any | 1,024 elements | 2,685.5 | 375.0 | 7.16× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,445.0 | 895.0 | 7.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,250.0 | 720.0 | 7.29× faster |
| cos | 1,024 elements | 4,286.0 | 584.6 | 7.33× faster |
| sin | 1,024 elements | 4,293.1 | 580.9 | 7.39× faster |
| Arguments: unique options | 512 elements | 35,280.0 | 4,750.0 | 7.43× faster |
| zeros like | 1,024 elements | 1,395.5 | 187.4 | 7.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 235.0 | 7.53× faster |
| ones like | 3 elements | 1,439.5 | 191.0 | 7.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,265.0 | 830.0 | 7.55× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,250.0 | 430.0 | 7.56× faster |
| Output reuse: prod | 8 × 3, float64 | 1,970.0 | 260.0 | 7.58× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,465.0 | 720.0 | 7.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,200.0 | 3,700.0 | 7.62× faster |
| cumsum | 3 elements | 1,640.0 | 215.0 | 7.63× faster |
| round | 3 elements | 1,107.3 | 143.8 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 2,080.0 | 270.0 | 7.70× faster |
| inner | 3 elements | 983.5 | 127.0 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,190.0 | 410.0 | 7.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,900.0 | 7.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,350.0 | 1,700.0 | 7.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,200.0 | 7.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,280.0 | 670.0 | 7.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,900.0 | 240.0 | 7.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,100.0 | 7.94× faster |
| ones like | 1,024 elements | 1,948.0 | 245.0 | 7.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,235.0 | 280.0 | 7.98× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,585.0 | 950.0 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 328,500.0 | 41,060.0 | 8.00× faster |
| isneginf | 3 elements | 1,498.5 | 187.0 | 8.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,500.0 | 3,300.0 | 8.03× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,100.0 | 260.0 | 8.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,800.0 | 590.0 | 8.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| ones | 3 elements | 970.0 | 118.6 | 8.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,060.0 | 615.0 | 8.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,000.0 | 1,800.0 | 8.33× faster |
| indices | 2 × 2 | 2,950.0 | 354.0 | 8.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 500.0 | 8.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,180.0 | 2,870.0 | 8.43× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,200.0 | 3,100.0 | 8.45× faster |
| Arguments: interp period | 8 elements | 11,510.0 | 1,350.0 | 8.53× faster |
| clip | 3 elements | 2,107.6 | 246.1 | 8.56× faster |
| random.uniform | 3 elements | 2,097.0 | 244.5 | 8.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,655.0 | 190.0 | 8.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,400.0 | 160.0 | 8.75× faster |
| mean | 1,024 elements | 3,503.0 | 398.0 | 8.80× faster |
| outer | 3 elements | 2,275.0 | 257.5 | 8.83× faster |
| Output reuse: all | 8 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,960.0 | 220.0 | 8.91× faster |
| zeros like | 3 elements | 1,120.1 | 125.6 | 8.92× faster |
| any | 3 elements | 2,185.0 | 245.0 | 8.92× faster |
| Output reuse: any | 8 × 3, float64 | 2,235.0 | 250.0 | 8.94× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,970.0 | 220.0 | 8.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,970.0 | 220.0 | 8.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 500.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,755.0 | 195.0 | 9.00× faster |
| unique: return index | 8 elements | 6,230.0 | 690.0 | 9.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,640.0 | 620.0 | 9.10× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,480.0 | 380.0 | 9.16× faster |
| diagflat | 32 elements | 5,118.5 | 556.5 | 9.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| linspace | 1,024 elements | 6,637.1 | 716.2 | 9.27× faster |
| ptp | 3 elements | 2,461.0 | 264.0 | 9.32× faster |
| hstack | 3 elements | 1,854.0 | 197.7 | 9.38× faster |
| interp.periodic | 3 elements | 11,966.5 | 1,270.5 | 9.42× faster |
| dot | 3 elements | 762.9 | 80.7 | 9.45× faster |
| amax | 3 elements | 1,339.4 | 139.7 | 9.59× faster |
| amin | 3 elements | 1,332.3 | 138.8 | 9.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 500.0 | 9.60× faster |
| linspace: dtype=int64 | 8 samples | 7,120.0 | 740.0 | 9.62× faster |
| tile | 1,024 elements | 3,586.0 | 371.0 | 9.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 3D vector dot product | pre-existing rows | 785.1 | 81.1 | 9.68× faster |
| 2D vector dot product | pre-existing rows | 784.3 | 80.9 | 9.69× faster |
| Output reuse: take | 512 × 3, float64 | 6,180.0 | 630.0 | 9.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,625.0 | 470.0 | 9.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,950.0 | 400.0 | 9.88× faster |
| tan | 1,024 elements | 6,191.0 | 623.1 | 9.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,600.0 | 10.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,640.0 | 560.0 | 10.07× faster |
| sum | 3 elements | 1,355.6 | 133.5 | 10.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,270.0 | 220.0 | 10.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,780.0 | 560.0 | 10.32× faster |
| cumprod | 3 elements | 1,508.5 | 145.9 | 10.34× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| Output reuse: all | 512 × 3, float64 | 9,735.0 | 935.0 | 10.41× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,190.0 | 210.0 | 10.43× faster |
| nansum | 3 elements, finite/NaN | 4,305.5 | 409.0 | 10.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,585.0 | 2,035.0 | 10.61× faster |
| linspace: dtype=float64 | 8 samples | 6,265.0 | 590.0 | 10.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,325.0 | 2,000.0 | 10.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,885.0 | 5,240.0 | 10.67× faster |
| diagflat | 3 elements | 4,693.0 | 440.0 | 10.67× faster |
| isposinf | 3 elements | 2,000.5 | 187.5 | 10.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,215.0 | 5,240.0 | 10.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,335.0 | 5,600.0 | 10.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,900.0 | 640.0 | 10.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,325.0 | 2,060.0 | 10.84× faster |
| unique: axis=0, return counts | 512 × 2 | 238,225.0 | 21,965.0 | 10.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,735.0 | 5,560.0 | 10.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,950.0 | 5,540.0 | 11.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,495.0 | 5,560.0 | 11.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,885.0 | 170.0 | 11.09× faster |
| arccos | 1,024 elements | 6,917.9 | 622.4 | 11.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,750.0 | 2,300.0 | 11.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,600.0 | 2,550.0 | 11.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,800.0 | 4,700.0 | 11.45× faster |
| unique: axis=0, return index | 512 × 2 | 247,785.0 | 21,605.0 | 11.47× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,600.0 | 400.0 | 11.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,680.0 | 230.0 | 11.65× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,400.0 | 4,700.0 | 11.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,290.0 | 5,095.0 | 11.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,450.0 | 290.0 | 11.90× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,640.0 | 390.0 | 11.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,455.0 | 22,870.0 | 12.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,700.0 | 4,970.0 | 12.01× faster |
| squared length | 3 elements | 848.3 | 70.1 | 12.10× faster |
| 2D vector squared length | pre-existing rows | 853.8 | 70.0 | 12.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,305.0 | 1,490.0 | 12.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,400.0 | 12.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,465.0 | 280.0 | 12.37× faster |
| linspace: dtype=bool | 8 samples | 6,720.0 | 540.0 | 12.44× faster |
| 3D vector squared length | pre-existing rows | 899.3 | 71.6 | 12.56× faster |
| mean | 3 elements | 2,866.0 | 228.0 | 12.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,400.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 7,820.0 | 610.0 | 12.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,850.0 | 1,000.0 | 12.85× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,330.0 | 570.0 | 12.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| linspace: retstep=True | 8 samples | 5,645.0 | 420.0 | 13.44× faster |
| linspace: endpoint=False | 8 samples | 5,115.0 | 380.0 | 13.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,665.0 | 270.0 | 13.57× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,115.0 | 5,510.0 | 13.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| all | 3 elements | 2,041.3 | 146.8 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| unravel index | 1,024 elements | 15,419.5 | 1,107.5 | 13.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 900.0 | 14.11× faster |
| tile | 3 elements | 2,970.5 | 210.0 | 14.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 1,100.0 | 14.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.0 | 1,000.0 | 14.25× faster |
| any | 1,024 elements | 3,561.5 | 245.5 | 14.51× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,500.0 | 4,200.0 | 14.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,200.0 | 14.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,810.0 | 190.0 | 14.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,750.0 | 1,200.0 | 14.79× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,040.0 | 4,000.0 | 15.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,715.0 | 3,910.0 | 15.53× faster |
| 3D vector distance | pre-existing rows | 2,195.2 | 139.0 | 15.79× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,575.0 | 3,830.0 | 15.82× faster |
| distance | 3 elements | 2,183.2 | 137.2 | 15.91× faster |
| linalg.norm | 3 elements | 1,470.1 | 92.3 | 15.93× faster |
| Output reuse: any | 512 × 3, float64 | 8,950.0 | 560.0 | 15.98× faster |
| 3D vector length (norm) | pre-existing rows | 1,523.9 | 94.8 | 16.07× faster |
| 2D vector distance | pre-existing rows | 2,211.0 | 136.9 | 16.15× faster |
| random.seed | seed value | 1,548.0 | 95.5 | 16.21× faster |
| 2D vector length (norm) | pre-existing rows | 1,501.6 | 92.6 | 16.22× faster |
| determinant | 3 × 3 | 2,977.8 | 183.5 | 16.23× faster |
| random.randint | 3 elements | 4,969.0 | 304.5 | 16.32× faster |
| roll | 1,024 elements | 9,494.0 | 581.0 | 16.34× faster |
| linalg.det | 3 × 3 | 2,986.6 | 182.6 | 16.36× faster |
| argwhere | 3 elements | 2,526.5 | 153.2 | 16.49× faster |
| squared distance | 3 elements | 1,430.5 | 86.2 | 16.60× faster |
| Output reuse: mean | 8 × 3, float64 | 4,650.0 | 280.0 | 16.61× faster |
| 3D vector squared distance | pre-existing rows | 1,476.0 | 87.8 | 16.81× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,225.0 | 1,020.0 | 16.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,720.0 | 220.0 | 16.91× faster |
| 2D vector squared distance | pre-existing rows | 1,459.4 | 85.9 | 16.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| unique | 1,024 elements | 14,342.0 | 826.7 | 17.35× faster |
| roll | 3 elements | 8,395.0 | 470.0 | 17.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| nanmax | 3 elements, finite/NaN | 2,966.5 | 155.5 | 19.08× faster |
| normalize | 3 elements | 2,432.7 | 127.3 | 19.11× faster |
| Output reuse: std | 8 × 3, float64 | 11,775.0 | 615.0 | 19.15× faster |
| nanmin | 3 elements, finite/NaN | 3,010.0 | 157.0 | 19.17× faster |
| Output reuse: var | 8 × 3, float64 | 11,400.0 | 590.0 | 19.32× faster |
| unique: return counts | 8 elements | 11,515.0 | 590.0 | 19.52× faster |
| 3D vector normalization | pre-existing rows | 2,544.1 | 128.7 | 19.77× faster |
| 2D vector normalization | pre-existing rows | 2,558.7 | 125.8 | 20.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.0 | 700.0 | 20.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,550.0 | 2,800.0 | 20.55× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,445.0 | 3,610.0 | 20.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,610.0 | 220.0 | 20.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 700.0 | 21.07× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,850.0 | 700.0 | 21.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.0 | 700.0 | 21.29× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,980.0 | 280.0 | 21.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,950.0 | 600.0 | 21.58× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,500.0 | 3,800.0 | 21.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,635.0 | 2,580.0 | 21.95× faster |
| linspace | 3 elements | 5,399.2 | 245.8 | 21.97× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,785.0 | 2,530.0 | 22.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,450.0 | 600.0 | 22.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,600.0 | 600.0 | 22.67× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,890.0 | 3,560.0 | 23.28× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,100.0 | 2,455.0 | 23.67× faster |
| Arguments: unique equal nan | 8 elements | 10,690.0 | 450.0 | 23.76× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,980.0 | 840.0 | 23.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 500.0 | 24.60× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,040.0 | 480.0 | 25.08× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,150.0 | 600.0 | 25.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 500.0 | 25.40× faster |
| Arguments: var correction | 8 × 3, float64 | 11,420.0 | 440.0 | 25.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.0 | 500.0 | 26.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,055.0 | 460.0 | 26.21× faster |
| Arguments: unique options | 8 elements | 20,530.0 | 780.0 | 26.32× faster |
| Array protocol: contains | 3 int64 elements | 1,857.6 | 70.3 | 26.42× faster |
| Arguments: std correction | 8 × 3, float64 | 11,970.0 | 440.0 | 27.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,535.0 | 420.0 | 27.46× faster |
| unique | 3 elements | 7,900.0 | 269.8 | 29.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,305.0 | 420.0 | 29.30× faster |
| std | 3 elements | 10,623.5 | 303.5 | 35.00× faster |
| isclose | 3 elements | 15,523.0 | 426.0 | 36.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,690.0 | 1,020.0 | 44.79× faster |
| unique: axis=0, return index | 8 × 2 | 35,180.0 | 655.0 | 53.71× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,330.0 | 920.0 | 57.97× faster |
| unique: axis=0, return counts | 8 × 2 | 41,785.0 | 680.0 | 61.45× faster |
| allclose | 3 elements | 17,620.0 | 260.5 | 67.64× faster |
| cross | 3 elements | 17,507.0 | 137.7 | 127.14× faster |
| 3D vector cross product | pre-existing rows | 18,168.0 | 136.6 | 133.00× faster |
| Array protocol: repr | 3 int64 elements | 22,319.0 | 109.7 | 203.45× faster |
| coplanar | 4 points | 24,395.0 | 70.5 | 346.03× faster |
| coplanar | 1,024 points | 1,565,852.0 | 2,131.0 | 734.80× faster |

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
