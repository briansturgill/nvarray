# nvarray full benchmark (amd64, windows)

**2026-12-16 07:03 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.40× faster** · Average nvarray vs NumPy: **5.46× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,560.0 | 6,995.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 94.0 | 96.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 95.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 94.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 52.6 | 52.6 | same speed |
| Array protocol: len | 1,024 int64 elements | 52.8 | 52.5 | 1.01× faster |
| Array method: tobytes | 3 elements | 101.8 | 98.8 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,900.0 | 19,305.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,315.0 | 9,970.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,020.0 | 12,335.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,172.0 | 5,832.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,640.0 | 26,030.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 250.9 | 233.5 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,840.0 | 25,720.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,320.0 | 8,560.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,780.0 | 7,075.0 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,745.0 | 8,820.0 | 1.10× faster |
| log2 | 1,024 elements | 8,729.5 | 7,894.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,485.0 | 77,103.5 | 1.11× faster |
| Array method: tolist | 3 elements | 138.5 | 124.5 | 1.11× faster |
| Output reuse: log | 512 × 3, float64 | 7,980.0 | 7,160.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,250.0 | 8,250.0 | 1.12× faster |
| arcsinh | 1,024 elements | 18,172.0 | 16,168.0 | 1.12× faster |
| log10 | 1,024 elements | 5,747.5 | 5,108.5 | 1.13× faster |
| sin out | 512 elements | 2,960.0 | 2,630.0 | 1.13× faster |
| log1p | 1,024 elements | 7,609.0 | 6,759.5 | 1.13× faster |
| arcsin | 1,024 elements | 6,596.5 | 5,834.0 | 1.13× faster |
| log | 1,024 elements | 5,460.5 | 4,811.5 | 1.13× faster |
| sinh | 1,024 elements | 8,411.0 | 7,399.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,780.0 | 7,680.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 337.8 | 294.5 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,950.5 | 64,366.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,746.5 | 57,532.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,203.0 | 14,702.5 | 1.17× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,525.0 | 10,640.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,681.2 | 2,256.8 | 1.19× faster |
| exp | 1,024 elements | 5,573.0 | 4,689.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,225.0 | 47,132.5 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.5 | 166.5 | 1.22× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,060.0 | 6,610.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 216.0 | 176.7 | 1.22× faster |
| Array method: transpose | 3 elements | 239.5 | 195.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,645.0 | 3,760.0 | 1.24× faster |
| arctan | 1,024 elements | 5,828.5 | 4,682.5 | 1.24× faster |
| Array method: transpose | 1,024 elements | 242.0 | 194.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,270.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,185.0 | 10,995.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 162.5 | 124.0 | 1.31× faster |
| Output reuse: sin | 512 × 3, float64 | 5,020.0 | 3,735.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,280.0 | 10,595.0 | 1.35× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,895.0 | 4,370.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 590.0 | 1.37× faster |
| Array method: reshape | 3 elements | 217.7 | 156.6 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 120.0 | 1.42× faster |
| maximum | 1,024 elements | 845.4 | 595.7 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,348.7 | 2,355.5 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 1,024 | 126.5 | 88.5 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 600.0 | 1.43× faster |
| divide | 1,024 elements | 1,008.9 | 703.2 | 1.43× faster |
| iterable | 3 elements | 124.5 | 86.5 | 1.44× faster |
| true divide | 1,024 elements | 1,013.2 | 703.9 | 1.44× faster |
| logical not | 1,024 elements | 1,206.9 | 837.6 | 1.44× faster |
| iterable | 1,024 elements | 124.0 | 86.0 | 1.44× faster |
| float64 | scalar 3 | 127.0 | 88.0 | 1.44× faster |
| isnan | 1,024 elements | 726.5 | 503.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 580.0 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 820.0 | 1.48× faster |
| pow | 3 elements | 471.8 | 317.8 | 1.48× faster |
| power | 3 elements | 473.2 | 315.1 | 1.50× faster |
| add | 3 elements | 421.8 | 278.7 | 1.51× faster |
| Output reuse: floor | 512 × 3, float64 | 895.0 | 590.0 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| minimum | 1,024 elements | 878.9 | 572.4 | 1.54× faster |
| sqrt | 1,024 elements | 1,163.5 | 753.9 | 1.54× faster |
| trunc | 1,024 elements | 741.5 | 480.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 831.0 | 532.9 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| multiply | 3 elements | 414.2 | 264.2 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,800.0 | 1.57× faster |
| subtract | 3 elements | 419.1 | 263.7 | 1.59× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,100.0 | 1.59× faster |
| Array method: ravel | 3 elements | 151.1 | 94.9 | 1.59× faster |
| isfinite | 1,024 elements | 655.5 | 410.5 | 1.60× faster |
| sqrt out | 512 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 149.8 | 93.2 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| mod | 3 elements | 450.3 | 277.3 | 1.62× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 863.7 | 529.5 | 1.63× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| ceil | 1,024 elements | 733.9 | 449.0 | 1.63× faster |
| floor | 1,024 elements | 721.2 | 439.5 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| remainder | 3 elements | 454.5 | 276.2 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 920.0 | 1.65× faster |
| integer divide | 1,024 elements, int64 | 2,622.3 | 1,585.3 | 1.65× faster |
| fmax | 1,024 elements | 866.0 | 521.5 | 1.66× faster |
| Arguments: empty like shape | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,150.0 | 13,250.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,500.0 | 14,000.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 13,600.0 | 1.68× faster |
| fmin | 1,024 elements | 897.0 | 531.0 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 1,034.5 | 611.6 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,350.0 | 13,200.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,880.0 | 1,695.0 | 1.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| fmin.different | 1,024 elements | 817.5 | 480.5 | 1.70× faster |
| zeros | 3 elements | 182.9 | 106.7 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 740.0 | 1.72× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,297.9 | 2,481.5 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,170.0 | 7,570.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| negative | 1,024 elements | 686.2 | 392.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| nvarray | 3 elements | 189.9 | 108.4 | 1.75× faster |
| empty | 3 elements | 187.9 | 107.2 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 1,080.8 | 609.9 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| trunc | 3 elements | 393.0 | 220.0 | 1.79× faster |
| 3D vector addition | pre-existing rows | 449.5 | 251.6 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,600.0 | 12,600.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| integer power | 1,024 elements, int64 | 2,208.1 | 1,222.8 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,120.0 | 620.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 3,700.0 | 1.81× faster |
| 2D vector addition | pre-existing rows | 450.3 | 248.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 3,300.0 | 1.82× faster |
| empty like | 3 elements | 331.0 | 182.0 | 1.82× faster |
| ndim | 1,024 elements | 200.5 | 110.0 | 1.82× faster |
| var | 1,024 elements | 11,311.5 | 6,200.0 | 1.82× faster |
| floor divide | 3 elements | 462.4 | 253.3 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 3,600.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,190.4 | 3,916.7 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 3,700.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 515.0 | 280.0 | 1.84× faster |
| divide | 3 elements | 409.7 | 222.3 | 1.84× faster |
| zeros | 1,024 elements | 325.1 | 176.3 | 1.84× faster |
| logical and | 1,024 elements | 1,552.5 | 841.4 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,600.0 | 1.85× faster |
| in-place power | 1,024 elements | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,730.0 | 7,435.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| fabs | 3 elements | 382.5 | 206.5 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| size | 3 elements | 241.0 | 129.5 | 1.86× faster |
| linalg.norm | 1,024 elements | 1,612.8 | 866.6 | 1.86× faster |
| interp.periodic | 1,024 elements | 51,353.0 | 27,585.0 | 1.86× faster |
| ndim | 3 elements | 199.5 | 107.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,112.2 | 596.4 | 1.86× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,060.0 | 2,705.0 | 1.87× faster |
| true divide | 3 elements | 416.2 | 222.4 | 1.87× faster |
| size | 1,024 elements | 241.5 | 129.0 | 1.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,140.0 | 14,490.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| absolute | 1,024 elements | 731.6 | 390.1 | 1.88× faster |
| isscalar | 3 elements | 618.0 | 328.0 | 1.88× faster |
| Array method: min | 1,024 elements | 919.9 | 487.7 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,697.6 | 1,426.9 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,500.0 | 11,900.0 | 1.89× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 660.0 | 1.89× faster |
| abs | 1,024 elements | 757.0 | 398.3 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,150.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,835.1 | 2,012.4 | 1.91× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,250.0 | 1.91× faster |
| fromiter | 3 elements | 671.0 | 351.5 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 458.3 | 239.9 | 1.91× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,090.0 | 570.0 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,950.0 | 5,200.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,250.0 | 11,600.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 5,200.0 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 390.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 452.8 | 235.1 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| less equal | 1,024 elements | 717.4 | 369.4 | 1.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,105.0 | 14,470.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 2,745.5 | 1,413.2 | 1.94× faster |
| Array method: max | 1,024 elements | 905.7 | 465.1 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| not equal | 1,024 elements | 721.3 | 369.2 | 1.95× faster |
| rint | 1,024 elements | 714.5 | 365.5 | 1.95× faster |
| arcsinh | 3 elements | 441.5 | 225.5 | 1.96× faster |
| signbit | 1,024 elements | 629.0 | 321.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,550.0 | 11,500.0 | 1.96× faster |
| sinh | 3 elements | 407.0 | 207.5 | 1.96× faster |
| mod | 1,024 elements | 14,878.0 | 7,574.8 | 1.96× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,320.0 | 670.0 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 370.0 | 1.97× faster |
| remainder | 1,024 elements | 14,909.0 | 7,556.3 | 1.97× faster |
| deg2rad | 3 elements | 381.8 | 192.9 | 1.98× faster |
| arcsin | 3 elements | 403.5 | 203.5 | 1.98× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,540.0 | 11,865.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 464.3 | 233.4 | 1.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,685.0 | 14,400.0 | 1.99× faster |
| empty | 1,024 elements | 233.3 | 116.8 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 3,350.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| logical xor | 3 elements | 420.6 | 210.1 | 2.00× faster |
| arctan | 3 elements | 388.5 | 194.0 | 2.00× faster |
| frombuffer.writable | 3 elements | 276.5 | 138.0 | 2.00× faster |
| integer add | 3 elements, int64 | 417.0 | 208.1 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 2,160.9 | 1,077.7 | 2.01× faster |
| rint | 3 elements | 402.0 | 200.0 | 2.01× faster |
| frombuffer.writable | 1,024 elements | 274.0 | 136.0 | 2.01× faster |
| isscalar | 1,024 elements | 650.0 | 322.5 | 2.02× faster |
| expm1 | 3 elements | 407.0 | 201.5 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 505.0 | 250.0 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 462.4 | 228.7 | 2.02× faster |
| log1p | 3 elements | 394.5 | 195.0 | 2.02× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 410.0 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,800.0 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,360.0 | 1,160.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,800.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 417.6 | 205.1 | 2.04× faster |
| var | 3 elements | 9,500.5 | 4,661.0 | 2.04× faster |
| nvarray | 1,024 elements | 332.9 | 163.2 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,720.0 | 840.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| subtract | 1,024 elements | 779.1 | 378.6 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,950.0 | 9,200.0 | 2.06× faster |
| less | 1,024 elements | 712.3 | 345.6 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| square | 3 elements | 427.5 | 207.0 | 2.07× faster |
| logical or | 3 elements | 422.0 | 204.3 | 2.07× faster |
| Array method: flatten | 3 elements | 275.5 | 133.3 | 2.07× faster |
| left shift | 3 elements | 420.7 | 203.2 | 2.07× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 955.0 | 460.0 | 2.08× faster |
| greater equal | 1,024 elements | 709.0 | 341.5 | 2.08× faster |
| power | 1,024 elements | 17,759.5 | 8,547.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 2,265.3 | 1,089.0 | 2.08× faster |
| right shift | 3 elements | 417.1 | 200.4 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,920.0 | 1,400.0 | 2.09× faster |
| Array method: copy | 3 elements | 275.7 | 132.0 | 2.09× faster |
| equal | 1,024 elements | 719.5 | 344.2 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| log2 | 3 elements | 420.5 | 200.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| greater | 1,024 elements | 724.9 | 344.3 | 2.11× faster |
| Arguments: transpose axes | 8 × 3, float64 | 495.0 | 235.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,560.0 | 6,434.3 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| pow | 1,024 elements | 18,036.0 | 8,540.4 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 5,969.1 | 2,823.2 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| exp | 3 elements | 411.5 | 194.5 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| normalize | 1,024 elements | 3,401.1 | 1,605.6 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,950.0 | 2,800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,300.0 | 8,600.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 700.0 | 2.13× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,520.0 | 2,590.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 225.0 | 2.13× faster |
| array | 3 elements | 399.7 | 187.3 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 436.2 | 204.3 | 2.14× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 220.0 | 2.14× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,850.0 | 1,800.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 415.4 | 193.7 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.0 | 2,900.0 | 2.16× faster |
| where(condition): 1d | 8 elements | 410.0 | 190.0 | 2.16× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,520.0 | 700.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 442.7 | 202.8 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| radians | 3 elements | 382.1 | 174.6 | 2.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,290.0 | 14,280.0 | 2.19× faster |
| argmax | 1,024 elements | 1,268.0 | 578.5 | 2.19× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| arctan2 | 3 elements | 458.9 | 209.2 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| isinf | 1,024 elements | 687.5 | 312.5 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 451.6 | 204.6 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,040.0 | 1,370.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,100.0 | 8,600.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,700.0 | 2.22× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| rad2deg | 3 elements | 382.5 | 172.1 | 2.22× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,890.0 | 850.0 | 2.22× faster |
| integer pow | 3 elements, int64 | 445.2 | 200.1 | 2.22× faster |
| signbit | 3 elements | 379.5 | 170.5 | 2.23× faster |
| degrees | 3 elements | 382.9 | 171.9 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 4,300.0 | 2.23× faster |
| matmul | 1,024 elements | 1,064.1 | 476.2 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 670.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 2,300.0 | 2.24× faster |
| log | 3 elements | 397.5 | 177.5 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,250.0 | 9,000.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 540.0 | 240.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 480.0 | 2.25× faster |
| integer less | 1,024 elements, int64 | 783.2 | 347.3 | 2.26× faster |
| bitwise and | 3 elements | 419.9 | 186.1 | 2.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,670.0 | 740.0 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 805.4 | 356.6 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,800.0 | 2.26× faster |
| bitwise xor | 3 elements | 420.2 | 185.8 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 436.1 | 192.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,900.0 | 11,400.0 | 2.27× faster |
| integer mod | 1,024 elements, int64 | 7,976.0 | 3,510.5 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 4,400.0 | 2.27× faster |
| frombuffer | 3 elements | 290.0 | 127.5 | 2.27× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| cumprod | 1,024 elements | 4,946.4 | 2,171.5 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 811.5 | 356.2 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,250.0 | 11,500.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 816.7 | 356.4 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| integer remainder | 1,024 elements, int64 | 8,004.0 | 3,487.3 | 2.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,100.0 | 3,529.0 | 2.30× faster |
| frombuffer | 1,024 elements | 287.0 | 125.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,500.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,000.0 | 2.30× faster |
| multiply | 1,024 elements | 784.9 | 341.2 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,600.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 860.0 | 2.30× faster |
| integer less | 3 elements, int64 | 401.7 | 174.3 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,450.0 | 11,000.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 444.6 | 192.1 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 950.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,500.0 | 2.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,600.0 | 5,000.0 | 2.32× faster |
| squeeze | 1 × 16 × 64 | 354.5 | 152.5 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 11,300.0 | 2.33× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 305.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,100.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| isfinite | 3 elements | 384.5 | 164.5 | 2.34× faster |
| Output reuse: amin | 512 × 3, float64 | 15,685.0 | 6,710.0 | 2.34× faster |
| logical or | 1,024 elements | 1,561.9 | 667.5 | 2.34× faster |
| hypot | 3 elements | 422.6 | 180.5 | 2.34× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 410.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,400.0 | 11,700.0 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 450.6 | 192.3 | 2.34× faster |
| integer not equal | 3 elements, int64 | 411.2 | 175.4 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 2,900.0 | 2.34× faster |
| integer greater | 3 elements, int64 | 425.2 | 181.3 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| bitwise or | 3 elements | 436.7 | 185.8 | 2.35× faster |
| Array method: astype | 3 elements | 372.4 | 158.4 | 2.35× faster |
| ceil | 3 elements | 392.7 | 166.9 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| isnan | 3 elements | 448.5 | 190.5 | 2.35× faster |
| log10 | 3 elements | 445.0 | 189.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,800.0 | 11,800.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,950.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 412.5 | 173.9 | 2.37× faster |
| logical and | 3 elements | 421.4 | 177.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| floor | 3 elements | 392.7 | 165.3 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 290.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,650.0 | 11,200.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 428.9 | 180.1 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.0 | 8,200.0 | 2.38× faster |
| square | 1,024 elements | 729.0 | 305.5 | 2.39× faster |
| dot | 1,024 elements | 872.6 | 365.3 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| not equal | 3 elements | 432.9 | 180.5 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: amax | 512 × 3, float64 | 16,080.0 | 6,700.0 | 2.40× faster |
| floor divide | 1,024 elements | 14,850.0 | 6,171.6 | 2.41× faster |
| copysign | 3 elements | 427.5 | 177.5 | 2.41× faster |
| greater equal | 3 elements | 438.1 | 181.9 | 2.41× faster |
| round.decimals | 3 elements | 2,467.0 | 1,023.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: greater | 512 × 3, float64 | 990.0 | 410.0 | 2.41× faster |
| operator.divmod | 3 elements | 1,110.0 | 459.5 | 2.42× faster |
| integer less equal | 3 elements, int64 | 428.9 | 177.4 | 2.42× faster |
| equal | 3 elements | 434.7 | 179.4 | 2.42× faster |
| column stack | 1,024 elements | 3,574.0 | 1,474.0 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| bincount | 3 elements | 501.5 | 205.5 | 2.44× faster |
| less | 3 elements | 436.6 | 178.9 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 900.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| less equal | 3 elements | 437.5 | 178.8 | 2.45× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,450.0 | 1,000.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 475.8 | 194.1 | 2.45× faster |
| sign | 3 elements | 396.7 | 161.8 | 2.45× faster |
| integer divmod | 3 elements, int64 | 1,032.7 | 420.2 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,950.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 650.0 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 650.0 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 463.4 | 188.2 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,600.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| Array method: astype | 1,024 elements | 1,002.2 | 405.7 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| greater | 3 elements | 448.3 | 180.5 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,850.0 | 2.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,960.0 | 1,190.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| isinf | 3 elements | 444.5 | 177.5 | 2.50× faster |
| integer equal | 1,024 elements, int64 | 741.7 | 295.4 | 2.51× faster |
| reshape | 1,024 elements | 707.0 | 281.5 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| integer negative | 1,024 elements, int64 | 718.8 | 283.8 | 2.53× faster |
| operator.left shift | 3 elements | 483.1 | 190.4 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,950.0 | 7,450.0 | 2.54× faster |
| maximum | 3 elements | 436.3 | 171.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,840.0 | 720.0 | 2.56× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 420.5 | 164.5 | 2.56× faster |
| Output reuse: sign | 512 × 3, float64 | 1,510.0 | 590.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| nonzero | 3 elements | 575.5 | 224.5 | 2.56× faster |
| arccos | 3 elements | 397.6 | 155.0 | 2.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 405.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 4,400.0 | 2.57× faster |
| tan | 3 elements | 393.8 | 153.2 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| integer not equal | 1,024 elements, int64 | 770.8 | 299.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,000.0 | 10,100.0 | 2.57× faster |
| minimum | 3 elements | 444.4 | 172.5 | 2.58× faster |
| concatenate | 3 elements | 764.5 | 296.5 | 2.58× faster |
| operator.right shift | 3 elements | 454.1 | 176.1 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| Array method: copy | 1,024 elements | 516.9 | 199.7 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,950.0 | 10,400.0 | 2.59× faster |
| transpose | 16 × 64 | 411.5 | 158.5 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,870.0 | 1,490.0 | 2.60× faster |
| concatenate | 1,024 elements | 1,278.5 | 492.0 | 2.60× faster |
| logical not | 3 elements | 390.2 | 150.1 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 400.0 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| nanmax | 1,024 elements, finite/NaN | 3,303.5 | 1,262.5 | 2.62× faster |
| copy | 3 elements | 548.0 | 209.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,700.0 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 1,350.0 | 2.63× faster |
| sin | 3 elements | 386.4 | 146.9 | 2.63× faster |
| integer operator.less | 1,024 elements, int64 | 874.0 | 332.0 | 2.63× faster |
| fmin | 3 elements | 455.5 | 173.0 | 2.63× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 370.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,350.0 | 8,100.0 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 550.0 | 2.64× faster |
| operator.matmul | 1,024 elements | 1,038.0 | 393.5 | 2.64× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 6,580.0 | 2,490.0 | 2.64× faster |
| around.decimals | 3 elements | 2,669.0 | 1,010.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| operator.floordiv | 3 elements | 476.7 | 180.3 | 2.64× faster |
| transpose | 1 × 3 | 424.5 | 160.5 | 2.64× faster |
| cos | 3 elements | 388.8 | 147.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| squared length | 1,024 elements | 921.3 | 347.4 | 2.65× faster |
| fmax | 3 elements | 444.5 | 167.5 | 2.65× faster |
| shape | 1,024 elements | 218.0 | 82.0 | 2.66× faster |
| Array method: flatten | 1,024 elements | 533.3 | 200.3 | 2.66× faster |
| Arguments: searchsorted right | 512 elements | 1,145.0 | 430.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 384.8 | 144.5 | 2.66× faster |
| integer operator.subtract | 3 elements, int64 | 473.8 | 177.8 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.negative | 1,024 elements, int64 | 716.4 | 268.3 | 2.67× faster |
| logical xor | 1,024 elements | 2,120.4 | 794.0 | 2.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,405.0 | 900.0 | 2.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 898.7 | 336.2 | 2.67× faster |
| interp.unordered | 1,024 elements | 37,874.5 | 14,168.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,400.0 | 10,250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.0 | 10,200.0 | 2.68× faster |
| atleast 1d | 1,024 elements | 302.5 | 113.0 | 2.68× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,660.0 | 620.0 | 2.68× faster |
| positive | 3 elements | 387.2 | 144.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 394.0 | 147.0 | 2.68× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 902.0 | 336.1 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| shape | 3 elements | 219.0 | 81.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,900.0 | 6,650.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,300.0 | 7,900.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,700.0 | 7,300.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,350.0 | 500.0 | 2.70× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,675.0 | 990.0 | 2.70× faster |
| Arguments: interp period | 512 elements | 21,060.0 | 7,790.0 | 2.70× faster |
| atleast 1d | 3 elements | 301.5 | 111.5 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 4,400.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| bitwise not | 3 elements | 397.6 | 146.9 | 2.71× faster |
| unravel index | 3 elements | 889.5 | 328.5 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 479.0 | 176.6 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| bitwise invert | 3 elements | 399.3 | 146.9 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,600.0 | 2.72× faster |
| integer minimum | 3 elements, int64 | 426.3 | 156.8 | 2.72× faster |
| diagonal | 1 × 3 | 682.5 | 251.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| inner | 1,024 elements | 1,072.0 | 393.0 | 2.73× faster |
| result type | 3 elements | 216.6 | 79.4 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 1,300.0 | 2.73× faster |
| reshape | 3 elements | 716.0 | 262.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 950.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 7,450.0 | 2.74× faster |
| result type | 1,024 elements | 216.5 | 79.0 | 2.74× faster |
| nanmin | 1,024 elements, finite/NaN | 3,262.0 | 1,188.5 | 2.74× faster |
| integer absolute | 3 elements, int64 | 381.6 | 139.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,550.0 | 9,300.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| integer abs | 3 elements, int64 | 382.8 | 139.1 | 2.75× faster |
| count nonzero | 3 elements | 307.5 | 111.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,650.0 | 9,650.0 | 2.76× faster |
| invert | 3 elements | 399.9 | 144.7 | 2.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 478.8 | 173.1 | 2.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 933.5 | 337.3 | 2.77× faster |
| diagonal | 32 × 32 | 746.0 | 269.5 | 2.77× faster |
| integer maximum | 3 elements, int64 | 431.0 | 155.7 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,600.0 | 9,600.0 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,400.0 | 7,000.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| integer operator.power | 3 elements, int64 | 473.8 | 170.3 | 2.78× faster |
| integer operator.bitwise and | 3 elements, int64 | 477.3 | 171.2 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| abs | 3 elements | 402.5 | 143.1 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.0 | 9,300.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,600.0 | 6,550.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| operator.xor | 3 elements | 465.9 | 163.1 | 2.86× faster |
| bitwise not | 1,024 elements | 1,044.8 | 365.1 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 837.1 | 291.6 | 2.87× faster |
| invert | 1,024 elements | 1,049.4 | 365.3 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.0 | 400.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,200.0 | 2.88× faster |
| bitwise invert | 1,024 elements | 1,050.0 | 364.9 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,875.0 | 1,690.0 | 2.88× faster |
| atleast 2d | 1,024 elements | 609.0 | 211.0 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 471.8 | 163.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| empty like | 1,024 elements | 504.5 | 174.0 | 2.90× faster |
| sqrt | 3 elements | 384.5 | 132.5 | 2.90× faster |
| add | 1,024 elements | 792.7 | 272.5 | 2.91× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,560.0 | 880.0 | 2.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,750.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 473.9 | 162.1 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| absolute | 3 elements | 405.6 | 138.2 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| Array method: prod | 3 elements | 667.0 | 226.0 | 2.95× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,310.0 | 1,460.0 | 2.95× faster |
| linspace: dtype=float64 | 512 samples | 7,175.0 | 2,430.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,590.0 | 2,230.0 | 2.96× faster |
| atleast 2d | 3 elements | 599.0 | 202.5 | 2.96× faster |
| integer operator.less | 3 elements, int64 | 478.4 | 161.7 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,250.0 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 394.2 | 132.5 | 2.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,010.0 | 1,010.0 | 2.98× faster |
| integer subtract | 1,024 elements, int64 | 1,133.5 | 380.3 | 2.98× faster |
| integer operator.less equal | 3 elements, int64 | 482.6 | 161.9 | 2.98× faster |
| random.rand | 1,024 elements | 6,729.0 | 2,257.0 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,396.1 | 467.3 | 2.99× faster |
| 2D vector absolute value | pre-existing rows | 392.6 | 131.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| argmin | 1,024 elements | 1,266.0 | 422.0 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,361.0 | 785.4 | 3.01× faster |
| integer operator.greater equal | 3 elements, int64 | 489.0 | 162.4 | 3.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 700.0 | 3.01× faster |
| integer operator.greater | 3 elements, int64 | 491.0 | 162.8 | 3.02× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 360.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,500.0 | 3.03× faster |
| integer operator.equal | 1,024 elements, int64 | 877.3 | 288.5 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| operator.divmod | 1,024 elements | 9,272.0 | 3,038.7 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| negative | 3 elements | 401.9 | 131.6 | 3.05× faster |
| frombuffer.offset | 3 elements | 600.5 | 196.5 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,455.0 | 800.0 | 3.07× faster |
| array equal | 3 elements | 1,414.5 | 459.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| integer power | 3 elements, int64 | 524.5 | 169.9 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| squared distance | 1,024 elements | 2,088.1 | 674.7 | 3.09× faster |
| Output reuse: invert | 512 × 3, int64 | 1,270.0 | 410.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 410.1 | 132.0 | 3.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,084.0 | 348.8 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| bitwise or | 1,024 elements | 1,047.6 | 336.6 | 3.11× faster |
| fmin.different | 3 elements | 417.5 | 134.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: index range | 512 × 3, float64 | 29,540.0 | 9,475.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| where | 1,024 elements | 2,095.5 | 670.1 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,950.0 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 417.0 | 133.1 | 3.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,850.0 | 3.14× faster |
| round.decimals | 1,024 elements | 3,803.0 | 1,212.5 | 3.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 601.5 | 191.0 | 3.15× faster |
| flip | 1,024 elements | 480.0 | 152.0 | 3.16× faster |
| 2D vector unary plus | pre-existing rows | 406.5 | 128.7 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 406.6 | 128.5 | 3.16× faster |
| flip | 3 elements | 490.5 | 155.0 | 3.16× faster |
| sort | 3 elements, non-monotonic | 934.0 | 295.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,610.0 | 1,140.0 | 3.17× faster |
| indices | 32 × 32 | 4,070.5 | 1,285.0 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,025.0 | 950.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,455.0 | 770.0 | 3.19× faster |
| take | 1,024 elements | 4,367.5 | 1,367.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 215.0 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,660.0 | 1,140.0 | 3.21× faster |
| vstack | 1,024 elements | 3,172.5 | 988.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,150.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,600.0 | 3.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| around.decimals | 1,024 elements | 3,914.0 | 1,213.5 | 3.23× faster |
| bool | scalar 3 | 271.5 | 84.0 | 3.23× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,950.0 | 3.23× faster |
| integer divmod | 1,024 elements, int64 | 8,818.4 | 2,725.9 | 3.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| linspace: retstep=True | 512 samples | 6,545.0 | 2,020.0 | 3.24× faster |
| bitwise xor | 1,024 elements | 1,091.5 | 336.6 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| integer operator.invert | 3 elements, int64 | 426.8 | 131.3 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,833.5 | 560.5 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| divmod | 1,024 elements | 14,262.0 | 4,356.9 | 3.27× faster |
| copy | 1,024 elements | 854.5 | 260.5 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,600.0 | 3.28× faster |
| bool | scalar 1,024 | 271.0 | 82.5 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| bitwise and | 1,024 elements | 1,112.6 | 338.4 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 650.0 | 3.31× faster |
| array equiv | 3 elements | 1,807.0 | 546.0 | 3.31× faster |
| linspace: dtype=bool | 512 samples | 8,245.0 | 2,490.0 | 3.31× faster |
| isclose | 1,024 elements | 19,153.5 | 5,784.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,600.0 | 3.31× faster |
| bincount | 1,024 elements | 1,534.5 | 461.5 | 3.33× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,600.0 | 3.33× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,300.0 | 4,900.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 1,440.0 | 432.0 | 3.33× faster |
| arange | 3 elements | 464.8 | 139.3 | 3.34× faster |
| Array method: min | 3 elements | 680.5 | 203.1 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| linspace: dtype=int64 | 512 samples | 8,820.0 | 2,620.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,550.0 | 460.0 | 3.37× faster |
| integer operator.absolute | 3 elements, int64 | 416.7 | 123.4 | 3.38× faster |
| unique: return counts | 512 elements | 14,325.0 | 4,240.0 | 3.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,670.0 | 790.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Array method: max | 3 elements | 691.6 | 203.1 | 3.41× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,225.2 | 359.8 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,280.0 | 1,550.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| squeeze | 1 × 3 | 371.0 | 108.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,409.5 | 701.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 965.5 | 280.8 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,190.0 | 2,960.0 | 3.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,135.0 | 1,200.0 | 3.45× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,823.0 | 9,516.1 | 3.45× faster |
| count nonzero | 1,024 elements | 1,005.5 | 291.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 4,100.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| eye | 32 × 32 | 1,647.0 | 476.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| vecdot | 1,024 elements | 958.0 | 276.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,400.0 | 3.48× faster |
| Arguments: fromiter count | 512 Python integers | 9,020.0 | 2,590.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,954.8 | 2,281.5 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 4,100.0 | 3.49× faster |
| integer multiply | 1,024 elements, int64 | 1,126.2 | 322.5 | 3.49× faster |
| array equal | 1,024 elements | 2,094.5 | 599.5 | 3.49× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,133.9 | 324.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,610.0 | 460.0 | 3.50× faster |
| Array method: all | 1,024 elements | 2,667.5 | 759.9 | 3.51× faster |
| Array method: sum | 1,024 elements | 967.8 | 275.6 | 3.51× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 430.0 | 3.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,950.0 | 840.0 | 3.51× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.0 | 102.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,050.0 | 4,000.0 | 3.51× faster |
| fliplr | 3 elements | 418.0 | 119.0 | 3.51× faster |
| column stack | 3 elements | 2,298.0 | 654.0 | 3.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,480.0 | 420.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| fliplr | 1,024 elements | 406.0 | 115.0 | 3.53× faster |
| clip | 1,024 elements | 2,818.1 | 797.5 | 3.53× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 280.0 | 3.54× faster |
| array equiv | 1,024 elements | 2,509.0 | 709.5 | 3.54× faster |
| random.rand | 3 elements | 596.0 | 168.5 | 3.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| Arguments: take clip | 8 × 3, float64 | 1,260.0 | 355.0 | 3.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 380.0 | 3.55× faster |
| operator.xor | 1,024 elements | 1,174.6 | 330.4 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| 3D vector negation | pre-existing rows | 416.7 | 117.1 | 3.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,030.0 | 570.0 | 3.56× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,570.0 | 440.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 7,914.1 | 2,212.4 | 3.58× faster |
| flatnonzero | 3 elements | 1,060.0 | 295.5 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| divmod | 3 elements | 1,149.4 | 320.2 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| integer add | 1,024 elements, int64 | 1,137.6 | 316.0 | 3.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,600.0 | 3.61× faster |
| sign | 1,024 elements | 1,560.3 | 431.6 | 3.62× faster |
| ix  | 1,024 elements | 2,205.8 | 610.0 | 3.62× faster |
| Array protocol: iter | 1,024 int64 elements | 33,087.0 | 9,148.1 | 3.62× faster |
| 2D vector negation | pre-existing rows | 420.2 | 116.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 962.6 | 265.1 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,800.0 | 3.63× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,275.0 | 350.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| random.uniform | 1,024 elements | 9,164.5 | 2,505.5 | 3.66× faster |
| cumsum | 1,024 elements | 4,327.0 | 1,181.0 | 3.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| trace | 32 × 32 | 1,176.5 | 320.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,500.0 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,027.7 | 279.6 | 3.68× faster |
| ptp | 1,024 elements | 2,997.5 | 815.5 | 3.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,041.6 | 283.1 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,100.0 | 3.68× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| moveaxis | 1 × 3 | 2,408.0 | 652.5 | 3.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 970.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 970.2 | 262.8 | 3.69× faster |
| diag | 32 elements | 1,677.0 | 453.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,006.7 | 271.4 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 210.0 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 5,470.0 | 1,470.0 | 3.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,340.0 | 360.0 | 3.72× faster |
| Arguments: index range | 8 × 3, float64 | 2,650.0 | 710.0 | 3.73× faster |
| diag | 3 elements | 1,284.0 | 344.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,500.0 | 3.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,205.8 | 322.9 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 999.5 | 267.5 | 3.74× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,078.9 | 287.7 | 3.75× faster |
| Output reuse: sum | 512 × 3, float64 | 7,390.0 | 1,970.0 | 3.75× faster |
| vstack | 3 elements | 2,484.5 | 661.5 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 340.0 | 3.76× faster |
| allclose | 1,024 elements | 21,237.0 | 5,629.5 | 3.77× faster |
| Output reuse: round | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 991.3 | 262.2 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,037.6 | 273.6 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,700.0 | 3.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,410.0 | 3,530.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| ix  | 3 elements | 2,179.4 | 572.9 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,014.3 | 266.5 | 3.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 940.0 | 3.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| Array method: any | 3 elements | 1,335.5 | 348.5 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| isneginf | 1,024 elements | 2,388.0 | 619.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,515.0 | 1,170.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,026.2 | 265.9 | 3.86× faster |
| unique: return index | 512 elements | 16,635.0 | 4,310.0 | 3.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 695.0 | 180.0 | 3.86× faster |
| eye | 2 × 2 | 1,423.0 | 368.5 | 3.86× faster |
| amin | 1,024 elements | 1,633.8 | 422.7 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,685.0 | 950.0 | 3.88× faster |
| intp | scalar 3 | 322.0 | 83.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 430.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| outer | 1,024 elements | 17,287.5 | 4,434.5 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,017.4 | 260.9 | 3.90× faster |
| arange | 1,024 elements | 811.0 | 207.7 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,028.8 | 263.0 | 3.91× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,196.7 | 305.8 | 3.91× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 350.0 | 3.91× faster |
| Output reuse: greater | 8 × 3, float64 | 745.0 | 190.0 | 3.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| positive | 1,024 elements | 829.8 | 211.1 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,046.1 | 265.4 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| int64 | scalar 3 | 319.5 | 81.0 | 3.94× faster |
| int64 | scalar 1,024 | 319.5 | 81.0 | 3.94× faster |
| determinant | 32 × 32 | 10,838.0 | 2,746.6 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,900.0 | 3.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,000.0 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 620.6 | 156.9 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 290.0 | 3.97× faster |
| linalg.det | 32 × 32 | 11,089.0 | 2,795.5 | 3.97× faster |
| intp | scalar 1,024 | 331.5 | 83.5 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,750.0 | 1,700.0 | 3.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,700.0 | 680.0 | 3.97× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.0 | 1,110.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,800.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 866.1 | 215.0 | 4.03× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,755.0 | 1,180.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 3,500.0 | 4.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,500.0 | 4.06× faster |
| distance | 1,024 elements | 3,018.2 | 743.7 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,200.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,200.0 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,102.6 | 271.3 | 4.06× faster |
| take | 3 elements | 1,035.5 | 254.0 | 4.08× faster |
| integer operator.add | 1,024 elements, int64 | 1,257.3 | 308.1 | 4.08× faster |
| amax | 1,024 elements | 1,626.8 | 398.6 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 761.3 | 185.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| fromiter | 1,024 elements | 18,326.0 | 4,447.5 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| stack | 1,024 elements | 3,341.7 | 807.4 | 4.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 570.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| diff | 3 elements | 2,154.5 | 520.0 | 4.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 3,200.0 | 4.16× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 190.0 | 4.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 3,400.0 | 4.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,025.0 | 1,680.0 | 4.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 500.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| identity | 2 × 2 | 1,698.5 | 404.0 | 4.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 3,400.0 | 4.21× faster |
| identity | 32 × 32 | 2,171.5 | 515.5 | 4.21× faster |
| 3D vector addition | existing row, tuple as right operand | 796.0 | 188.9 | 4.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,175.0 | 750.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as left operand | 758.7 | 178.0 | 4.26× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| ravel multi index | 3 elements | 1,092.0 | 256.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 758.6 | 177.8 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,580.0 | 370.0 | 4.27× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,080.0 | 720.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| cross | 1,024 × 3 | 27,062.0 | 6,302.4 | 4.29× faster |
| rollaxis | 1 × 3 | 778.5 | 181.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 792.5 | 184.1 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 764.9 | 177.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: take clip | 512 × 3, float64 | 6,765.0 | 1,560.0 | 4.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 761.8 | 175.4 | 4.34× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,915.0 | 440.0 | 4.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,355.0 | 770.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,735.0 | 1,085.0 | 4.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,115.0 | 1,625.0 | 4.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,410.0 | 550.0 | 4.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| trace | 1 × 3 | 1,253.5 | 285.5 | 4.39× faster |
| rollaxis | 16 × 64 | 776.0 | 176.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| isposinf | 1,024 elements | 3,025.0 | 687.5 | 4.40× faster |
| expand dims | 3 elements | 1,457.0 | 331.0 | 4.40× faster |
| prod | 1,024 elements | 2,570.5 | 583.5 | 4.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 2,950.0 | 4.41× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| diff | 1,024 elements | 2,893.0 | 655.5 | 4.41× faster |
| 2D vector addition | existing row, tuple as left operand | 776.5 | 175.9 | 4.41× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 793.5 | 179.6 | 4.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 430.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 802.2 | 181.1 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 757.3 | 170.9 | 4.43× faster |
| broadcast arrays | 3 elements | 1,458.5 | 329.0 | 4.43× faster |
| around | 1,024 elements | 1,501.0 | 338.5 | 4.43× faster |
| integer positive | 1,024 elements, int64 | 946.0 | 213.1 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,890.0 | 1,550.0 | 4.45× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,690.0 | 380.0 | 4.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,000.0 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 807.4 | 181.3 | 4.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 3,500.0 | 4.46× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,455.0 | 2,120.0 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 755.7 | 169.3 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 789.5 | 176.6 | 4.47× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,570.0 | 350.0 | 4.49× faster |
| 3D vector addition | existing row, tuple as left operand | 805.9 | 179.1 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,050.0 | 900.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,502.5 | 333.0 | 4.51× faster |
| searchsorted | 1,024 elements | 14,872.0 | 3,290.0 | 4.52× faster |
| Output reuse: stack | 8 × 3, float64 | 3,030.0 | 670.0 | 4.52× faster |
| meshgrid | two 32-element vectors | 13,633.5 | 3,001.0 | 4.54× faster |
| full | 3 elements | 893.0 | 196.5 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| integer divide | 3 elements, int64 | 981.7 | 215.8 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 180.0 | 4.56× faster |
| rad2deg | 1,024 elements | 2,044.3 | 447.9 | 4.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,690.0 | 370.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 3,500.0 | 4.57× faster |
| degrees | 1,024 elements | 2,055.2 | 449.2 | 4.58× faster |
| interp | 3 elements | 1,000.0 | 218.5 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,450.0 | 4,900.0 | 4.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,795.0 | 610.0 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 793.8 | 173.1 | 4.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,600.0 | 4.59× faster |
| round | 1,024 elements | 1,578.9 | 343.8 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| copysign | 1,024 elements | 2,829.0 | 614.5 | 4.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 3,300.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 1,300.0 | 4.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,745.0 | 2,110.0 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 5,100.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,650.0 | 5,100.0 | 4.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,795.0 | 1,680.0 | 4.64× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,950.0 | 2,140.0 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,250.0 | 5,000.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,600.0 | 4.65× faster |
| full like | 3 elements | 1,192.0 | 256.0 | 4.66× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,910.0 | 410.0 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,700.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,050.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,400.0 | 4.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,600.0 | 2,900.0 | 4.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,120.0 | 450.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,750.0 | 4,400.0 | 4.72× faster |
| interp.unordered | 3 elements | 1,016.5 | 215.5 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,250.0 | 4,500.0 | 4.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.0 | 3,300.0 | 4.73× faster |
| integer true divide | 3 elements, int64 | 1,045.8 | 220.8 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,500.0 | 4.76× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,400.0 | 4.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 2,700.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| integer operator.positive | 1,024 elements, int64 | 949.3 | 198.2 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 1,250.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| all | 1,024 elements | 3,398.7 | 702.7 | 4.84× faster |
| vecdot | 3 elements | 856.5 | 176.5 | 4.85× faster |
| broadcast shapes | 3 elements | 1,302.5 | 268.0 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,600.0 | 740.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,175.0 | 650.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,000.0 | 4,700.0 | 4.89× faster |
| broadcast shapes | 1,024 elements | 1,346.0 | 274.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,215.0 | 1,670.0 | 4.92× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,835.0 | 2,190.0 | 4.95× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,580.0 | 4,335.0 | 4.98× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,290.0 | 460.0 | 4.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,400.0 | 4,700.0 | 4.98× faster |
| broadcast to | 3 elements | 2,318.5 | 465.5 | 4.98× faster |
| stack | 3 elements | 2,614.3 | 524.1 | 4.99× faster |
| right shift | 1,024 elements | 1,941.8 | 389.1 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,050.0 | 210.0 | 5.00× faster |
| broadcast to | 1,024 elements | 2,317.5 | 463.5 | 5.00× faster |
| nonzero | 1,024 elements | 4,564.5 | 911.5 | 5.01× faster |
| flatnonzero | 1,024 elements | 4,925.5 | 983.0 | 5.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,300.0 | 5.01× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.0 | 680.0 | 5.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,660.0 | 330.0 | 5.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 4,600.0 | 5.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,100.0 | 2,200.0 | 5.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,200.0 | 5.05× faster |
| full like | 1,024 elements | 1,532.5 | 303.5 | 5.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,550.0 | 900.0 | 5.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 4,250.0 | 5.07× faster |
| Arguments: unique equal nan | 512 elements | 14,665.0 | 2,890.0 | 5.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,200.0 | 5.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,100.0 | 5.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| full | 1,024 elements | 1,235.5 | 242.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,200.0 | 5.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,200.0 | 5.12× faster |
| matmul | 3 elements | 944.7 | 184.5 | 5.12× faster |
| Output reuse: std | 512 × 3, float64 | 30,380.0 | 5,915.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,150.0 | 4,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| where | 3 elements | 919.8 | 178.4 | 5.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 950.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 520.0 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,760.0 | 1,500.0 | 5.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,550.0 | 4,550.0 | 5.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,400.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: var | 512 × 3, float64 | 29,155.0 | 5,565.0 | 5.24× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,400.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,680.0 | 320.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,250.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| hstack | 1,024 elements | 2,503.4 | 471.6 | 5.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,800.0 | 5.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,680.0 | 5,760.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,520.0 | 660.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,950.0 | 2,800.0 | 5.34× faster |
| Arguments: std correction | 512 × 3, float64 | 30,080.0 | 5,625.0 | 5.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,530.0 | 660.0 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 33,335.5 | 6,221.6 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,250.0 | 5.36× faster |
| integer operator.true divide | 3 elements, int64 | 1,038.9 | 193.5 | 5.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,340.0 | 805.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: var correction | 512 × 3, float64 | 28,860.0 | 5,340.0 | 5.40× faster |
| hypot | 1,024 elements | 5,358.0 | 990.4 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 2,800.0 | 5.43× faster |
| fabs | 1,024 elements | 2,431.0 | 447.5 | 5.43× faster |
| argmin | 3 elements | 1,021.5 | 188.0 | 5.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,230.0 | 410.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,000.0 | 5.45× faster |
| Output reuse: mean | 512 × 3, float64 | 10,610.0 | 1,940.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 1,700.0 | 5.47× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,440.0 | 5,380.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 908.4 | 165.9 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| interp | 1,024 elements | 7,713.5 | 1,390.0 | 5.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| Array method: mean | 1,024 elements | 2,708.0 | 487.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,525.0 | 810.0 | 5.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,760.0 | 5,500.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,780.0 | 5,670.0 | 5.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,800.0 | 5.61× faster |
| Output reuse: stack | 512 × 3, float64 | 7,975.0 | 1,420.0 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,143.5 | 203.5 | 5.62× faster |
| 2D vector cross product | pre-existing rows | 466.5 | 83.0 | 5.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,750.0 | 5.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.0 | 1,000.0 | 5.65× faster |
| searchsorted | 3 elements | 1,068.5 | 189.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| argmax | 3 elements | 996.5 | 175.5 | 5.68× faster |
| random.randint | 1,024 elements | 11,891.0 | 2,091.0 | 5.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,920.0 | 510.0 | 5.73× faster |
| meshgrid | two 3-element vectors | 12,072.0 | 2,099.5 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,600.0 | 5.75× faster |
| repeat | 3 elements | 1,102.0 | 191.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,300.0 | 1,600.0 | 5.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,910.0 | 500.0 | 5.82× faster |
| left shift | 1,024 elements | 1,618.2 | 276.3 | 5.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,815.0 | 2,180.0 | 5.88× faster |
| sum | 1,024 elements | 1,720.9 | 292.7 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Array method: sum | 3 elements | 648.7 | 110.0 | 5.90× faster |
| array | 1,024 elements | 35,771.5 | 6,050.9 | 5.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| Output reuse: prod | 512 × 3, float64 | 6,620.0 | 1,115.0 | 5.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,229.5 | 3,394.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,445.0 | 740.0 | 6.01× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,600.0 | 6.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,760.0 | 620.0 | 6.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.0 | 740.0 | 6.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,700.0 | 6.07× faster |
| operator.right shift | 1,024 elements | 2,001.3 | 328.7 | 6.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,915.0 | 3,260.0 | 6.11× faster |
| zeros like: dtype=bool | 8 elements | 1,225.0 | 200.0 | 6.13× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Output reuse: amin | 8 × 3, float64 | 2,160.0 | 350.0 | 6.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,563.5 | 3,966.5 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,550.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 200.0 | 6.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,800.0 | 1,095.0 | 6.21× faster |
| ravel multi index | 1,024 elements | 5,987.0 | 963.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,350.0 | 1,500.0 | 6.23× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 210.0 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,375.0 | 12,200.0 | 6.26× faster |
| array split | 1,024 elements | 7,037.0 | 1,124.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.0 | 340.0 | 6.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,900.0 | 6.31× faster |
| split | 1,024 elements | 7,785.5 | 1,229.0 | 6.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| around | 3 elements | 1,093.5 | 172.0 | 6.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,260.0 | 980.0 | 6.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,900.0 | 6.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,700.0 | 6.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,740.0 | 1,200.0 | 6.45× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,540.0 | 2,870.0 | 6.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,995.0 | 11,415.0 | 6.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,100.0 | 6.48× faster |
| radians | 1,024 elements | 2,046.4 | 315.3 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,500.0 | 3,000.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| deg2rad | 1,024 elements | 2,039.9 | 313.7 | 6.50× faster |
| array split | 3 elements | 6,108.5 | 937.0 | 6.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,185.0 | 9,985.0 | 6.53× faster |
| split | 3 elements | 6,875.0 | 1,049.0 | 6.55× faster |
| std | 1,024 elements | 12,243.0 | 1,867.0 | 6.56× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,680.0 | 1,170.0 | 6.56× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 850.0 | 6.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,500.0 | 530.0 | 6.60× faster |
| nansum | 1,024 elements, finite/NaN | 10,099.5 | 1,526.5 | 6.62× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,375.0 | 510.0 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,245.0 | 2,900.0 | 6.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,100.0 | 6.64× faster |
| operator.matmul | 3 elements | 889.5 | 134.0 | 6.64× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,520.0 | 530.0 | 6.64× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,350.0 | 950.0 | 6.68× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 215.0 | 6.70× faster |
| zeros like: dtype=int | 512 elements | 1,475.0 | 220.0 | 6.70× faster |
| Array method: all | 3 elements | 1,415.8 | 210.8 | 6.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,200.0 | 3,600.0 | 6.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,850.0 | 3,100.0 | 6.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,770.0 | 560.0 | 6.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,100.0 | 1,500.0 | 6.73× faster |
| Array method: any | 1,024 elements | 2,388.5 | 354.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,205.0 | 900.0 | 6.89× faster |
| Array method: mean | 3 elements | 2,345.0 | 339.0 | 6.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,860.0 | 10,050.0 | 6.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,700.0 | 7.00× faster |
| operator.left shift | 1,024 elements | 1,775.5 | 253.1 | 7.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,755.0 | 250.0 | 7.02× faster |
| ones | 1,024 elements | 1,274.4 | 181.5 | 7.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,595.0 | 4,350.0 | 7.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,010.0 | 850.0 | 7.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,765.0 | 670.0 | 7.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,125.0 | 4,790.0 | 7.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| argwhere | 1,024 elements | 7,643.7 | 1,049.5 | 7.28× faster |
| prod | 3 elements | 1,366.5 | 187.5 | 7.29× faster |
| Output reuse: sum | 8 × 3, float64 | 1,970.0 | 270.0 | 7.30× faster |
| Arguments: unique options | 512 elements | 34,970.0 | 4,785.0 | 7.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,975.0 | 675.0 | 7.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,415.0 | 43,105.0 | 7.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,060.0 | 1,090.0 | 7.39× faster |
| ones like | 3 elements | 1,401.0 | 188.0 | 7.45× faster |
| sin | 1,024 elements | 4,255.5 | 567.7 | 7.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,000.0 | 3,600.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| cos | 1,024 elements | 4,316.4 | 574.7 | 7.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,230.0 | 430.0 | 7.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,550.0 | 3,250.0 | 7.55× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,425.0 | 850.0 | 7.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,955.0 | 920.0 | 7.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,160.0 | 680.0 | 7.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 500.0 | 7.60× faster |
| zeros like | 1,024 elements | 1,343.0 | 176.6 | 7.60× faster |
| round | 3 elements | 1,111.0 | 145.3 | 7.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,300.0 | 7.67× faster |
| Output reuse: prod | 8 × 3, float64 | 2,010.0 | 260.0 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,180.0 | 280.0 | 7.79× faster |
| cumsum | 3 elements | 1,588.0 | 201.5 | 7.88× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,760.0 | 350.0 | 7.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,895.0 | 240.0 | 7.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,950.0 | 500.0 | 7.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,830.0 | 230.0 | 7.96× faster |
| isneginf | 3 elements | 1,329.0 | 165.5 | 8.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,200.0 | 8.03× faster |
| inner | 3 elements | 970.5 | 120.5 | 8.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,025.0 | 250.0 | 8.10× faster |
| Arguments: interp period | 8 elements | 11,185.0 | 1,380.0 | 8.11× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,040.0 | 620.0 | 8.13× faster |
| ones like | 1,024 elements | 1,908.0 | 234.0 | 8.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| ones | 3 elements | 981.9 | 119.3 | 8.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,250.0 | 3,300.0 | 8.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 410.0 | 8.27× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,080.0 | 610.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,350.0 | 400.0 | 8.38× faster |
| unique: return index | 8 elements | 5,630.0 | 670.0 | 8.40× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,125.0 | 2,870.0 | 8.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 350.0 | 8.43× faster |
| Output reuse: all | 8 × 3, float64 | 2,120.0 | 250.0 | 8.48× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,650.0 | 430.0 | 8.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,600.0 | 1,700.0 | 8.59× faster |
| mean | 1,024 elements | 3,347.5 | 389.5 | 8.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,700.0 | 8.65× faster |
| clip | 3 elements | 2,149.5 | 245.3 | 8.76× faster |
| zeros like | 3 elements | 1,080.4 | 123.2 | 8.77× faster |
| repeat | 1,024 elements | 6,769.0 | 764.0 | 8.86× faster |
| Output reuse: any | 8 × 3, float64 | 2,225.0 | 250.0 | 8.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,870.0 | 210.0 | 8.90× faster |
| indices | 2 × 2 | 2,879.0 | 322.0 | 8.94× faster |
| outer | 3 elements | 2,102.5 | 235.0 | 8.95× faster |
| hstack | 3 elements | 1,756.0 | 195.6 | 8.98× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,710.0 | 190.0 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,520.0 | 610.0 | 9.05× faster |
| any | 3 elements | 2,200.5 | 242.0 | 9.09× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| linspace | 1,024 elements | 6,755.7 | 735.8 | 9.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,315.0 | 3,290.0 | 9.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,730.0 | 620.0 | 9.24× faster |
| dot | 3 elements | 757.7 | 81.6 | 9.29× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,505.0 | 160.0 | 9.41× faster |
| ptp | 3 elements | 2,445.5 | 257.0 | 9.52× faster |
| amax | 3 elements | 1,334.7 | 140.0 | 9.53× faster |
| linspace: dtype=int64 | 8 samples | 7,215.0 | 750.0 | 9.62× faster |
| amin | 3 elements | 1,340.8 | 138.9 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| diagflat | 32 elements | 4,911.0 | 507.5 | 9.68× faster |
| tile | 1,024 elements | 3,381.0 | 349.0 | 9.69× faster |
| 2D vector dot product | pre-existing rows | 744.8 | 76.7 | 9.71× faster |
| random.uniform | 3 elements | 2,268.5 | 232.0 | 9.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,500.0 | 460.0 | 9.78× faster |
| 3D vector dot product | pre-existing rows | 766.4 | 77.7 | 9.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,880.0 | 190.0 | 9.89× faster |
| interp.periodic | 3 elements | 11,863.5 | 1,196.0 | 9.92× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,080.0 | 610.0 | 9.97× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,350.0 | 2,500.0 | 10.14× faster |
| cumprod | 3 elements | 1,434.7 | 141.3 | 10.15× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 2,550.0 | 10.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,145.0 | 600.0 | 10.24× faster |
| Output reuse: take | 512 × 3, float64 | 6,395.0 | 620.0 | 10.31× faster |
| diagflat | 3 elements | 4,296.0 | 415.5 | 10.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,065.0 | 5,490.0 | 10.39× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,670.0 | 640.0 | 10.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,650.0 | 350.0 | 10.43× faster |
| Output reuse: all | 512 × 3, float64 | 9,630.0 | 920.0 | 10.47× faster |
| sum | 3 elements | 1,373.5 | 130.7 | 10.51× faster |
| linspace: dtype=float64 | 8 samples | 6,220.0 | 590.0 | 10.54× faster |
| tan | 1,024 elements | 6,558.2 | 618.1 | 10.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,100.0 | 1,980.0 | 10.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,990.0 | 1,965.0 | 10.68× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,020.0 | 2,060.0 | 10.69× faster |
| arccos | 1,024 elements | 6,540.8 | 610.6 | 10.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,600.0 | 10.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,600.0 | 10.88× faster |
| isposinf | 3 elements | 1,809.0 | 165.5 | 10.93× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,740.0 | 5,570.0 | 11.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,330.0 | 210.0 | 11.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,230.0 | 200.0 | 11.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,350.0 | 1,100.0 | 11.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,465.0 | 5,160.0 | 11.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,800.0 | 11.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,420.0 | 5,295.0 | 11.41× faster |
| unique: axis=0, return counts | 512 × 2 | 229,780.0 | 20,050.0 | 11.46× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,275.0 | 5,170.0 | 11.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 1,200.0 | 11.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,150.0 | 4,700.0 | 11.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 160.0 | 11.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,000.0 | 5,185.0 | 11.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,920.0 | 5,220.0 | 11.67× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,085.0 | 5,140.0 | 11.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,620.0 | 390.0 | 11.85× faster |
| squared length | 3 elements | 825.2 | 69.3 | 11.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.0 | 1,200.0 | 11.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,350.0 | 280.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,850.0 | 1,150.0 | 12.04× faster |
| 3D vector squared length | pre-existing rows | 810.4 | 67.0 | 12.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,745.0 | 390.0 | 12.17× faster |
| linspace: dtype=bool | 8 samples | 6,820.0 | 560.0 | 12.18× faster |
| nansum | 3 elements, finite/NaN | 4,362.5 | 357.5 | 12.20× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 1,900.0 | 12.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,695.0 | 220.0 | 12.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,430.0 | 280.0 | 12.25× faster |
| unique: axis=0, return index | 512 × 2 | 247,530.0 | 20,020.0 | 12.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,150.0 | 2,000.0 | 12.57× faster |
| 2D vector squared length | pre-existing rows | 823.4 | 65.4 | 12.59× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,500.0 | 2,100.0 | 12.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,960.0 | 630.0 | 12.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,200.0 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,150.0 | 21,080.0 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,100.0 | 1,850.0 | 13.03× faster |
| mean | 3 elements | 2,908.0 | 220.5 | 13.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| unravel index | 1,024 elements | 14,821.5 | 1,088.5 | 13.62× faster |
| linspace: endpoint=False | 8 samples | 5,090.0 | 370.0 | 13.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,250.0 | 1,100.0 | 13.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,275.0 | 1,310.0 | 13.95× faster |
| linspace: retstep=True | 8 samples | 5,760.0 | 410.0 | 14.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 900.0 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 300.0 | 14.33× faster |
| all | 3 elements | 2,100.8 | 141.8 | 14.82× faster |
| any | 1,024 elements | 3,599.0 | 242.5 | 14.84× faster |
| random.seed | seed value | 1,433.0 | 96.5 | 14.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,745.0 | 3,990.0 | 14.97× faster |
| tile | 3 elements | 2,950.0 | 196.0 | 15.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,675.0 | 3,935.0 | 15.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,360.0 | 1,800.0 | 15.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,230.0 | 4,090.0 | 15.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D vector distance | pre-existing rows | 2,162.9 | 140.9 | 15.35× faster |
| distance | 3 elements | 2,216.6 | 142.7 | 15.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,230.0 | 270.0 | 15.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 900.0 | 15.78× faster |
| 3D vector distance | pre-existing rows | 2,183.4 | 137.2 | 15.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,670.0 | 3,740.0 | 15.95× faster |
| linalg.norm | 3 elements | 1,483.5 | 92.0 | 16.12× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,100.0 | 190.0 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 900.0 | 16.33× faster |
| 3D vector length (norm) | pre-existing rows | 1,449.4 | 88.4 | 16.40× faster |
| linalg.det | 3 × 3 | 2,997.8 | 182.1 | 16.46× faster |
| roll | 1,024 elements | 9,386.5 | 569.5 | 16.48× faster |
| determinant | 3 × 3 | 2,983.4 | 180.4 | 16.54× faster |
| squared distance | 3 elements | 1,443.4 | 86.5 | 16.69× faster |
| 2D vector length (norm) | pre-existing rows | 1,450.1 | 86.4 | 16.78× faster |
| argwhere | 3 elements | 2,564.1 | 151.6 | 16.91× faster |
| 3D vector squared distance | pre-existing rows | 1,410.8 | 83.2 | 16.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| random.randint | 3 elements | 4,835.0 | 282.0 | 17.15× faster |
| Output reuse: mean | 8 × 3, float64 | 4,825.0 | 280.0 | 17.23× faster |
| Output reuse: any | 512 × 3, float64 | 9,315.0 | 540.0 | 17.25× faster |
| unique | 1,024 elements | 13,629.0 | 787.3 | 17.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,950.0 | 800.0 | 17.44× faster |
| 2D vector squared distance | pre-existing rows | 1,429.2 | 81.5 | 17.54× faster |
| Output reuse: var | 8 × 3, float64 | 11,325.0 | 635.0 | 17.83× faster |
| in-place mod | 1,024 elements | 9,000.0 | 500.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,840.0 | 210.0 | 18.29× faster |
| nanmax | 3 elements, finite/NaN | 2,763.5 | 150.0 | 18.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: std | 8 × 3, float64 | 11,585.0 | 620.0 | 18.69× faster |
| unique: return counts | 8 elements | 10,710.0 | 570.0 | 18.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 800.0 | 19.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,450.0 | 800.0 | 19.31× faster |
| nanmin | 3 elements, finite/NaN | 2,986.5 | 153.0 | 19.52× faster |
| normalize | 3 elements | 2,493.2 | 127.6 | 19.54× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,540.0 | 230.0 | 19.74× faster |
| 3D vector normalization | pre-existing rows | 2,495.5 | 125.6 | 19.87× faster |
| roll | 3 elements | 8,404.5 | 419.5 | 20.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,730.0 | 3,670.0 | 20.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,105.0 | 2,840.0 | 20.11× faster |
| 2D vector normalization | pre-existing rows | 2,471.5 | 122.3 | 20.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,500.0 | 600.0 | 20.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,550.0 | 600.0 | 20.92× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,955.0 | 275.0 | 21.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,935.0 | 780.0 | 21.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,515.0 | 2,550.0 | 21.77× faster |
| linspace | 3 elements | 5,445.8 | 247.9 | 21.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,530.0 | 520.0 | 22.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,180.0 | 910.0 | 22.18× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,075.0 | 2,470.0 | 22.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,870.0 | 3,740.0 | 22.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,265.0 | 3,620.0 | 22.45× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,570.0 | 3,330.0 | 22.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,495.0 | 720.0 | 22.91× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,800.0 | 2,470.0 | 23.40× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,050.0 | 600.0 | 23.42× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,100.0 | 600.0 | 23.50× faster |
| Arguments: unique equal nan | 8 elements | 11,660.0 | 470.0 | 24.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,070.0 | 480.0 | 25.15× faster |
| Arguments: unique options | 8 elements | 20,530.0 | 815.0 | 25.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,750.0 | 500.0 | 25.50× faster |
| Arguments: var correction | 8 × 3, float64 | 12,075.0 | 470.0 | 25.69× faster |
| Array protocol: contains | 3 int64 elements | 1,785.3 | 68.9 | 25.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,400.0 | 435.0 | 28.51× faster |
| Arguments: std correction | 8 × 3, float64 | 12,800.0 | 440.0 | 29.09× faster |
| unique | 3 elements | 7,700.0 | 260.0 | 29.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,825.0 | 430.0 | 29.83× faster |
| std | 3 elements | 10,174.0 | 284.0 | 35.82× faster |
| isclose | 3 elements | 14,960.0 | 410.0 | 36.49× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,325.0 | 980.0 | 45.23× faster |
| unique: axis=0, return counts | 8 × 2 | 41,060.0 | 870.0 | 47.20× faster |
| unique: axis=0, return index | 8 × 2 | 34,775.0 | 670.0 | 51.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,505.0 | 940.0 | 55.86× faster |
| allclose | 3 elements | 16,745.5 | 256.0 | 65.41× faster |
| 3D vector cross product | pre-existing rows | 17,595.0 | 142.2 | 123.73× faster |
| cross | 3 elements | 17,824.0 | 140.2 | 127.13× faster |
| Array protocol: repr | 3 int64 elements | 22,511.0 | 103.6 | 217.29× faster |
| coplanar | 4 points | 23,212.5 | 67.0 | 346.46× faster |
| coplanar | 1,024 points | 1,480,750.0 | 2,083.5 | 710.70× faster |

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
