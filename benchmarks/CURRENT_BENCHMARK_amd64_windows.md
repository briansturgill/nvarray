# nvarray full benchmark (amd64, windows)

**2026-12-16 14:02 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.48× faster** · Average nvarray vs NumPy: **5.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: degrees **NumPy wins** | 8 × 3, float64 | 420.0 | 475.0 | 1.13× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 98.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.0 | 96.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 94.5 | 96.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 96.5 | 1.02× slower |
| Array method: tobytes | 1,024 elements | 242.4 | 239.9 | 1.01× faster |
| arcsinh | 1,024 elements | 18,488.0 | 18,113.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 54.4 | 52.6 | 1.03× faster |
| Array method: tobytes | 3 elements | 100.7 | 97.2 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,660.0 | 7,390.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,425.5 | 85,267.5 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 27,420.0 | 26,050.0 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 56.0 | 53.1 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,305.0 | 7,830.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,710.0 | 9,100.0 | 1.07× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,350.0 | 9,510.0 | 1.09× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,160.0 | 18,495.0 | 1.09× faster |
| sinh | 1,024 elements | 8,620.0 | 7,904.5 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,070.0 | 11,900.0 | 1.10× faster |
| log10 | 1,024 elements | 5,966.0 | 5,379.5 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 11,250.0 | 1.11× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,090.0 | 25,080.0 | 1.12× faster |
| Array method: tolist | 3 elements | 137.9 | 123.0 | 1.12× faster |
| log1p | 1,024 elements | 7,838.5 | 6,981.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,372.0 | 68,826.5 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,590.0 | 8,525.0 | 1.12× faster |
| log2 | 1,024 elements | 9,044.5 | 8,029.5 | 1.13× faster |
| expm1 | 1,024 elements | 6,258.5 | 5,538.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 335.3 | 294.7 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,885.5 | 63,080.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,025.5 | 14,934.0 | 1.14× faster |
| arcsin | 1,024 elements | 6,755.5 | 5,924.0 | 1.14× faster |
| sin out | 512 elements | 3,080.0 | 2,690.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log | 1,024 elements | 5,770.5 | 4,983.5 | 1.16× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,105.0 | 6,980.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Output reuse: log | 512 × 3, float64 | 8,045.0 | 6,845.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.0 | 182.0 | 1.18× faster |
| Array method: transpose | 3 elements | 241.5 | 204.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,257.5 | 46,632.0 | 1.18× faster |
| arctan | 1,024 elements | 5,842.5 | 4,873.5 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| exp | 1,024 elements | 5,782.0 | 4,798.5 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,679.7 | 2,216.6 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,340.0 | 1.21× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,240.0 | 7,640.0 | 1.21× faster |
| Output reuse: tan | 512 × 3, float64 | 6,760.0 | 5,545.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 220.4 | 177.7 | 1.24× faster |
| Array method: transpose | 1,024 elements | 234.0 | 188.5 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 645.0 | 1.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,615.0 | 3,660.0 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| Output reuse: sin | 512 × 3, float64 | 4,980.0 | 3,930.0 | 1.27× faster |
| Arguments: asarray copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,625.0 | 10,520.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,640.0 | 10,530.0 | 1.30× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 390.0 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 625.0 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 950.0 | 1.37× faster |
| Output reuse: log2 | 8 × 3, float64 | 575.0 | 420.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,950.0 | 1.38× faster |
| Array method: reshape | 3 elements | 220.3 | 158.4 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| float64 | scalar 1,024 | 132.0 | 94.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,325.2 | 2,360.3 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| float64 | scalar 3 | 133.0 | 94.0 | 1.41× faster |
| add | 3 elements | 427.8 | 301.1 | 1.42× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 365.0 | 1.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 370.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| Arguments: bincount weights | 512 elements | 1,135.0 | 780.0 | 1.46× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 191.5 | 131.5 | 1.46× faster |
| iterable | 3 elements | 140.0 | 95.5 | 1.47× faster |
| power | 3 elements | 478.4 | 322.9 | 1.48× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 560.0 | 1.48× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 560.0 | 1.48× faster |
| iterable | 1,024 elements | 139.5 | 94.0 | 1.48× faster |
| subtract | 3 elements | 430.7 | 287.8 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 120.0 | 1.50× faster |
| pow | 3 elements | 477.6 | 317.9 | 1.50× faster |
| multiply | 3 elements | 434.4 | 287.9 | 1.51× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| ceil | 1,024 elements | 724.5 | 477.2 | 1.52× faster |
| trunc | 1,024 elements | 771.0 | 501.5 | 1.54× faster |
| sqrt | 1,024 elements | 1,164.0 | 753.6 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,020.8 | 2,516.8 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 805.0 | 500.0 | 1.61× faster |
| Array method: ravel | 3 elements | 151.4 | 94.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 660.0 | 1.62× faster |
| floor | 1,024 elements | 736.2 | 453.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 151.4 | 92.4 | 1.64× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 900.0 | 1.64× faster |
| fmax | 1,024 elements | 866.5 | 523.5 | 1.66× faster |
| 3D vector addition | pre-existing rows | 462.6 | 278.6 | 1.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,940.0 | 15,610.0 | 1.66× faster |
| fmin | 1,024 elements | 906.0 | 541.5 | 1.67× faster |
| integer absolute | 1,024 elements, int64 | 1,024.9 | 612.3 | 1.67× faster |
| 2D vector addition | pre-existing rows | 465.6 | 278.0 | 1.67× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| mod | 3 elements | 468.9 | 279.6 | 1.68× faster |
| remainder | 3 elements | 470.0 | 279.8 | 1.68× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| fmin.different | 1,024 elements | 834.0 | 489.5 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,901.1 | 4,019.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,053.5 | 612.0 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,290.0 | 15,270.0 | 1.72× faster |
| minimum | 1,024 elements | 819.2 | 475.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| negative | 1,024 elements | 690.8 | 398.7 | 1.73× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 600.0 | 1.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 466.9 | 268.6 | 1.74× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,950.0 | 15,415.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 466.1 | 266.1 | 1.75× faster |
| maximum | 1,024 elements | 846.4 | 482.3 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 801.9 | 456.9 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| isfinite | 1,024 elements | 748.5 | 425.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| fabs | 3 elements | 421.0 | 238.5 | 1.77× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 940.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,598.2 | 1,465.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,550.0 | 2,000.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| greater equal | 1,024 elements | 706.5 | 396.4 | 1.78× faster |
| greater | 1,024 elements | 706.5 | 395.8 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,616.0 | 1,462.5 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,925.0 | 1,635.0 | 1.79× faster |
| linalg.norm | 1,024 elements | 1,685.5 | 939.5 | 1.79× faster |
| divide | 1,024 elements | 1,010.2 | 563.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| true divide | 1,024 elements | 1,008.1 | 561.1 | 1.80× faster |
| interp.periodic | 1,024 elements | 49,216.0 | 27,133.0 | 1.81× faster |
| Array method: max | 1,024 elements | 892.0 | 490.4 | 1.82× faster |
| trunc | 3 elements | 424.5 | 233.0 | 1.82× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,092.3 | 599.1 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 510.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 410.0 | 1.83× faster |
| nvarray | 3 elements | 203.3 | 110.9 | 1.83× faster |
| absolute | 1,024 elements | 714.0 | 387.7 | 1.84× faster |
| Array method: min | 1,024 elements | 905.1 | 490.7 | 1.84× faster |
| ndim | 3 elements | 219.5 | 119.0 | 1.84× faster |
| floor divide | 3 elements | 469.9 | 254.0 | 1.85× faster |
| zeros | 3 elements | 198.4 | 107.2 | 1.85× faster |
| ndim | 1,024 elements | 219.5 | 118.5 | 1.85× faster |
| abs | 1,024 elements | 720.9 | 388.6 | 1.86× faster |
| normalize | 1,024 elements | 3,050.6 | 1,643.7 | 1.86× faster |
| logical and | 1,024 elements | 1,565.8 | 842.7 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| zeros | 1,024 elements | 335.9 | 180.2 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 485.8 | 260.6 | 1.86× faster |
| empty like | 3 elements | 331.5 | 177.5 | 1.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,310.0 | 700.0 | 1.87× faster |
| integer mod | 1,024 elements, int64 | 8,122.2 | 4,336.4 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 3,705.8 | 1,978.2 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 483.7 | 257.8 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,682.8 | 1,426.4 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| less | 1,024 elements | 698.6 | 369.1 | 1.89× faster |
| equal | 1,024 elements | 713.0 | 376.4 | 1.89× faster |
| integer remainder | 1,024 elements, int64 | 8,181.6 | 4,299.4 | 1.90× faster |
| fromiter | 3 elements | 618.5 | 325.0 | 1.90× faster |
| size | 3 elements | 264.0 | 138.5 | 1.91× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,230.6 | 4,307.4 | 1.91× faster |
| integer add | 3 elements, int64 | 421.4 | 220.5 | 1.91× faster |
| size | 1,024 elements | 265.5 | 138.0 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: isinf | 512 × 3, float64 | 715.0 | 370.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| integer multiply | 3 elements, int64 | 424.8 | 218.4 | 1.95× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 620.0 | 1.95× faster |
| isscalar | 3 elements | 659.5 | 336.5 | 1.96× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| arcsinh | 3 elements | 453.0 | 230.5 | 1.97× faster |
| multiply | 1,024 elements | 780.1 | 396.7 | 1.97× faster |
| isscalar | 1,024 elements | 643.5 | 325.5 | 1.98× faster |
| power | 1,024 elements | 18,014.5 | 9,094.0 | 1.98× faster |
| dot | 1,024 elements | 887.3 | 447.6 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 665.3 | 335.2 | 1.98× faster |
| signbit | 1,024 elements | 702.0 | 353.5 | 1.99× faster |
| remainder | 1,024 elements | 14,962.0 | 7,516.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| radians | 3 elements | 387.1 | 193.3 | 2.00× faster |
| deg2rad | 3 elements | 387.2 | 193.3 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 720.0 | 2.01× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,190.0 | 11,510.0 | 2.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,630.0 | 1,300.0 | 2.02× faster |
| array | 3 elements | 437.1 | 215.9 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 370.0 | 2.03× faster |
| frombuffer.writable | 1,024 elements | 253.5 | 125.0 | 2.03× faster |
| nvarray | 1,024 elements | 349.4 | 172.1 | 2.03× faster |
| less equal | 1,024 elements | 697.2 | 343.2 | 2.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| mod | 1,024 elements | 14,965.0 | 7,343.6 | 2.04× faster |
| degrees | 3 elements | 387.6 | 190.1 | 2.04× faster |
| logical xor | 3 elements | 424.8 | 208.1 | 2.04× faster |
| integer subtract | 3 elements, int64 | 426.6 | 208.6 | 2.05× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| frombuffer.writable | 3 elements | 264.0 | 128.5 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 8,900.0 | 2.06× faster |
| arctan | 3 elements | 380.5 | 185.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| sinh | 3 elements | 452.5 | 219.5 | 2.06× faster |
| rad2deg | 3 elements | 391.8 | 189.9 | 2.06× faster |
| arctan2 | 1,024 elements | 13,885.0 | 6,698.4 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 5,779.0 | 2,786.3 | 2.07× faster |
| not equal | 1,024 elements | 711.1 | 341.9 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,270.0 | 1,570.0 | 2.08× faster |
| empty | 1,024 elements | 261.9 | 125.7 | 2.08× faster |
| expm1 | 3 elements | 432.5 | 207.5 | 2.08× faster |
| pow | 1,024 elements | 17,961.0 | 8,614.2 | 2.09× faster |
| arcsin | 3 elements | 425.5 | 204.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.0 | 12,300.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 8,900.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| right shift | 3 elements | 430.2 | 205.7 | 2.09× faster |
| logical or | 3 elements | 431.2 | 206.1 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,600.0 | 2.09× faster |
| square | 3 elements | 431.5 | 206.0 | 2.09× faster |
| left shift | 3 elements | 423.4 | 202.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,100.0 | 8,600.0 | 2.10× faster |
| log2 | 3 elements | 427.5 | 203.0 | 2.11× faster |
| log1p | 3 elements | 418.0 | 198.0 | 2.11× faster |
| subtract | 1,024 elements | 808.7 | 382.7 | 2.11× faster |
| log10 | 3 elements | 427.0 | 202.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| exp | 3 elements | 425.5 | 201.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,650.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,050.0 | 1,900.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,420.0 | 1,130.0 | 2.14× faster |
| matmul | 1,024 elements | 1,059.6 | 493.9 | 2.15× faster |
| Array method: astype | 1,024 elements | 1,073.4 | 499.3 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 447.9 | 208.1 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 440.0 | 2.16× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 9,050.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| integer maximum | 1,024 elements, int64 | 806.9 | 370.3 | 2.18× faster |
| empty | 3 elements | 247.0 | 113.3 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,300.0 | 11,600.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,650.0 | 2.18× faster |
| integer operator.negative | 1,024 elements, int64 | 710.5 | 325.4 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,450.0 | 11,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,600.0 | 11,650.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer less | 1,024 elements, int64 | 787.6 | 357.7 | 2.20× faster |
| log | 3 elements | 434.0 | 197.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,450.0 | 8,800.0 | 2.21× faster |
| argmax | 1,024 elements | 1,315.0 | 594.5 | 2.21× faster |
| integer greater | 1,024 elements, int64 | 789.5 | 356.9 | 2.21× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 420.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,005.0 | 2,260.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,600.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| integer greater equal | 1,024 elements, int64 | 808.6 | 363.7 | 2.22× faster |
| integer power | 3 elements, int64 | 417.9 | 187.8 | 2.23× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 220.0 | 2.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| arctan2 | 3 elements | 464.5 | 207.9 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 419.7 | 187.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 802.5 | 357.9 | 2.24× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 370.0 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 410.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,100.0 | 8,500.0 | 2.25× faster |
| integer mod | 3 elements, int64 | 440.6 | 195.9 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer equal | 3 elements, int64 | 434.1 | 192.5 | 2.26× faster |
| isinf | 1,024 elements | 746.5 | 331.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| integer not equal | 3 elements, int64 | 437.1 | 192.9 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 443.4 | 195.4 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,900.0 | 2,600.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,200.0 | 11,100.0 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 462.3 | 203.5 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| Array method: copy | 3 elements | 282.3 | 124.0 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,640.0 | 720.0 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| bitwise xor | 3 elements | 420.8 | 184.7 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,300.0 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,800.0 | 11,300.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,850.0 | 11,300.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,250.0 | 8,400.0 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 463.0 | 201.9 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,055.0 | 460.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,500.0 | 11,100.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| integer power | 1,024 elements, int64 | 2,181.7 | 948.2 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 860.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| integer pow | 1,024 elements, int64 | 2,181.2 | 942.0 | 2.32× faster |
| operator.matmul | 1,024 elements | 964.5 | 416.5 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer less | 3 elements, int64 | 432.7 | 186.8 | 2.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| bitwise and | 3 elements | 429.7 | 185.3 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 467.8 | 201.3 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| around.decimals | 3 elements | 2,589.0 | 1,109.5 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 175.0 | 2.34× faster |
| integer greater | 3 elements, int64 | 435.6 | 185.8 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 471.9 | 201.0 | 2.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| cumprod | 1,024 elements | 5,163.1 | 2,197.7 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| integer less equal | 3 elements, int64 | 433.7 | 184.4 | 2.35× faster |
| less | 3 elements | 438.2 | 186.3 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| bitwise or | 3 elements | 437.1 | 185.3 | 2.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,015.0 | 430.0 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 437.7 | 185.1 | 2.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,750.0 | 740.0 | 2.36× faster |
| Output reuse: amax | 512 × 3, float64 | 16,165.0 | 6,835.0 | 2.37× faster |
| Array method: astype | 3 elements | 380.7 | 160.9 | 2.37× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 300.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| floor | 3 elements | 403.7 | 169.8 | 2.38× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 210.0 | 2.38× faster |
| less equal | 3 elements | 439.1 | 184.3 | 2.38× faster |
| signbit | 3 elements | 430.5 | 180.5 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| greater | 3 elements | 440.9 | 184.1 | 2.39× faster |
| integer equal | 1,024 elements, int64 | 753.3 | 314.5 | 2.40× faster |
| ceil | 3 elements | 399.1 | 166.5 | 2.40× faster |
| logical and | 3 elements | 429.1 | 178.9 | 2.40× faster |
| greater equal | 3 elements | 440.2 | 183.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| floor divide | 1,024 elements | 14,963.5 | 6,218.8 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: less equal | 512 × 3, float64 | 905.0 | 375.0 | 2.41× faster |
| column stack | 1,024 elements | 3,493.5 | 1,447.5 | 2.41× faster |
| rint | 1,024 elements | 766.0 | 317.0 | 2.42× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,475.0 | 610.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 950.0 | 2.42× faster |
| not equal | 3 elements | 443.5 | 182.9 | 2.42× faster |
| frombuffer | 3 elements | 293.5 | 121.0 | 2.43× faster |
| Output reuse: amin | 512 × 3, float64 | 16,305.0 | 6,715.0 | 2.43× faster |
| equal | 3 elements | 449.5 | 185.1 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,750.0 | 720.0 | 2.43× faster |
| copysign | 3 elements | 437.5 | 179.5 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| hypot | 3 elements | 429.5 | 175.9 | 2.44× faster |
| Array method: flatten | 3 elements | 305.3 | 124.9 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer divmod | 3 elements, int64 | 1,087.5 | 444.8 | 2.44× faster |
| integer operator.power | 1,024 elements, int64 | 2,260.2 | 923.9 | 2.45× faster |
| rint | 3 elements | 430.0 | 175.5 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,400.0 | 7,900.0 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 390.5 | 159.0 | 2.46× faster |
| Output reuse: equal | 512 × 3, float64 | 910.0 | 370.0 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 370.0 | 2.46× faster |
| Output reuse: less | 512 × 3, float64 | 910.0 | 370.0 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 471.8 | 191.3 | 2.47× faster |
| round.decimals | 3 elements | 2,674.5 | 1,084.0 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,455.0 | 2,615.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| inner | 1,024 elements | 1,039.0 | 420.5 | 2.47× faster |
| integer operator.less | 1,024 elements, int64 | 877.6 | 354.9 | 2.47× faster |
| frombuffer | 1,024 elements | 297.0 | 120.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,100.0 | 2.48× faster |
| Array method: copy | 1,024 elements | 518.4 | 208.4 | 2.49× faster |
| isnan | 3 elements | 437.0 | 175.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,169.2 | 468.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,750.0 | 9,900.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| logical or | 1,024 elements | 1,552.2 | 617.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 8,050.0 | 2.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,980.0 | 1,180.0 | 2.53× faster |
| squared length | 1,024 elements | 880.1 | 348.3 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| reshape | 1,024 elements | 771.5 | 305.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,300.0 | 10,000.0 | 2.53× faster |
| concatenate | 1,024 elements | 1,308.0 | 516.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.0 | 8,100.0 | 2.54× faster |
| isfinite | 3 elements | 441.0 | 173.5 | 2.54× faster |
| integer not equal | 1,024 elements, int64 | 793.3 | 312.0 | 2.54× faster |
| nanmin | 1,024 elements, finite/NaN | 3,204.5 | 1,260.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,300.0 | 6,800.0 | 2.54× faster |
| isinf | 3 elements | 440.5 | 173.0 | 2.55× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,300.0 | 9,900.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,330.0 | 520.0 | 2.56× faster |
| Arguments: searchsorted right | 512 elements | 1,100.0 | 430.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| logical not | 1,024 elements | 1,182.3 | 460.7 | 2.57× faster |
| diagonal | 32 × 32 | 712.5 | 277.5 | 2.57× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,880.0 | 1,510.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| transpose | 1 × 3 | 410.5 | 159.5 | 2.57× faster |
| shape | 3 elements | 244.5 | 95.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,000.0 | 10,100.0 | 2.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,520.0 | 590.0 | 2.58× faster |
| integer operator.greater equal | 1,024 elements, int64 | 869.7 | 337.5 | 2.58× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 424.0 | 164.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| shape | 1,024 elements | 245.0 | 95.0 | 2.58× faster |
| operator.left shift | 3 elements | 475.4 | 184.1 | 2.58× faster |
| Output reuse: add | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| operator.right shift | 3 elements | 474.5 | 183.3 | 2.59× faster |
| maximum | 3 elements | 437.3 | 168.8 | 2.59× faster |
| operator.floordiv | 3 elements | 495.8 | 191.0 | 2.60× faster |
| linspace: dtype=float64 | 512 samples | 6,300.0 | 2,425.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,200.0 | 9,300.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 6,900.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| arccos | 3 elements | 409.0 | 156.2 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,350.0 | 2.62× faster |
| integer operator.greater | 1,024 elements, int64 | 886.4 | 338.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,750.0 | 2.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 886.8 | 337.3 | 2.63× faster |
| fmin | 3 elements | 465.5 | 177.0 | 2.63× faster |
| minimum | 3 elements | 445.2 | 168.8 | 2.64× faster |
| concatenate | 3 elements | 800.5 | 303.5 | 2.64× faster |
| Arguments: interp period | 512 elements | 21,445.0 | 8,125.0 | 2.64× faster |
| integer operator.power | 3 elements, int64 | 461.2 | 174.2 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,280.0 | 860.0 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 6,505.0 | 2,450.0 | 2.66× faster |
| Array method: flatten | 1,024 elements | 519.2 | 195.0 | 2.66× faster |
| nanmax | 1,024 elements, finite/NaN | 3,266.5 | 1,226.5 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 447.3 | 167.9 | 2.66× faster |
| bitwise not | 3 elements | 387.1 | 145.3 | 2.66× faster |
| logical xor | 1,024 elements | 2,120.9 | 795.7 | 2.67× faster |
| nonzero | 3 elements | 574.5 | 215.5 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,750.0 | 7,400.0 | 2.67× faster |
| integer subtract | 1,024 elements, int64 | 1,051.2 | 393.6 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,850.0 | 9,300.0 | 2.67× faster |
| bitwise invert | 3 elements | 389.2 | 145.6 | 2.67× faster |
| atleast 1d | 1,024 elements | 301.0 | 112.5 | 2.68× faster |
| sin | 3 elements | 395.8 | 147.9 | 2.68× faster |
| isnan | 1,024 elements | 710.0 | 265.0 | 2.68× faster |
| cos | 3 elements | 395.9 | 147.7 | 2.68× faster |
| copy | 3 elements | 568.5 | 212.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,200.0 | 6,400.0 | 2.69× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.0 | 610.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,450.0 | 2.69× faster |
| invert | 3 elements | 391.3 | 145.4 | 2.69× faster |
| atleast 1d | 3 elements | 301.5 | 112.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 395.6 | 146.8 | 2.69× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 230.0 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 230.0 | 2.70× faster |
| fmax | 3 elements | 466.5 | 173.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,000.0 | 1,850.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 483.6 | 178.7 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,500.0 | 9,400.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,100.0 | 2.71× faster |
| integer maximum | 3 elements, int64 | 432.1 | 159.1 | 2.72× faster |
| integer minimum | 3 elements, int64 | 433.0 | 159.4 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,600.0 | 2.72× faster |
| operator.xor | 3 elements | 472.3 | 173.7 | 2.72× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,450.0 | 900.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,700.0 | 6,500.0 | 2.72× faster |
| tan | 3 elements | 408.7 | 150.0 | 2.72× faster |
| diagonal | 1 × 3 | 669.0 | 245.5 | 2.73× faster |
| sign | 3 elements | 402.9 | 147.6 | 2.73× faster |
| bincount | 3 elements | 433.5 | 158.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,550.0 | 9,300.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| positive | 3 elements | 390.3 | 141.5 | 2.76× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| result type | 3 elements | 222.3 | 80.4 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| integer absolute | 3 elements, int64 | 389.8 | 140.7 | 2.77× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| atleast 2d | 3 elements | 557.5 | 200.5 | 2.78× faster |
| atleast 2d | 1,024 elements | 558.5 | 200.5 | 2.79× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,950.0 | 700.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,510.0 | 900.0 | 2.79× faster |
| result type | 1,024 elements | 222.3 | 79.7 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| reshape | 3 elements | 791.5 | 283.5 | 2.79× faster |
| count nonzero | 3 elements | 325.5 | 116.5 | 2.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 390.5 | 139.3 | 2.80× faster |
| unravel index | 3 elements | 928.0 | 331.0 | 2.80× faster |
| integer operator.bitwise and | 3 elements, int64 | 477.7 | 170.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,850.0 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,850.0 | 2.81× faster |
| integer positive | 3 elements, int64 | 391.9 | 139.3 | 2.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,645.0 | 940.0 | 2.81× faster |
| squared distance | 1,024 elements | 1,938.6 | 688.5 | 2.82× faster |
| linspace: retstep=True | 512 samples | 5,715.0 | 2,025.0 | 2.82× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,450.0 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 479.5 | 169.3 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,200.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 470.8 | 165.7 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 485.3 | 170.8 | 2.84× faster |
| Output reuse: argmax | 8 × 3, float64 | 995.0 | 350.0 | 2.84× faster |
| square | 1,024 elements | 797.5 | 280.5 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 650.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 472.9 | 166.1 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 469.4 | 164.8 | 2.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,000.0 | 2.85× faster |
| transpose | 16 × 64 | 453.0 | 158.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,450.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| add | 1,024 elements | 813.6 | 282.4 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,640.0 | 1,610.0 | 2.88× faster |
| linspace: dtype=bool | 512 samples | 7,295.0 | 2,530.0 | 2.88× faster |
| divide | 3 elements | 413.1 | 143.2 | 2.88× faster |
| interp.unordered | 1,024 elements | 42,842.5 | 14,839.5 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 839.4 | 289.9 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| true divide | 3 elements | 415.3 | 143.0 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 480.0 | 165.1 | 2.91× faster |
| integer operator.equal | 1,024 elements, int64 | 845.2 | 290.3 | 2.91× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| array equal | 3 elements | 1,527.0 | 520.5 | 2.93× faster |
| linspace: dtype=int64 | 512 samples | 7,950.0 | 2,705.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| empty like | 1,024 elements | 501.0 | 169.5 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 509.4 | 172.3 | 2.96× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,401.7 | 473.6 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,750.0 | 2.97× faster |
| absolute | 3 elements | 402.2 | 135.1 | 2.98× faster |
| abs | 3 elements | 403.4 | 135.1 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,040.0 | 680.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 405.9 | 134.9 | 3.01× faster |
| array equal | 1,024 elements | 2,128.5 | 705.0 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 406.5 | 134.4 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,300.0 | 760.0 | 3.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,000.0 | 330.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,450.0 | 3.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,220.0 | 1,390.0 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 2,070.0 | 680.0 | 3.04× faster |
| negative | 3 elements | 406.1 | 133.2 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| flip | 3 elements | 494.0 | 161.5 | 3.06× faster |
| flip | 1,024 elements | 494.0 | 161.5 | 3.06× faster |
| sqrt | 3 elements | 396.2 | 129.5 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,300.0 | 3.08× faster |
| fmin.different | 3 elements | 425.0 | 137.5 | 3.09× faster |
| random.rand | 1,024 elements | 7,300.0 | 2,358.0 | 3.10× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,965.0 | 955.0 | 3.10× faster |
| logical not | 3 elements | 393.9 | 126.7 | 3.11× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,905.0 | 2,220.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,370.0 | 760.0 | 3.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,030.0 | 970.0 | 3.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 470.0 | 3.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,150.0 | 3.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| unique: return counts | 512 elements | 13,425.0 | 4,280.0 | 3.14× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| vstack | 1,024 elements | 3,135.5 | 997.0 | 3.14× faster |
| bool | scalar 1,024 | 279.0 | 88.5 | 3.15× faster |
| argmin | 1,024 elements | 1,308.0 | 414.5 | 3.16× faster |
| where | 1,024 elements | 2,173.6 | 688.7 | 3.16× faster |
| integer operator.invert | 3 elements, int64 | 413.9 | 131.1 | 3.16× faster |
| bool | scalar 3 | 278.5 | 88.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,460.0 | 460.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,650.0 | 4,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| copy | 1,024 elements | 906.0 | 284.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| bitwise xor | 1,024 elements | 1,086.3 | 340.4 | 3.19× faster |
| integer divmod | 1,024 elements, int64 | 9,075.2 | 2,840.4 | 3.20× faster |
| operator.divmod | 1,024 elements | 9,200.9 | 2,878.1 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,270.0 | 710.0 | 3.20× faster |
| integer multiply | 1,024 elements, int64 | 1,044.6 | 326.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 958.0 | 299.0 | 3.20× faster |
| arange | 3 elements | 442.0 | 137.8 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 428.3 | 133.5 | 3.21× faster |
| array equiv | 3 elements | 1,992.5 | 621.0 | 3.21× faster |
| vstack | 3 elements | 2,352.5 | 732.5 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,650.0 | 3.21× faster |
| Array method: prod | 3 elements | 726.0 | 226.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| isclose | 1,024 elements | 18,971.0 | 5,890.5 | 3.22× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,183.8 | 367.3 | 3.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,485.0 | 1,080.0 | 3.23× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,685.0 | 830.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,800.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,100.0 | 3.24× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,460.0 | 450.0 | 3.24× faster |
| squeeze | 1 × 3 | 386.5 | 119.0 | 3.25× faster |
| diag | 3 elements | 1,229.5 | 378.5 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 601.5 | 184.5 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 4,200.0 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,680.0 | 2,040.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 4,000.0 | 3.27× faster |
| moveaxis | 16 × 64 | 2,368.5 | 723.0 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,100.0 | 640.0 | 3.28× faster |
| frombuffer.offset | 3 elements | 594.0 | 181.0 | 3.28× faster |
| Array method: all | 1,024 elements | 2,541.6 | 774.4 | 3.28× faster |
| fliplr | 1,024 elements | 420.5 | 128.0 | 3.29× faster |
| divmod | 1,024 elements | 14,290.0 | 4,347.0 | 3.29× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,700.0 | 3.30× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,000.0 | 3.30× faster |
| round.decimals | 1,024 elements | 4,018.5 | 1,217.5 | 3.30× faster |
| diff | 3 elements | 2,011.5 | 609.0 | 3.30× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,390.0 | 420.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,800.0 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 419.0 | 126.3 | 3.32× faster |
| vecdot | 1,024 elements | 982.0 | 296.0 | 3.32× faster |
| bitwise and | 1,024 elements | 1,138.0 | 342.6 | 3.32× faster |
| array equiv | 1,024 elements | 2,665.0 | 801.0 | 3.33× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,895.0 | 2,070.0 | 3.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 347.0 | 104.0 | 3.34× faster |
| Array method: min | 3 elements | 683.4 | 204.7 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,400.0 | 4,900.0 | 3.35× faster |
| linspace: endpoint=False | 512 samples | 5,125.0 | 1,530.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| fliplr | 3 elements | 424.5 | 126.5 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,350.0 | 700.0 | 3.36× faster |
| Array method: max | 3 elements | 685.1 | 204.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: invert | 512 × 3, int64 | 1,215.0 | 360.0 | 3.38× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,215.0 | 3,020.0 | 3.38× faster |
| diag | 32 elements | 1,638.0 | 484.0 | 3.38× faster |
| ptp | 1,024 elements | 2,940.0 | 868.5 | 3.39× faster |
| moveaxis | 1 × 3 | 2,411.5 | 712.0 | 3.39× faster |
| integer operator.positive | 3 elements, int64 | 420.4 | 124.0 | 3.39× faster |
| column stack | 3 elements | 2,185.5 | 643.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: index range | 512 × 3, float64 | 29,925.0 | 8,800.0 | 3.40× faster |
| bitwise or | 1,024 elements | 1,158.5 | 340.2 | 3.41× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,214.0 | 9,451.4 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 1,700.0 | 3.41× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,400.0 | 4,800.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,600.0 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,300.0 | 380.0 | 3.42× faster |
| around.decimals | 1,024 elements | 4,168.5 | 1,217.0 | 3.43× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: searchsorted right | 8 elements | 1,030.0 | 300.0 | 3.43× faster |
| 2D vector unary plus | pre-existing rows | 425.6 | 123.9 | 3.44× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| count nonzero | 1,024 elements | 1,055.5 | 307.0 | 3.44× faster |
| 3D vector unary plus | pre-existing rows | 427.6 | 124.2 | 3.44× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,205.0 | 350.0 | 3.44× faster |
| eye | 32 × 32 | 1,657.0 | 481.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,840.0 | 1,110.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| Arguments: fromiter count | 512 Python integers | 9,040.0 | 2,610.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,890.5 | 545.0 | 3.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,900.0 | 1,700.0 | 3.47× faster |
| allclose | 1,024 elements | 21,278.5 | 6,129.5 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,250.0 | 1,800.0 | 3.47× faster |
| integer floor divide | 1,024 elements, int64 | 8,016.0 | 2,307.4 | 3.47× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.0 | 210.0 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,400.0 | 1,550.0 | 3.48× faster |
| Array method: sum | 1,024 elements | 950.6 | 272.4 | 3.49× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| divmod | 3 elements | 1,137.8 | 324.6 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 215.0 | 3.53× faster |
| fromiter | 1,024 elements | 17,649.5 | 4,988.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,750.0 | 3.54× faster |
| bincount | 1,024 elements | 1,519.5 | 428.5 | 3.55× faster |
| random.uniform | 1,024 elements | 9,219.5 | 2,597.5 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 954.9 | 268.4 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,141.0 | 2,285.6 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,600.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 972.9 | 272.8 | 3.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,640.0 | 740.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 4,000.0 | 3.57× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,040.0 | 570.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 995.7 | 277.8 | 3.58× faster |
| Array protocol: iter | 1,024 int64 elements | 32,805.0 | 9,130.5 | 3.59× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,200.0 | 3.60× faster |
| Arguments: index range | 8 × 3, float64 | 2,315.0 | 640.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| integer add | 1,024 elements, int64 | 1,122.8 | 309.5 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 1,900.0 | 3.63× faster |
| broadcast arrays | 1,024 elements | 1,347.5 | 371.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 991.2 | 272.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,650.0 | 3,200.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,000.7 | 274.4 | 3.65× faster |
| int64 | scalar 1,024 | 317.5 | 87.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,600.0 | 4,000.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,050.0 | 3,300.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 1,300.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,500.0 | 3.66× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,100.0 | 4,400.0 | 3.66× faster |
| Array method: any | 3 elements | 1,347.5 | 368.0 | 3.66× faster |
| sign | 1,024 elements | 1,561.4 | 426.1 | 3.66× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 210.0 | 3.67× faster |
| 2D vector negation | pre-existing rows | 437.8 | 119.3 | 3.67× faster |
| ix  | 1,024 elements | 2,396.0 | 652.6 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 999.9 | 271.9 | 3.68× faster |
| take | 3 elements | 986.5 | 268.0 | 3.68× faster |
| bitwise not | 1,024 elements | 1,020.9 | 277.3 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,011.4 | 274.7 | 3.68× faster |
| flatnonzero | 3 elements | 1,079.5 | 293.0 | 3.68× faster |
| bitwise invert | 1,024 elements | 1,020.6 | 277.0 | 3.68× faster |
| random.rand | 3 elements | 686.5 | 186.0 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,005.5 | 272.0 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,100.0 | 1,650.0 | 3.70× faster |
| int64 | scalar 3 | 318.0 | 86.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,950.0 | 3,500.0 | 3.70× faster |
| Output reuse: stack | 8 × 3, float64 | 2,630.0 | 710.0 | 3.70× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,040.6 | 280.9 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,030.1 | 278.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,400.0 | 3.71× faster |
| cumsum | 1,024 elements | 4,372.5 | 1,179.5 | 3.71× faster |
| broadcast arrays | 3 elements | 1,371.5 | 369.5 | 3.71× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,270.0 | 880.0 | 3.72× faster |
| stack | 1,024 elements | 3,164.8 | 851.1 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,900.0 | 3,200.0 | 3.72× faster |
| invert | 1,024 elements | 1,033.6 | 277.6 | 3.72× faster |
| amax | 1,024 elements | 1,575.8 | 422.2 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,700.0 | 3,400.0 | 3.74× faster |
| copysign | 1,024 elements | 2,864.5 | 766.5 | 3.74× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,209.6 | 323.6 | 3.74× faster |
| Output reuse: sum | 512 × 3, float64 | 7,460.0 | 1,995.0 | 3.74× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 967.4 | 258.7 | 3.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,160.0 | 310.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,600.0 | 3,900.0 | 3.74× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 430.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,000.0 | 3,200.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,000.0 | 3,200.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,048.7 | 279.6 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,004.4 | 267.5 | 3.75× faster |
| intp | scalar 3 | 325.5 | 86.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,690.0 | 1,510.0 | 3.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 2,600.0 | 3.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 2,600.0 | 3.77× faster |
| arange | 1,024 elements | 775.6 | 205.6 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,050.0 | 277.7 | 3.78× faster |
| intp | scalar 1,024 | 325.5 | 86.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 710.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,041.8 | 274.4 | 3.80× faster |
| clip | 1,024 elements | 2,652.3 | 698.3 | 3.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,500.0 | 2,500.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,750.0 | 3,600.0 | 3.82× faster |
| operator.xor | 1,024 elements | 1,225.5 | 320.7 | 3.82× faster |
| integer operator.add | 1,024 elements, int64 | 1,152.8 | 301.5 | 3.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,000.0 | 2,600.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 3,900.0 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,650.0 | 3.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 200.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| trace | 32 × 32 | 1,267.5 | 328.5 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,415.0 | 3,470.0 | 3.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,052.6 | 271.8 | 3.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,247.3 | 321.9 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,570.0 | 920.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| unique: return index | 512 elements | 16,425.0 | 4,230.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,655.0 | 940.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,000.0 | 1,800.0 | 3.89× faster |
| amin | 1,024 elements | 1,565.8 | 402.4 | 3.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 740.0 | 190.0 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,870.0 | 480.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 5,200.0 | 3.90× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,250.0 | 320.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,250.0 | 3.92× faster |
| eye | 2 × 2 | 1,445.0 | 368.5 | 3.92× faster |
| rollaxis | 1 × 3 | 731.5 | 186.5 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| diff | 1,024 elements | 2,890.5 | 735.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 900.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,450.0 | 2,900.0 | 3.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 205.0 | 3.95× faster |
| isneginf | 1,024 elements | 2,734.5 | 691.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 761.4 | 192.4 | 3.96× faster |
| 3D vector negation | pre-existing rows | 473.3 | 119.5 | 3.96× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,216.9 | 306.7 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,900.0 | 3,500.0 | 3.97× faster |
| ix  | 3 elements | 2,245.9 | 564.6 | 3.98× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,300.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,400.0 | 5,350.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 200.0 | 4.00× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,960.0 | 1,480.0 | 4.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,200.0 | 4.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 1,200.0 | 4.04× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 760.9 | 188.0 | 4.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,070.0 | 1,990.0 | 4.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,200.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,800.0 | 3,400.0 | 4.06× faster |
| identity | 32 × 32 | 2,233.5 | 549.5 | 4.06× faster |
| linalg.det | 32 × 32 | 11,068.0 | 2,722.2 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 635.1 | 156.1 | 4.07× faster |
| Arguments: take clip | 8 × 3, float64 | 1,180.0 | 290.0 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| cross | 1,024 × 3 | 25,580.0 | 6,277.7 | 4.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 5,200.0 | 4.09× faster |
| Array protocol: contains | 1,024 int64 elements | 2,241.8 | 548.5 | 4.09× faster |
| positive | 1,024 elements | 838.6 | 205.0 | 4.09× faster |
| searchsorted | 1,024 elements | 15,470.0 | 3,781.5 | 4.09× faster |
| integer operator.invert | 1,024 elements, int64 | 1,061.8 | 259.4 | 4.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,310.0 | 320.0 | 4.09× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,540.0 | 620.0 | 4.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,100.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,000.0 | 4.10× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,735.0 | 910.0 | 4.10× faster |
| determinant | 32 × 32 | 10,853.5 | 2,641.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 3D vector addition | existing row, tuple as right operand | 803.1 | 194.6 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.0 | 3,500.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| identity | 2 × 2 | 1,685.5 | 406.0 | 4.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,600.0 | 5,200.0 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 766.5 | 183.9 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,100.0 | 5,300.0 | 4.17× faster |
| full like | 3 elements | 1,129.0 | 270.0 | 4.18× faster |
| expand dims | 3 elements | 1,507.5 | 360.5 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,135.0 | 510.0 | 4.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 888.1 | 211.2 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 765.3 | 181.9 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 762.2 | 180.9 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,950.0 | 700.0 | 4.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 550.0 | 4.24× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,610.0 | 380.0 | 4.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,740.0 | 410.0 | 4.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,740.0 | 410.0 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,250.0 | 1,000.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 800.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,700.0 | 2,750.0 | 4.25× faster |
| integer divide | 3 elements, int64 | 981.6 | 230.6 | 4.26× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,620.0 | 380.0 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 804.9 | 188.8 | 4.26× faster |
| meshgrid | two 32-element vectors | 13,065.5 | 3,063.0 | 4.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,750.0 | 410.0 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 808.5 | 189.2 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,800.0 | 5,100.0 | 4.27× faster |
| integer true divide | 3 elements, int64 | 990.8 | 231.7 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,580.0 | 1,070.0 | 4.28× faster |
| distance | 1,024 elements | 3,474.1 | 811.5 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,850.0 | 5,100.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 800.8 | 186.8 | 4.29× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,630.0 | 380.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,100.0 | 4.29× faster |
| trace | 1 × 3 | 1,274.5 | 297.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,500.0 | 4.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 784.7 | 182.1 | 4.31× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 310.0 | 4.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,350.0 | 1,700.0 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 5,200.0 | 4.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,060.0 | 4.33× faster |
| degrees | 1,024 elements | 2,041.8 | 471.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| ravel multi index | 3 elements | 1,144.5 | 264.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 795.8 | 183.3 | 4.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,150.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,100.0 | 5,300.0 | 4.36× faster |
| rad2deg | 1,024 elements | 2,048.4 | 469.7 | 4.36× faster |
| expand dims | 1,024 elements | 1,520.0 | 348.5 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 803.9 | 183.6 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,900.0 | 5,000.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 650.0 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,800.0 | 5,200.0 | 4.38× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 789.5 | 179.6 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 770.6 | 175.3 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| stack | 3 elements | 2,391.3 | 543.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,050.0 | 5,000.0 | 4.41× faster |
| vecdot | 3 elements | 819.5 | 185.5 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.0 | 310.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,650.0 | 4.43× faster |
| rollaxis | 16 × 64 | 805.0 | 181.5 | 4.44× faster |
| 3D vector subtraction | existing row, tuple as left operand | 823.2 | 185.3 | 4.44× faster |
| integer positive | 1,024 elements, int64 | 910.4 | 204.9 | 4.44× faster |
| isposinf | 1,024 elements | 3,320.0 | 747.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,095.0 | 470.0 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,300.0 | 5,000.0 | 4.46× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,080.0 | 690.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,050.0 | 4.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,740.0 | 610.0 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| broadcast to | 3 elements | 2,397.5 | 532.5 | 4.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,345.0 | 1,630.0 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,700.0 | 4.53× faster |
| broadcast to | 1,024 elements | 2,395.0 | 526.5 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| full | 3 elements | 873.5 | 190.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| interp.unordered | 3 elements | 1,080.5 | 234.0 | 4.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,100.0 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.0 | 5,000.0 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,860.0 | 1,700.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 832.3 | 178.6 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 1,350.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,130.0 | 670.0 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,020.0 | 4.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 1,600.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,500.0 | 1,600.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,500.0 | 4.73× faster |
| all | 1,024 elements | 3,372.8 | 712.3 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,450.0 | 2,200.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,050.0 | 1,900.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,600.0 | 1,800.0 | 4.78× faster |
| where | 3 elements | 937.4 | 196.0 | 4.78× faster |
| broadcast shapes | 3 elements | 1,417.5 | 296.0 | 4.79× faster |
| prod | 1,024 elements | 2,557.5 | 534.0 | 4.79× faster |
| interp | 3 elements | 1,061.0 | 221.5 | 4.79× faster |
| broadcast shapes | 1,024 elements | 1,429.5 | 298.0 | 4.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,550.0 | 4,700.0 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 4,500.0 | 4.80× faster |
| flatnonzero | 1,024 elements | 4,856.5 | 1,011.0 | 4.80× faster |
| outer | 1,024 elements | 16,142.5 | 3,343.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,750.0 | 4,500.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| in-place bitwise or | 1,024 elements | 1,450.0 | 300.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 4,400.0 | 4.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 1,900.0 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 4,700.0 | 4.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 350.0 | 4.86× faster |
| full like | 1,024 elements | 1,467.5 | 302.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,250.0 | 4.88× faster |
| matmul | 3 elements | 949.9 | 194.5 | 4.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 1,900.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| repeat | 3 elements | 1,087.0 | 221.0 | 4.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,545.0 | 720.0 | 4.92× faster |
| searchsorted | 3 elements | 1,018.5 | 206.5 | 4.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,950.0 | 800.0 | 4.94× faster |
| nonzero | 1,024 elements | 4,840.0 | 978.5 | 4.95× faster |
| integer operator.positive | 1,024 elements, int64 | 945.5 | 190.6 | 4.96× faster |
| Output reuse: std | 512 × 3, float64 | 30,040.0 | 6,020.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| full | 1,024 elements | 1,183.0 | 236.0 | 5.01× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,830.0 | 1,960.0 | 5.02× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,380.0 | 1,660.0 | 5.05× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,055.0 | 2,180.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,350.0 | 5.11× faster |
| around | 1,024 elements | 1,660.5 | 324.0 | 5.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 660.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,650.0 | 900.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 32,331.0 | 6,257.3 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 550.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 2,648.0 | 509.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,390.0 | 650.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 1,150.0 | 5.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 900.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 510.0 | 5.25× faster |
| round | 1,024 elements | 1,565.8 | 297.6 | 5.26× faster |
| hstack | 1,024 elements | 2,530.9 | 480.9 | 5.26× faster |
| fabs | 1,024 elements | 2,672.0 | 505.5 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,490.0 | 660.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: var | 512 × 3, float64 | 29,840.0 | 5,630.0 | 5.30× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,885.0 | 1,855.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,350.0 | 5.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 800.0 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| integer operator.matmul | 3 elements, int64 | 914.9 | 170.0 | 5.38× faster |
| hypot | 1,024 elements | 5,319.4 | 986.7 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 3,900.0 | 5.41× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,300.0 | 5.41× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,750.0 | 5.42× faster |
| Arguments: unique equal nan | 512 elements | 13,485.0 | 2,480.0 | 5.44× faster |
| integer operator.true divide | 3 elements, int64 | 1,061.7 | 195.1 | 5.44× faster |
| Output reuse: round | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| Arguments: std correction | 512 × 3, float64 | 30,135.0 | 5,505.0 | 5.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,000.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,000.0 | 5.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,790.0 | 325.0 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 3,900.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 3,900.0 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 1,100.0 | 5.55× faster |
| argmax | 3 elements | 1,051.5 | 189.5 | 5.55× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,140.0 | 5,425.0 | 5.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 770.0 | 5.56× faster |
| Arguments: var correction | 512 × 3, float64 | 29,450.0 | 5,295.0 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,250.0 | 4,000.0 | 5.56× faster |
| Output reuse: mean | 512 × 3, float64 | 10,550.0 | 1,895.0 | 5.57× faster |
| meshgrid | two 3-element vectors | 11,652.0 | 2,081.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,085.0 | 5,540.0 | 5.61× faster |
| indices | 32 × 32 | 3,879.0 | 690.5 | 5.62× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,935.0 | 520.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 3,900.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| interp | 1,024 elements | 7,847.5 | 1,383.5 | 5.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,350.0 | 2,700.0 | 5.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,700.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,900.0 | 1,735.0 | 5.71× faster |
| random.randint | 1,024 elements | 12,130.0 | 2,118.5 | 5.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,655.0 | 5,000.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| sum | 1,024 elements | 1,708.4 | 295.0 | 5.79× faster |
| take | 1,024 elements | 4,535.0 | 782.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Array method: sum | 3 elements | 652.9 | 112.4 | 5.81× faster |
| 2D vector cross product | pre-existing rows | 486.7 | 83.7 | 5.81× faster |
| left shift | 1,024 elements | 1,636.0 | 281.3 | 5.82× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,015.0 | 5,270.0 | 5.89× faster |
| Output reuse: stack | 512 × 3, float64 | 8,300.0 | 1,410.0 | 5.89× faster |
| Arguments: take clip | 512 × 3, float64 | 6,300.0 | 1,070.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 180.0 | 5.89× faster |
| right shift | 1,024 elements | 2,020.2 | 342.9 | 5.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,365.0 | 740.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,850.0 | 1,500.0 | 5.90× faster |
| argsort | 3 elements, non-monotonic | 1,246.5 | 211.0 | 5.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,385.0 | 1,080.0 | 5.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,995.0 | 3,370.0 | 5.93× faster |
| split | 1,024 elements | 7,901.5 | 1,331.5 | 5.93× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,345.0 | 3,090.0 | 5.94× faster |
| deg2rad | 1,024 elements | 2,028.7 | 341.5 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,540.0 | 2,105.0 | 5.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,750.0 | 5.96× faster |
| radians | 1,024 elements | 2,027.5 | 338.7 | 5.99× faster |
| array split | 1,024 elements | 7,298.0 | 1,218.0 | 5.99× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,000.0 | 1,500.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,000.0 | 1,500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,700.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,000.0 | 6.00× faster |
| array split | 3 elements | 6,240.5 | 1,037.0 | 6.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,600.0 | 6.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,290.0 | 540.0 | 6.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,235.0 | 3,640.0 | 6.11× faster |
| split | 3 elements | 7,028.5 | 1,145.0 | 6.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,485.0 | 730.0 | 6.14× faster |
| ravel multi index | 1,024 elements | 6,135.0 | 993.5 | 6.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,545.0 | 1,220.0 | 6.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,370.0 | 1,030.0 | 6.18× faster |
| Array method: all | 3 elements | 1,344.8 | 217.4 | 6.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,600.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 200.0 | 6.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,800.0 | 6.21× faster |
| argmin | 3 elements | 1,137.5 | 183.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,350.0 | 1,500.0 | 6.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Array method: any | 1,024 elements | 2,368.0 | 378.5 | 6.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,980.0 | 955.0 | 6.26× faster |
| around | 3 elements | 1,172.0 | 187.0 | 6.27× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| operator.left shift | 1,024 elements | 1,677.6 | 266.2 | 6.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,350.0 | 2,900.0 | 6.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 3,000.0 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 2,470.0 | 390.0 | 6.33× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,990.0 | 2,050.0 | 6.34× faster |
| operator.matmul | 3 elements | 900.5 | 142.0 | 6.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,165.0 | 970.0 | 6.36× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,900.0 | 6.41× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,605.0 | 11,470.0 | 6.42× faster |
| Array method: mean | 3 elements | 2,286.0 | 354.0 | 6.46× faster |
| ones | 1,024 elements | 1,250.7 | 193.1 | 6.48× faster |
| operator.right shift | 1,024 elements | 2,107.7 | 325.2 | 6.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,530.0 | 4,385.0 | 6.51× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,290.0 | 11,410.0 | 6.51× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,880.0 | 900.0 | 6.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,990.0 | 610.0 | 6.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,900.0 | 1,050.0 | 6.57× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,750.0 | 2,700.0 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,615.0 | 700.0 | 6.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,995.0 | 1,970.0 | 6.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 2,150.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 1,100.0 | 6.64× faster |
| nansum | 1,024 elements, finite/NaN | 9,904.0 | 1,489.0 | 6.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,310.0 | 3,350.0 | 6.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 450.0 | 6.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,380.0 | 9,950.0 | 6.67× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 220.0 | 6.73× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,965.0 | 440.0 | 6.74× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 2,950.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| argwhere | 1,024 elements | 7,303.3 | 1,081.2 | 6.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,500.0 | 370.0 | 6.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,350.0 | 3,600.0 | 6.76× faster |
| array | 1,024 elements | 38,369.5 | 5,671.7 | 6.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 3,000.0 | 6.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,300.0 | 2,700.0 | 6.78× faster |
| inner | 3 elements | 911.0 | 134.0 | 6.80× faster |
| zeros like: dtype=int | 512 elements | 1,500.0 | 220.0 | 6.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 600.0 | 6.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 450.0 | 6.89× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,435.0 | 10,070.0 | 6.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,875.0 | 560.0 | 6.92× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,320.0 | 910.0 | 6.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,450.0 | 350.0 | 7.00× faster |
| Arguments: unique options | 512 elements | 32,865.0 | 4,655.0 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,630.0 | 230.0 | 7.09× faster |
| Output reuse: prod | 512 × 3, float64 | 6,960.0 | 980.0 | 7.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,330.0 | 3,420.0 | 7.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,770.0 | 670.0 | 7.12× faster |
| ones like | 3 elements | 1,339.0 | 188.0 | 7.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,900.0 | 1,100.0 | 7.18× faster |
| prod | 3 elements | 1,393.5 | 193.0 | 7.22× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,970.0 | 4,560.0 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,040.0 | 970.0 | 7.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| zeros like | 1,024 elements | 1,366.1 | 187.1 | 7.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,950.0 | 7.33× faster |
| Output reuse: sum | 8 × 3, float64 | 2,210.0 | 300.0 | 7.37× faster |
| sin | 1,024 elements | 4,249.7 | 576.8 | 7.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,250.0 | 440.0 | 7.39× faster |
| Output reuse: take | 8 × 3, float64 | 1,780.0 | 240.0 | 7.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 3,300.0 | 7.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,350.0 | 850.0 | 7.47× faster |
| cumsum | 3 elements | 1,633.0 | 218.5 | 7.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,290.0 | 440.0 | 7.48× faster |
| cos | 1,024 elements | 4,313.9 | 575.5 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 1,000.0 | 7.50× faster |
| indices | 2 × 2 | 2,590.5 | 345.0 | 7.51× faster |
| Arguments: interp period | 8 elements | 10,835.0 | 1,440.0 | 7.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,670.0 | 620.0 | 7.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,490.0 | 330.0 | 7.55× faster |
| ones like | 1,024 elements | 1,798.0 | 238.0 | 7.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,139.5 | 3,315.5 | 7.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 315,580.0 | 41,580.0 | 7.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,350.0 | 3,600.0 | 7.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,050.0 | 400.0 | 7.62× faster |
| round | 3 elements | 1,116.0 | 146.0 | 7.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean | 1,024 elements | 3,091.0 | 395.5 | 7.82× faster |
| Output reuse: prod | 8 × 3, float64 | 2,190.0 | 280.0 | 7.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 300.0 | 7.83× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,530.0 | 830.0 | 7.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,270.0 | 2,694.0 | 7.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,980.0 | 250.0 | 7.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 180.0 | 7.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,070.0 | 260.0 | 7.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,800.0 | 8.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,735.0 | 590.0 | 8.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,170.0 | 6,960.0 | 8.07× faster |
| ones | 3 elements | 969.4 | 119.6 | 8.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,030.0 | 250.0 | 8.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,250.0 | 400.0 | 8.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,220.0 | 6,900.0 | 8.15× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,450.0 | 300.0 | 8.17× faster |
| ptp | 3 elements | 2,425.5 | 295.5 | 8.21× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,220.0 | 270.0 | 8.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,460.0 | 420.0 | 8.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,200.0 | 8.25× faster |
| random.uniform | 3 elements | 1,984.0 | 239.5 | 8.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,100.0 | 8.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,660.0 | 200.0 | 8.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,455.0 | 7,350.0 | 8.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,370.0 | 640.0 | 8.39× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,425.0 | 3,370.0 | 8.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,400.0 | 400.0 | 8.50× faster |
| repeat | 1,024 elements | 7,124.5 | 837.5 | 8.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,570.0 | 6,990.0 | 8.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,840.0 | 6,840.0 | 8.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| clip | 3 elements | 2,268.4 | 262.9 | 8.63× faster |
| hstack | 3 elements | 1,819.9 | 210.4 | 8.65× faster |
| 3D vector dot product | pre-existing rows | 720.5 | 83.2 | 8.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,120.0 | 590.0 | 8.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,790.0 | 6,875.0 | 8.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,440.0 | 6,940.0 | 8.71× faster |
| 2D vector dot product | pre-existing rows | 716.1 | 82.1 | 8.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| any | 3 elements | 2,197.5 | 250.0 | 8.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,370.0 | 610.0 | 8.80× faster |
| zeros like | 3 elements | 1,117.3 | 126.8 | 8.81× faster |
| unique: return index | 8 elements | 5,440.0 | 615.0 | 8.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,815.0 | 6,740.0 | 8.87× faster |
| dot | 3 elements | 740.2 | 83.3 | 8.89× faster |
| outer | 3 elements | 2,284.5 | 256.0 | 8.92× faster |
| interp.periodic | 3 elements | 11,464.5 | 1,284.5 | 8.93× faster |
| Output reuse: any | 8 × 3, float64 | 2,410.0 | 270.0 | 8.93× faster |
| tile | 1,024 elements | 3,528.0 | 392.5 | 8.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,450.0 | 270.0 | 9.07× faster |
| linspace | 1,024 elements | 6,851.4 | 752.7 | 9.10× faster |
| isneginf | 3 elements | 1,545.0 | 169.5 | 9.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| diagflat | 32 elements | 4,743.0 | 511.5 | 9.27× faster |
| amin | 3 elements | 1,301.9 | 140.4 | 9.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,140.0 | 230.0 | 9.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| amax | 3 elements | 1,316.8 | 140.7 | 9.36× faster |
| Output reuse: take | 512 × 3, float64 | 6,060.0 | 640.0 | 9.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,320.0 | 560.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| linspace: dtype=int64 | 8 samples | 6,510.0 | 680.0 | 9.57× faster |
| linspace: dtype=float64 | 8 samples | 5,560.0 | 580.0 | 9.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,750.0 | 180.0 | 9.72× faster |
| var | 1,024 elements | 11,265.0 | 1,150.0 | 9.80× faster |
| std | 1,024 elements | 11,964.0 | 1,205.0 | 9.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,795.0 | 180.0 | 9.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 10,180.0 | 1,015.0 | 10.03× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,200.0 | 2,500.0 | 10.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,430.0 | 530.0 | 10.25× faster |
| sum | 3 elements | 1,389.8 | 135.0 | 10.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,250.0 | 2,060.0 | 10.32× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,800.0 | 2,500.0 | 10.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 300.0 | 10.33× faster |
| cumprod | 3 elements | 1,532.2 | 147.0 | 10.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,090.0 | 200.0 | 10.45× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,860.0 | 460.0 | 10.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,450.0 | 610.0 | 10.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,675.0 | 1,950.0 | 10.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,870.0 | 1,950.0 | 10.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,190.0 | 390.0 | 10.74× faster |
| arccos | 1,024 elements | 6,688.6 | 621.0 | 10.77× faster |
| squared length | 3 elements | 797.9 | 73.1 | 10.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 1,200.0 | 10.92× faster |
| linspace: dtype=bool | 8 samples | 6,030.0 | 550.0 | 10.96× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,530.0 | 230.0 | 11.00× faster |
| diagflat | 3 elements | 4,454.0 | 403.5 | 11.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,310.0 | 390.0 | 11.05× faster |
| 3D vector squared length | pre-existing rows | 797.7 | 72.1 | 11.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 1,200.0 | 11.08× faster |
| 2D vector squared length | pre-existing rows | 789.8 | 71.2 | 11.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,900.0 | 260.0 | 11.15× faster |
| tan | 1,024 elements | 6,793.9 | 606.9 | 11.19× faster |
| nansum | 3 elements, finite/NaN | 4,133.0 | 365.5 | 11.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 300.0 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,750.0 | 1,200.0 | 11.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.0 | 1,150.0 | 11.48× faster |
| unique: axis=0, return counts | 512 × 2 | 229,530.0 | 19,940.0 | 11.51× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,700.0 | 11.60× faster |
| linspace: retstep=True | 8 samples | 5,040.0 | 430.0 | 11.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,650.0 | 310.0 | 11.77× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,350.0 | 4,700.0 | 11.78× faster |
| mean | 3 elements | 2,657.5 | 225.5 | 11.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,670.0 | 310.0 | 11.84× faster |
| isposinf | 3 elements | 1,990.5 | 167.5 | 11.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,645.0 | 220.0 | 12.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,550.0 | 1,200.0 | 12.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,840.0 | 2,610.0 | 12.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,050.0 | 2,050.0 | 12.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| linspace: endpoint=False | 8 samples | 4,685.0 | 380.0 | 12.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,150.0 | 2,200.0 | 12.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 1,000.0 | 12.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 400.0 | 12.62× faster |
| unique: axis=0, return index | 512 × 2 | 253,130.0 | 20,000.0 | 12.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| unravel index | 1,024 elements | 15,405.0 | 1,207.5 | 12.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,190.0 | 560.0 | 12.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,300.0 | 13.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,040.0 | 310.0 | 13.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,500.0 | 1,800.0 | 13.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,920.0 | 1,290.0 | 13.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,755.0 | 20,550.0 | 13.13× faster |
| tile | 3 elements | 2,833.5 | 211.5 | 13.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,300.0 | 13.54× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,400.0 | 1,800.0 | 13.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 1,000.0 | 13.70× faster |
| any | 1,024 elements | 3,495.5 | 251.0 | 13.93× faster |
| all | 3 elements | 2,129.6 | 151.2 | 14.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,950.0 | 1,200.0 | 14.12× faster |
| distance | 3 elements | 1,979.3 | 139.2 | 14.22× faster |
| random.seed | seed value | 1,461.5 | 102.0 | 14.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 900.0 | 14.50× faster |
| 3D vector distance | pre-existing rows | 2,027.6 | 139.8 | 14.50× faster |
| 3D vector length (norm) | pre-existing rows | 1,325.4 | 91.3 | 14.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,965.0 | 1,765.0 | 14.71× faster |
| 2D vector length (norm) | pre-existing rows | 1,353.2 | 91.5 | 14.79× faster |
| squared distance | 3 elements | 1,328.3 | 89.6 | 14.82× faster |
| roll | 1,024 elements | 8,115.0 | 545.0 | 14.89× faster |
| 2D vector distance | pre-existing rows | 2,031.9 | 136.1 | 14.93× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,900.0 | 260.0 | 15.00× faster |
| argwhere | 3 elements | 2,278.3 | 151.4 | 15.05× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,255.0 | 3,890.0 | 15.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| Output reuse: mean | 8 × 3, float64 | 4,580.0 | 300.0 | 15.27× faster |
| 3D vector squared distance | pre-existing rows | 1,354.8 | 88.3 | 15.34× faster |
| 2D vector squared distance | pre-existing rows | 1,327.8 | 86.3 | 15.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,510.0 | 3,860.0 | 15.42× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,965.0 | 190.0 | 15.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 800.0 | 15.75× faster |
| linalg.det | 3 × 3 | 2,884.1 | 182.8 | 15.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,185.0 | 3,810.0 | 15.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,100.0 | 15.82× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,075.0 | 3,790.0 | 15.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,700.0 | 800.0 | 15.88× faster |
| determinant | 3 × 3 | 2,923.4 | 183.3 | 15.95× faster |
| random.randint | 3 elements | 4,697.0 | 294.0 | 15.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| Output reuse: var | 8 × 3, float64 | 11,580.0 | 720.0 | 16.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| linalg.norm | 3 elements | 1,599.9 | 97.9 | 16.34× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,440.0 | 210.0 | 16.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,350.0 | 800.0 | 16.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 300.0 | 17.00× faster |
| unique | 1,024 elements | 13,483.0 | 790.6 | 17.05× faster |
| Output reuse: std | 8 × 3, float64 | 12,150.0 | 700.0 | 17.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| normalize | 3 elements | 2,271.7 | 129.4 | 17.56× faster |
| roll | 3 elements | 7,400.0 | 416.0 | 17.79× faster |
| in-place mod | 1,024 elements | 8,900.0 | 500.0 | 17.80× faster |
| 3D vector normalization | pre-existing rows | 2,275.7 | 126.5 | 17.99× faster |
| unique: return counts | 8 elements | 9,540.0 | 530.0 | 18.00× faster |
| 2D vector normalization | pre-existing rows | 2,256.6 | 125.0 | 18.05× faster |
| nanmax | 3 elements, finite/NaN | 2,847.0 | 156.0 | 18.25× faster |
| nanmin | 3 elements, finite/NaN | 2,860.0 | 153.5 | 18.63× faster |
| Output reuse: any | 512 × 3, float64 | 9,220.0 | 490.0 | 18.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,450.0 | 600.0 | 19.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,550.0 | 600.0 | 19.25× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,050.0 | 2,940.0 | 19.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,990.0 | 300.0 | 19.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,050.0 | 600.0 | 20.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,170.0 | 3,610.0 | 20.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,705.0 | 750.0 | 20.94× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,660.0 | 880.0 | 21.20× faster |
| linspace | 3 elements | 5,615.3 | 263.7 | 21.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,800.0 | 600.0 | 21.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,800.0 | 600.0 | 21.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,700.0 | 530.0 | 22.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,750.0 | 2,525.0 | 22.08× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,820.0 | 215.0 | 22.42× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,045.0 | 3,340.0 | 22.47× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,085.0 | 2,490.0 | 22.52× faster |
| Arguments: unique equal nan | 8 elements | 9,695.0 | 430.0 | 22.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,950.0 | 660.0 | 22.65× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,760.0 | 3,565.0 | 22.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,195.0 | 2,515.0 | 22.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,700.0 | 600.0 | 22.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,800.0 | 600.0 | 23.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,115.0 | 3,500.0 | 23.18× faster |
| Arguments: unique options | 8 elements | 18,225.0 | 750.0 | 24.30× faster |
| Arguments: var correction | 8 × 3, float64 | 11,780.0 | 480.0 | 24.54× faster |
| Array protocol: contains | 3 int64 elements | 1,717.5 | 69.1 | 24.86× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,685.0 | 490.0 | 25.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,805.0 | 430.0 | 27.45× faster |
| Arguments: std correction | 8 × 3, float64 | 12,380.0 | 450.0 | 27.51× faster |
| unique | 3 elements | 7,500.0 | 265.3 | 28.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,405.0 | 430.0 | 28.85× faster |
| isclose | 3 elements | 14,683.0 | 418.0 | 35.13× faster |
| std | 3 elements | 9,979.0 | 223.5 | 44.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,195.0 | 900.0 | 46.88× faster |
| unique: axis=0, return index | 8 × 2 | 32,475.0 | 640.0 | 50.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,315.0 | 930.0 | 54.10× faster |
| var | 3 elements | 9,118.5 | 165.0 | 55.26× faster |
| unique: axis=0, return counts | 8 × 2 | 38,430.0 | 650.0 | 59.12× faster |
| allclose | 3 elements | 16,598.5 | 258.5 | 64.21× faster |
| cross | 3 elements | 16,746.5 | 138.2 | 121.18× faster |
| 3D vector cross product | pre-existing rows | 17,443.0 | 138.8 | 125.67× faster |
| Array protocol: repr | 3 int64 elements | 21,533.0 | 107.2 | 200.87× faster |
| coplanar | 4 points | 22,786.0 | 70.5 | 323.21× faster |
| coplanar | 1,024 points | 1,435,968.0 | 2,205.0 | 651.23× faster |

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
