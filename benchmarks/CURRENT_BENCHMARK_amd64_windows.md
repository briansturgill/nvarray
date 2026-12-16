# nvarray full benchmark (amd64, windows)

**2026-12-16 14:09 Mountain Standard Time** · **4002 benchmark measurements** · **2001 NumPy comparisons**

nvarray faster than NumPy: **1997/2001**
Median nvarray vs NumPy: **3.50× faster** · Average nvarray vs NumPy: **5.59× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 95.5 | 1.04× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,070.0 | 25,970.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 96.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 25,485.0 | 25,610.0 | 1.00× slower |
| Output reuse: arcsin | 512 × 3, float64 | 8,910.0 | 8,830.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.9 | 52.4 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 18,260.0 | 18,070.0 | 1.01× faster |
| asarray | 3 elements | 96.0 | 95.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,400.0 | 11,250.0 | 1.01× faster |
| asarray | 1,024 elements | 96.0 | 94.5 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,730.0 | 8,550.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 53.8 | 52.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,100.0 | 9,520.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,731.0 | 6,285.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: floor | 512 × 3, float64 | 770.0 | 715.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 107.5 | 99.7 | 1.08× faster |
| log | 1,024 elements | 5,582.0 | 5,116.0 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,575.0 | 6,940.0 | 1.09× faster |
| log1p | 1,024 elements | 7,678.5 | 7,013.5 | 1.09× faster |
| expm1 | 1,024 elements | 6,410.0 | 5,815.5 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,600.0 | 12,330.0 | 1.10× faster |
| Output reuse: log | 512 × 3, float64 | 7,950.0 | 7,180.0 | 1.11× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,475.0 | 7,645.0 | 1.11× faster |
| Output reuse: ceil | 512 × 3, float64 | 780.0 | 700.0 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 252.2 | 224.6 | 1.12× faster |
| sinh | 1,024 elements | 8,790.0 | 7,801.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,059.5 | 81,651.5 | 1.13× faster |
| log2 | 1,024 elements | 9,265.5 | 8,210.0 | 1.13× faster |
| Array method: tolist | 3 elements | 144.4 | 127.9 | 1.13× faster |
| log10 | 1,024 elements | 6,038.0 | 5,341.0 | 1.13× faster |
| sin out | 512 elements | 2,930.0 | 2,590.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,450.0 | 8,350.0 | 1.13× faster |
| arcsinh | 1,024 elements | 19,018.0 | 16,797.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,111.0 | 67,698.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 331.6 | 282.3 | 1.17× faster |
| Array method: transpose | 1,024 elements | 243.0 | 206.5 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,673.0 | 59,029.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,095.5 | 47,895.5 | 1.19× faster |
| Array method: tolist | 1,024 elements | 18,485.0 | 15,435.0 | 1.20× faster |
| exp | 1,024 elements | 5,748.5 | 4,799.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,718.9 | 2,264.9 | 1.20× faster |
| Output reuse: exp | 512 × 3, float64 | 8,560.0 | 7,090.0 | 1.21× faster |
| Array method: transpose | 3 elements | 249.5 | 206.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 216.0 | 178.0 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| Output reuse: trunc | 512 × 3, float64 | 785.0 | 640.0 | 1.23× faster |
| Output reuse: tan | 512 × 3, float64 | 6,690.0 | 5,450.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arctan | 1,024 elements | 6,070.5 | 4,872.5 | 1.25× faster |
| Array method: reshape | 1,024 elements | 221.1 | 176.9 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,770.0 | 9,960.0 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,865.0 | 9,930.0 | 1.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,720.0 | 3,590.0 | 1.31× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,650.0 | 2,000.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.5 | 131.5 | 1.34× faster |
| fmax | 1,024 elements | 875.0 | 643.5 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,610.0 | 1,170.0 | 1.38× faster |
| Array method: reshape | 3 elements | 223.7 | 161.4 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,307.2 | 2,357.9 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| float64 | scalar 1,024 | 131.0 | 92.0 | 1.42× faster |
| sqrt | 1,024 elements | 1,219.9 | 855.5 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 131.5 | 92.0 | 1.43× faster |
| Output reuse: sin | 512 × 3, float64 | 5,020.0 | 3,500.0 | 1.43× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 600.0 | 410.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 620.0 | 420.0 | 1.48× faster |
| Output reuse: divide | 512 × 3, float64 | 1,360.0 | 920.0 | 1.48× faster |
| pow | 3 elements | 483.4 | 324.4 | 1.49× faster |
| power | 3 elements | 485.7 | 324.2 | 1.50× faster |
| add | 3 elements | 441.0 | 294.3 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 1,250.0 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| trunc | 1,024 elements | 762.0 | 498.5 | 1.53× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 1,170.0 | 750.0 | 1.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,620.0 | 1,675.0 | 1.56× faster |
| iterable | 3 elements | 138.5 | 88.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| iterable | 1,024 elements | 140.5 | 88.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| multiply | 3 elements | 436.7 | 272.6 | 1.60× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 660.0 | 1.62× faster |
| divide | 1,024 elements | 1,097.1 | 672.7 | 1.63× faster |
| Array method: ravel | 1,024 elements | 154.7 | 94.7 | 1.63× faster |
| maximum | 1,024 elements | 790.1 | 483.1 | 1.64× faster |
| floor | 1,024 elements | 728.3 | 444.5 | 1.64× faster |
| sqrt out | 512 elements | 825.0 | 500.0 | 1.65× faster |
| isfinite | 1,024 elements | 741.5 | 448.5 | 1.65× faster |
| Array method: ravel | 3 elements | 156.5 | 94.2 | 1.66× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 335.0 | 1.67× faster |
| remainder | 3 elements | 477.4 | 284.1 | 1.68× faster |
| trunc | 3 elements | 410.0 | 243.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 980.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 600.0 | 1.70× faster |
| fmin | 1,024 elements | 916.5 | 535.5 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,453.2 | 847.7 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| ceil | 1,024 elements | 748.3 | 434.3 | 1.72× faster |
| fmin.different | 1,024 elements | 855.5 | 496.5 | 1.72× faster |
| subtract | 3 elements | 468.3 | 271.4 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,031.7 | 596.6 | 1.73× faster |
| mod | 3 elements | 494.1 | 285.5 | 1.73× faster |
| integer divide | 1,024 elements, int64 | 2,607.8 | 1,497.8 | 1.74× faster |
| Output reuse: remainder | 512 × 3, float64 | 21,160.0 | 12,150.0 | 1.74× faster |
| negative | 1,024 elements | 676.1 | 388.0 | 1.74× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,200.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,808.7 | 3,869.0 | 1.76× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,570.0 | 885.0 | 1.77× faster |
| integer true divide | 1,024 elements, int64 | 2,664.3 | 1,500.5 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,110.0 | 620.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| minimum | 1,024 elements | 844.4 | 470.9 | 1.79× faster |
| 3D vector addition | pre-existing rows | 467.0 | 260.3 | 1.79× faster |
| interp.periodic | 1,024 elements | 50,729.0 | 28,248.5 | 1.80× faster |
| integer abs | 1,024 elements, int64 | 1,080.3 | 600.3 | 1.80× faster |
| true divide | 1,024 elements | 1,017.4 | 565.0 | 1.80× faster |
| absolute | 1,024 elements | 703.1 | 390.3 | 1.80× faster |
| fabs | 3 elements | 403.5 | 223.5 | 1.81× faster |
| 2D vector addition | pre-existing rows | 465.7 | 257.6 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,650.0 | 13,540.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 825.2 | 453.2 | 1.82× faster |
| nvarray | 3 elements | 203.0 | 111.0 | 1.83× faster |
| empty like | 3 elements | 332.5 | 181.5 | 1.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,677.5 | 1,461.3 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 481.0 | 262.4 | 1.83× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,049.0 | 2,207.8 | 1.83× faster |
| Output reuse: isfinite | 512 × 3, float64 | 680.0 | 370.0 | 1.84× faster |
| zeros | 3 elements | 202.8 | 110.3 | 1.84× faster |
| abs | 1,024 elements | 704.5 | 382.8 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,725.0 | 13,430.0 | 1.84× faster |
| Array method: max | 1,024 elements | 916.5 | 496.3 | 1.85× faster |
| ndim | 3 elements | 209.0 | 113.0 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,129.8 | 610.3 | 1.85× faster |
| zeros | 1,024 elements | 343.0 | 184.9 | 1.86× faster |
| ndim | 1,024 elements | 210.0 | 113.0 | 1.86× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| mod | 1,024 elements | 14,959.5 | 8,023.8 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 470.0 | 251.7 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 400.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,480.0 | 1,320.0 | 1.88× faster |
| logical and | 1,024 elements | 1,589.9 | 845.4 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 3,699.1 | 1,962.8 | 1.88× faster |
| remainder | 1,024 elements | 14,897.0 | 7,903.1 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 470.4 | 247.6 | 1.90× faster |
| size | 3 elements | 249.0 | 131.0 | 1.90× faster |
| size | 1,024 elements | 249.0 | 131.0 | 1.90× faster |
| less equal | 1,024 elements | 723.4 | 380.5 | 1.90× faster |
| empty | 3 elements | 202.9 | 106.7 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,725.0 | 13,520.0 | 1.90× faster |
| floor divide | 3 elements | 506.4 | 265.4 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 2,177.2 | 1,138.4 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| normalize | 1,024 elements | 3,097.8 | 1,617.8 | 1.91× faster |
| Array method: min | 1,024 elements | 927.3 | 484.1 | 1.92× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,180.2 | 1,132.3 | 1.93× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,970.0 | 2,580.0 | 1.93× faster |
| fromiter | 3 elements | 633.0 | 328.0 | 1.93× faster |
| arcsinh | 3 elements | 462.0 | 239.0 | 1.93× faster |
| Output reuse: negative | 512 × 3, float64 | 795.0 | 410.0 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 476.3 | 244.7 | 1.95× faster |
| not equal | 1,024 elements | 729.1 | 374.3 | 1.95× faster |
| Array method: astype | 1,024 elements | 1,073.7 | 550.5 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| isscalar | 3 elements | 650.0 | 332.5 | 1.95× faster |
| isscalar | 1,024 elements | 650.0 | 332.0 | 1.96× faster |
| integer add | 3 elements, int64 | 427.7 | 217.3 | 1.97× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,800.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,440.0 | 1,230.0 | 1.98× faster |
| Output reuse: rint | 512 × 3, float64 | 775.0 | 390.0 | 1.99× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,896.5 | 4,469.0 | 1.99× faster |
| sinh | 3 elements | 432.5 | 217.0 | 1.99× faster |
| multiply | 1,024 elements | 798.5 | 400.3 | 1.99× faster |
| expm1 | 3 elements | 427.0 | 214.0 | 2.00× faster |
| rad2deg | 3 elements | 385.6 | 193.2 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 710.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| greater equal | 1,024 elements | 705.5 | 352.1 | 2.00× faster |
| integer multiply | 3 elements, int64 | 435.6 | 216.9 | 2.01× faster |
| Output reuse: multiply | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| signbit | 1,024 elements | 684.0 | 338.0 | 2.02× faster |
| integer operator.power | 1,024 elements, int64 | 2,279.2 | 1,120.5 | 2.03× faster |
| log1p | 3 elements | 409.0 | 201.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,500.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,100.0 | 2,500.0 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,500.0 | 735.0 | 2.04× faster |
| subtract | 1,024 elements | 827.6 | 405.0 | 2.04× faster |
| frombuffer.writable | 3 elements | 269.0 | 131.5 | 2.05× faster |
| arctan | 3 elements | 402.0 | 196.5 | 2.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 850.0 | 415.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,850.0 | 9,200.0 | 2.05× faster |
| Output reuse: square | 512 × 3, float64 | 780.0 | 380.0 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 261.0 | 127.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| logical xor | 3 elements | 432.0 | 210.1 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,980.0 | 2,420.0 | 2.06× faster |
| greater | 1,024 elements | 713.8 | 346.7 | 2.06× faster |
| Output reuse: amax | 512 × 3, float64 | 14,400.0 | 6,990.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: subtract | 512 × 3, float64 | 980.0 | 475.0 | 2.06× faster |
| less | 1,024 elements | 729.3 | 353.4 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 970.0 | 470.0 | 2.06× faster |
| array | 3 elements | 385.2 | 186.3 | 2.07× faster |
| sin out | 8 elements | 435.0 | 210.0 | 2.07× faster |
| Output reuse: logical not | 8 × 3, float64 | 435.0 | 210.0 | 2.07× faster |
| Output reuse: greater | 512 × 3, float64 | 870.0 | 420.0 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 9,400.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| equal | 1,024 elements | 789.8 | 380.2 | 2.08× faster |
| bitwise or | 3 elements | 472.1 | 227.2 | 2.08× faster |
| power | 1,024 elements | 17,825.0 | 8,558.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 695.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,200.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| pow | 1,024 elements | 17,878.5 | 8,560.4 | 2.09× faster |
| left shift | 3 elements | 433.6 | 207.4 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,856.7 | 2,801.3 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,700.0 | 2.09× faster |
| log2 | 3 elements | 438.0 | 209.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,450.0 | 2,600.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 3,100.0 | 2.10× faster |
| log | 3 elements | 417.5 | 199.0 | 2.10× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| arcsin | 3 elements | 438.0 | 207.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| square | 3 elements | 409.0 | 193.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| right shift | 3 elements | 441.6 | 208.7 | 2.12× faster |
| empty | 1,024 elements | 245.6 | 116.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| matmul | 1,024 elements | 1,025.8 | 484.4 | 2.12× faster |
| nvarray | 1,024 elements | 352.6 | 166.3 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,450.0 | 8,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,650.0 | 2.12× faster |
| arctan2 | 1,024 elements | 14,976.0 | 7,053.2 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,150.0 | 12,300.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| log10 | 3 elements | 427.5 | 200.5 | 2.13× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| deg2rad | 3 elements | 385.8 | 179.8 | 2.15× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,740.0 | 810.0 | 2.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,900.0 | 1,350.0 | 2.15× faster |
| integer less | 1,024 elements, int64 | 783.9 | 364.8 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 9,200.0 | 2.15× faster |
| bitwise and | 3 elements | 457.0 | 212.2 | 2.15× faster |
| integer subtract | 3 elements, int64 | 434.3 | 201.6 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| radians | 3 elements | 399.6 | 185.0 | 2.16× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| exp | 3 elements | 440.0 | 203.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 476.7 | 219.6 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 456.9 | 210.3 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 3,000.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| degrees | 3 elements | 384.4 | 175.4 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 810.9 | 370.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 12,000.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| integer power | 3 elements, int64 | 429.7 | 195.6 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 12,100.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| integer pow | 3 elements, int64 | 433.3 | 196.6 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 12,100.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 8,600.0 | 2.21× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 430.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,800.0 | 12,100.0 | 2.21× faster |
| Output reuse: amin | 512 × 3, float64 | 14,875.0 | 6,710.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,600.0 | 2.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,620.0 | 730.0 | 2.22× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,430.5 | 15,510.5 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer less equal | 1,024 elements, int64 | 810.8 | 364.2 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,200.0 | 8,600.0 | 2.23× faster |
| logical or | 3 elements | 463.1 | 207.4 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 850.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| integer greater equal | 1,024 elements, int64 | 811.8 | 362.9 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 812.1 | 361.9 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| arctan2 | 3 elements | 513.7 | 227.1 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,855.0 | 820.0 | 2.26× faster |
| Output reuse: equal | 512 × 3, float64 | 860.0 | 380.0 | 2.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 860.0 | 380.0 | 2.26× faster |
| isinf | 1,024 elements | 723.5 | 319.5 | 2.26× faster |
| integer remainder | 1,024 elements, int64 | 8,121.5 | 3,579.9 | 2.27× faster |
| integer remainder | 3 elements, int64 | 449.0 | 197.3 | 2.28× faster |
| integer less | 3 elements, int64 | 440.5 | 193.4 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D vector component-wise division | pre-existing rows | 490.1 | 214.7 | 2.28× faster |
| integer mod | 1,024 elements, int64 | 8,234.1 | 3,596.2 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| bitwise xor | 3 elements | 475.6 | 207.1 | 2.30× faster |
| integer less equal | 3 elements, int64 | 434.1 | 189.0 | 2.30× faster |
| Output reuse: not equal | 512 × 3, float64 | 850.0 | 370.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 11,400.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 452.4 | 196.8 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,750.0 | 11,200.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 437.5 | 190.0 | 2.30× faster |
| cumprod | 1,024 elements | 5,135.6 | 2,229.8 | 2.30× faster |
| equal | 3 elements | 475.9 | 206.2 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,270.3 | 3,575.0 | 2.31× faster |
| Array method: copy | 3 elements | 304.5 | 131.5 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| dot | 1,024 elements | 849.4 | 366.7 | 2.32× faster |
| integer not equal | 3 elements, int64 | 440.6 | 190.2 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 510.0 | 220.0 | 2.32× faster |
| frombuffer | 1,024 elements | 277.0 | 119.0 | 2.33× faster |
| where(condition): 2d | 512 × 2 | 6,105.0 | 2,620.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,250.0 | 11,200.0 | 2.34× faster |
| copysign | 3 elements | 450.0 | 192.0 | 2.34× faster |
| Array method: astype | 3 elements | 384.4 | 163.9 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,850.0 | 2.35× faster |
| Output reuse: less | 512 × 3, float64 | 870.0 | 370.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| where(condition): 1d | 8 elements | 400.0 | 170.0 | 2.35× faster |
| less | 3 elements | 445.5 | 189.1 | 2.36× faster |
| less equal | 3 elements | 448.5 | 190.3 | 2.36× faster |
| greater equal | 3 elements | 447.6 | 189.9 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 700.0 | 2.36× faster |
| floor | 3 elements | 397.6 | 168.6 | 2.36× faster |
| not equal | 3 elements | 461.1 | 195.4 | 2.36× faster |
| integer greater | 3 elements, int64 | 441.8 | 187.2 | 2.36× faster |
| floor divide | 1,024 elements | 15,043.0 | 6,369.9 | 2.36× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 220.0 | 2.36× faster |
| integer negative | 1,024 elements, int64 | 682.6 | 288.6 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 444.4 | 187.0 | 2.38× faster |
| around.decimals | 3 elements | 2,572.5 | 1,082.0 | 2.38× faster |
| frombuffer | 3 elements | 281.0 | 118.0 | 2.38× faster |
| operator.matmul | 1,024 elements | 1,032.0 | 433.0 | 2.38× faster |
| nanmin | 1,024 elements, finite/NaN | 3,379.5 | 1,416.0 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: floor | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Array method: flatten | 3 elements | 308.5 | 129.1 | 2.39× faster |
| where(condition): 2d | 8 × 2 | 670.0 | 280.0 | 2.39× faster |
| argmax | 1,024 elements | 1,335.5 | 558.0 | 2.39× faster |
| hypot | 3 elements | 436.9 | 182.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| nanmax | 1,024 elements, finite/NaN | 3,446.5 | 1,433.5 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,050.0 | 2,100.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,600.0 | 7,300.0 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 470.9 | 195.3 | 2.41× faster |
| ceil | 3 elements | 394.5 | 163.4 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 950.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| greater | 3 elements | 455.8 | 187.6 | 2.43× faster |
| integer divmod | 3 elements, int64 | 1,098.1 | 450.8 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer equal | 1,024 elements, int64 | 762.0 | 311.3 | 2.45× faster |
| round.decimals | 3 elements | 2,592.0 | 1,057.5 | 2.45× faster |
| column stack | 1,024 elements | 3,561.0 | 1,451.0 | 2.45× faster |
| copy | 3 elements | 510.0 | 207.5 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,300.0 | 2.46× faster |
| signbit | 3 elements | 425.0 | 172.5 | 2.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,530.0 | 620.0 | 2.47× faster |
| rint | 1,024 elements | 764.5 | 309.5 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer not equal | 1,024 elements, int64 | 800.5 | 323.9 | 2.47× faster |
| reshape | 1,024 elements | 718.5 | 290.5 | 2.47× faster |
| inner | 1,024 elements | 1,046.5 | 423.0 | 2.47× faster |
| transpose | 1 × 3 | 396.0 | 160.0 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 477.4 | 192.5 | 2.48× faster |
| count nonzero | 3 elements | 319.0 | 128.5 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 393.5 | 158.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,450.0 | 10,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,174.5 | 468.6 | 2.51× faster |
| integer operator.less | 1,024 elements, int64 | 865.5 | 345.2 | 2.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,430.0 | 570.0 | 2.51× faster |
| interp.unordered | 1,024 elements | 38,059.0 | 15,159.5 | 2.51× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,440.0 | 1,370.0 | 2.51× faster |
| isfinite | 3 elements | 437.0 | 174.0 | 2.51× faster |
| Arguments: searchsorted right | 512 elements | 1,080.0 | 430.0 | 2.51× faster |
| isnan | 3 elements | 392.0 | 156.0 | 2.51× faster |
| logical and | 3 elements | 454.3 | 179.9 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,800.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,050.0 | 8,300.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| operator.floordiv | 3 elements | 498.1 | 195.5 | 2.55× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,076.0 | 1,206.0 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,550.0 | 1,390.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 8,300.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| isinf | 3 elements | 400.0 | 156.5 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 10,400.0 | 2.57× faster |
| squared length | 1,024 elements | 909.4 | 353.9 | 2.57× faster |
| operator.right shift | 3 elements | 477.6 | 185.8 | 2.57× faster |
| logical or | 1,024 elements | 1,599.4 | 622.1 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| rint | 3 elements | 441.0 | 171.5 | 2.57× faster |
| logical not | 1,024 elements | 1,179.2 | 458.3 | 2.57× faster |
| operator.left shift | 3 elements | 479.3 | 186.2 | 2.57× faster |
| integer operator.less equal | 1,024 elements, int64 | 923.7 | 358.4 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 530.0 | 2.58× faster |
| fmin | 3 elements | 465.5 | 179.5 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.0 | 7,400.0 | 2.59× faster |
| tan | 3 elements | 407.5 | 157.0 | 2.60× faster |
| integer operator.greater | 1,024 elements, int64 | 888.4 | 341.8 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 888.6 | 341.3 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 481.7 | 184.8 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 10,000.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,145.0 | 820.0 | 2.62× faster |
| arccos | 3 elements | 402.1 | 153.6 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,250.0 | 6,950.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,800.0 | 10,200.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,750.0 | 2.63× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,345.0 | 1,650.0 | 2.63× faster |
| maximum | 3 elements | 449.4 | 170.6 | 2.63× faster |
| sin | 3 elements | 429.1 | 162.8 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 442.2 | 167.6 | 2.64× faster |
| invert | 3 elements | 401.6 | 151.8 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| concatenate | 3 elements | 789.0 | 298.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 7,700.0 | 2.65× faster |
| atleast 1d | 1,024 elements | 301.0 | 113.5 | 2.65× faster |
| result type | 3 elements | 217.2 | 81.8 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 7,700.0 | 2.66× faster |
| minimum | 3 elements | 451.1 | 169.8 | 2.66× faster |
| isnan | 1,024 elements | 643.5 | 242.0 | 2.66× faster |
| result type | 1,024 elements | 222.2 | 83.5 | 2.66× faster |
| bitwise not | 3 elements | 384.6 | 144.5 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,450.0 | 4,300.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| fmax | 3 elements | 464.0 | 174.0 | 2.67× faster |
| atleast 1d | 3 elements | 303.0 | 113.5 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 9,800.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 478.4 | 178.7 | 2.68× faster |
| bitwise invert | 3 elements | 388.1 | 144.9 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| logical xor | 1,024 elements | 2,132.9 | 793.7 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,850.0 | 1,800.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 6,900.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.0 | 9,700.0 | 2.70× faster |
| shape | 3 elements | 239.5 | 88.5 | 2.71× faster |
| shape | 1,024 elements | 239.5 | 88.5 | 2.71× faster |
| Arguments: interp period | 512 elements | 21,155.0 | 7,810.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 470.0 | 173.5 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,550.0 | 2.71× faster |
| operator.xor | 3 elements | 478.9 | 176.5 | 2.71× faster |
| reshape | 3 elements | 730.0 | 269.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,100.0 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,365.0 | 870.0 | 2.72× faster |
| integer operator.remainder | 3 elements, int64 | 487.1 | 179.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 9,700.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 440.5 | 161.6 | 2.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 475.3 | 174.3 | 2.73× faster |
| nonzero | 3 elements | 629.0 | 230.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,200.0 | 9,600.0 | 2.73× faster |
| Array method: flatten | 1,024 elements | 531.8 | 194.6 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| integer abs | 3 elements, int64 | 398.3 | 145.5 | 2.74× faster |
| Arguments: bincount weights | 8 elements | 630.0 | 230.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 446.3 | 162.7 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 453.0 | 165.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 475.0 | 173.0 | 2.75× faster |
| diagonal | 1 × 3 | 735.5 | 267.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Array method: copy | 1,024 elements | 542.1 | 197.0 | 2.75× faster |
| integer operator.negative | 1,024 elements, int64 | 746.8 | 271.3 | 2.75× faster |
| concatenate | 1,024 elements | 1,316.0 | 478.0 | 2.75× faster |
| atleast 2d | 1,024 elements | 555.0 | 201.5 | 2.75× faster |
| squared distance | 1,024 elements | 1,895.5 | 686.4 | 2.76× faster |
| integer negative | 3 elements, int64 | 407.1 | 147.4 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 1,700.0 | 2.76× faster |
| atleast 2d | 3 elements | 556.0 | 201.0 | 2.77× faster |
| cos | 3 elements | 400.2 | 144.6 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 650.0 | 2.77× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| integer absolute | 3 elements, int64 | 395.9 | 142.8 | 2.77× faster |
| bincount | 3 elements | 421.5 | 152.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| divmod | 1,024 elements | 14,501.0 | 5,211.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 355.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 4,300.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,100.0 | 750.0 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,725.0 | 970.0 | 2.81× faster |
| unravel index | 3 elements | 926.0 | 329.5 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,850.0 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 1,900.0 | 2.82× faster |
| transpose | 16 × 64 | 450.0 | 159.5 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| integer positive | 3 elements, int64 | 397.4 | 140.2 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 491.0 | 173.0 | 2.84× faster |
| diagonal | 32 × 32 | 761.0 | 268.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 235.0 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 485.1 | 170.0 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 4,100.0 | 2.85× faster |
| positive | 3 elements | 388.3 | 135.9 | 2.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 843.0 | 294.8 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 483.1 | 168.9 | 2.86× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,150.0 | 400.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 479.5 | 166.3 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 479.8 | 166.2 | 2.89× faster |
| square | 1,024 elements | 749.5 | 259.5 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 715.0 | 2.90× faster |
| integer operator.equal | 1,024 elements, int64 | 845.2 | 291.3 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,550.0 | 2.90× faster |
| 2D vector absolute value | pre-existing rows | 405.4 | 139.6 | 2.90× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,630.0 | 2,280.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| abs | 3 elements | 394.7 | 135.2 | 2.92× faster |
| array equal | 3 elements | 1,486.5 | 507.5 | 2.93× faster |
| empty like | 1,024 elements | 508.5 | 173.5 | 2.93× faster |
| add | 1,024 elements | 869.2 | 296.5 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| integer subtract | 1,024 elements, int64 | 1,152.8 | 391.7 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,800.0 | 2.94× faster |
| true divide | 3 elements | 427.9 | 145.0 | 2.95× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 410.5 | 138.7 | 2.96× faster |
| absolute | 3 elements | 404.1 | 136.0 | 2.97× faster |
| divide | 3 elements | 447.1 | 149.5 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| random.rand | 1,024 elements | 7,254.5 | 2,418.0 | 3.00× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,420.5 | 472.1 | 3.01× faster |
| sqrt | 3 elements | 420.7 | 139.6 | 3.01× faster |
| array equal | 1,024 elements | 2,057.5 | 682.0 | 3.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,450.0 | 480.0 | 3.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,600.0 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 6,005.0 | 1,970.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| flip | 1,024 elements | 483.0 | 158.0 | 3.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,475.0 | 1,460.0 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,100.0 | 1,010.0 | 3.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,475.0 | 480.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,150.0 | 2,000.0 | 3.08× faster |
| Output reuse: sum | 512 × 3, float64 | 6,765.0 | 2,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,300.0 | 3.08× faster |
| bool | scalar 1,024 | 277.0 | 90.0 | 3.08× faster |
| bool | scalar 3 | 284.0 | 92.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,660.0 | 1,180.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| flip | 3 elements | 489.5 | 157.5 | 3.11× faster |
| negative | 3 elements | 405.8 | 130.5 | 3.11× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: maximum | 8 × 3, float64 | 685.0 | 220.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 365.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| round.decimals | 1,024 elements | 3,996.5 | 1,276.5 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,900.0 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 428.3 | 136.6 | 3.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,650.0 | 1,800.0 | 3.14× faster |
| around.decimals | 1,024 elements | 4,068.5 | 1,296.0 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,540.0 | 1,125.0 | 3.15× faster |
| Array method: prod | 3 elements | 730.5 | 232.0 | 3.15× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,355.0 | 430.0 | 3.15× faster |
| fmin.different | 3 elements | 437.5 | 138.5 | 3.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,400.0 | 3.18× faster |
| integer operator.invert | 3 elements, int64 | 424.5 | 133.3 | 3.18× faster |
| where | 1,024 elements | 2,197.8 | 689.5 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 567.5 | 178.0 | 3.19× faster |
| Array method: all | 1,024 elements | 2,542.8 | 797.2 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: index range | 512 × 3, float64 | 29,540.0 | 9,230.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 573.5 | 179.0 | 3.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,380.0 | 430.0 | 3.21× faster |
| array equiv | 3 elements | 1,958.0 | 609.5 | 3.21× faster |
| operator.divmod | 1,024 elements | 9,323.6 | 2,896.2 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 450.0 | 3.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,260.0 | 390.0 | 3.23× faster |
| unique: return counts | 512 elements | 13,505.0 | 4,180.0 | 3.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,920.0 | 2,140.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,490.0 | 770.0 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: invert | 512 × 3, int64 | 1,165.0 | 360.0 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,150.0 | 1,900.0 | 3.24× faster |
| argmin | 1,024 elements | 1,372.5 | 424.0 | 3.24× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,360.0 | 420.0 | 3.24× faster |
| diag | 3 elements | 1,240.5 | 383.0 | 3.24× faster |
| arange | 3 elements | 459.7 | 141.9 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,650.0 | 3.24× faster |
| Array method: prod | 1,024 elements | 1,841.0 | 567.5 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,282.7 | 2,860.4 | 3.25× faster |
| linspace: dtype=bool | 512 samples | 6,950.0 | 2,140.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,560.0 | 2,015.0 | 3.26× faster |
| sign | 3 elements | 488.7 | 150.0 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,575.0 | 790.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,230.4 | 376.6 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 440.0 | 134.4 | 3.27× faster |
| vstack | 3 elements | 2,378.5 | 726.5 | 3.27× faster |
| logical not | 3 elements | 403.3 | 123.0 | 3.28× faster |
| array equiv | 1,024 elements | 2,527.5 | 770.5 | 3.28× faster |
| Array method: min | 3 elements | 692.7 | 210.9 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| squeeze | 1 × 3 | 388.0 | 118.0 | 3.29× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,730.0 | 830.0 | 3.29× faster |
| vstack | 1,024 elements | 3,179.0 | 964.5 | 3.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,150.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| fliplr | 3 elements | 413.5 | 125.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,050.0 | 3.32× faster |
| integer operator.absolute | 3 elements, int64 | 424.1 | 127.7 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| vecdot | 1,024 elements | 954.5 | 287.0 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,030.0 | 610.0 | 3.33× faster |
| count nonzero | 1,024 elements | 1,078.0 | 323.5 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,320.0 | 3,095.0 | 3.33× faster |
| linspace: retstep=True | 512 samples | 5,570.0 | 1,670.0 | 3.34× faster |
| integer operator.positive | 3 elements, int64 | 422.4 | 126.5 | 3.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 1,900.0 | 3.34× faster |
| column stack | 3 elements | 2,210.0 | 661.0 | 3.34× faster |
| moveaxis | 1 × 3 | 2,413.0 | 721.0 | 3.35× faster |
| broadcast to | 3 elements | 2,550.0 | 761.5 | 3.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,700.0 | 3.35× faster |
| isclose | 1,024 elements | 19,654.0 | 5,859.0 | 3.35× faster |
| fliplr | 1,024 elements | 416.0 | 124.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,750.0 | 3,800.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 4,200.0 | 3.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,400.0 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 9,140.0 | 2,715.0 | 3.37× faster |
| sort | 3 elements, non-monotonic | 986.5 | 293.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| bitwise and | 1,024 elements | 1,183.3 | 351.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,350.0 | 400.0 | 3.38× faster |
| integer multiply | 1,024 elements, int64 | 1,111.8 | 329.0 | 3.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,670.0 | 790.0 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,810.0 | 830.0 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 4,100.0 | 3.39× faster |
| linspace: dtype=int64 | 512 samples | 7,650.0 | 2,255.0 | 3.39× faster |
| Array method: max | 3 elements | 702.3 | 206.9 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| diff | 3 elements | 2,050.0 | 602.5 | 3.40× faster |
| eye | 32 × 32 | 1,649.0 | 484.5 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 929.9 | 273.2 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,700.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,350.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,050.0 | 3.41× faster |
| ix  | 1,024 elements | 2,143.0 | 627.0 | 3.42× faster |
| bitwise xor | 1,024 elements | 1,261.6 | 368.6 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,270.0 | 370.0 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,100.0 | 3.46× faster |
| ptp | 1,024 elements | 2,984.5 | 861.5 | 3.46× faster |
| bitwise or | 1,024 elements | 1,277.0 | 368.2 | 3.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 1,700.0 | 3.47× faster |
| random.uniform | 1,024 elements | 9,274.5 | 2,669.5 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,335.0 | 670.0 | 3.49× faster |
| Array method: sum | 1,024 elements | 973.5 | 279.0 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,260.0 | 3,780.0 | 3.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,255.8 | 2,351.7 | 3.51× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.5 | 106.5 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,008.7 | 286.6 | 3.52× faster |
| 2D vector unary plus | pre-existing rows | 424.1 | 120.4 | 3.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.0 | 630.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 4,000.0 | 3.52× faster |
| fromiter | 1,024 elements | 18,019.5 | 5,102.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| operator.floordiv | 1,024 elements | 8,272.0 | 2,335.4 | 3.54× faster |
| allclose | 1,024 elements | 21,595.5 | 6,094.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| isneginf | 1,024 elements | 2,272.5 | 640.5 | 3.55× faster |
| random.rand | 3 elements | 669.0 | 188.5 | 3.55× faster |
| diag | 32 elements | 1,730.5 | 487.5 | 3.55× faster |
| flatnonzero | 3 elements | 1,149.0 | 323.5 | 3.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 520.0 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,004.2 | 281.8 | 3.56× faster |
| moveaxis | 16 × 64 | 2,557.0 | 716.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 983.1 | 275.0 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,400.0 | 3.59× faster |
| bincount | 1,024 elements | 1,531.0 | 426.5 | 3.59× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 755.0 | 210.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 32,402.0 | 8,994.6 | 3.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,559.0 | 9,035.1 | 3.60× faster |
| distance | 1,024 elements | 2,722.5 | 754.8 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,650.0 | 3,500.0 | 3.61× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,530.0 | 700.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,045.0 | 289.1 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 210.0 | 3.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 3,500.0 | 3.63× faster |
| int64 | scalar 3 | 314.0 | 86.5 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 970.4 | 267.3 | 3.63× faster |
| divmod | 3 elements | 1,206.7 | 332.2 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| sign | 1,024 elements | 1,676.6 | 460.7 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,008.4 | 276.9 | 3.64× faster |
| integer add | 1,024 elements, int64 | 1,152.9 | 316.1 | 3.65× faster |
| outer | 1,024 elements | 16,653.5 | 4,564.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,031.1 | 281.9 | 3.66× faster |
| bitwise invert | 1,024 elements | 1,001.4 | 273.7 | 3.66× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 210.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,016.4 | 276.9 | 3.67× faster |
| 2D vector negation | pre-existing rows | 441.3 | 120.2 | 3.67× faster |
| intp | scalar 1,024 | 316.0 | 86.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,250.0 | 1,700.0 | 3.68× faster |
| linspace: endpoint=False | 512 samples | 4,890.0 | 1,330.0 | 3.68× faster |
| stack | 1,024 elements | 3,097.9 | 841.4 | 3.68× faster |
| Output reuse: round | 512 × 3, float64 | 1,510.0 | 410.0 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,016.7 | 276.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,024.2 | 277.8 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 1,600.0 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,845.0 | 500.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,150.0 | 4,100.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,056.4 | 285.5 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,005.4 | 271.5 | 3.70× faster |
| Output reuse: stack | 8 × 3, float64 | 2,650.0 | 715.0 | 3.71× faster |
| operator.xor | 1,024 elements | 1,223.8 | 329.7 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 350.0 | 3.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,240.1 | 333.4 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,044.2 | 280.5 | 3.72× faster |
| intp | scalar 3 | 315.0 | 84.5 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 260.0 | 3.73× faster |
| trace | 32 × 32 | 1,348.0 | 361.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,350.0 | 1,700.0 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,350.0 | 1,700.0 | 3.74× faster |
| bitwise not | 1,024 elements | 1,003.0 | 267.6 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,052.6 | 280.7 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| invert | 1,024 elements | 1,051.3 | 280.1 | 3.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,227.7 | 326.6 | 3.76× faster |
| int64 | scalar 1,024 | 316.0 | 84.0 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,355.0 | 890.0 | 3.77× faster |
| 3D vector unary plus | pre-existing rows | 437.5 | 116.0 | 3.77× faster |
| take | 3 elements | 979.0 | 259.5 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,000.0 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 900.0 | 3.78× faster |
| clip | 1,024 elements | 2,751.1 | 728.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,200.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,048.9 | 277.2 | 3.78× faster |
| arange | 1,024 elements | 783.5 | 206.8 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,700.0 | 3.79× faster |
| rollaxis | 1 × 3 | 725.0 | 191.0 | 3.80× faster |
| Array method: any | 3 elements | 1,386.5 | 365.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 200.0 | 3.80× faster |
| ix  | 3 elements | 2,164.2 | 569.3 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,900.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| amax | 1,024 elements | 1,624.9 | 424.5 | 3.83× faster |
| unique: return index | 512 elements | 16,230.0 | 4,240.0 | 3.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,455.0 | 380.0 | 3.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,410.0 | 890.0 | 3.83× faster |
| broadcast arrays | 3 elements | 1,358.5 | 354.5 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,650.0 | 3,300.0 | 3.83× faster |
| cumsum | 1,024 elements | 4,076.0 | 1,062.5 | 3.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,500.0 | 4,300.0 | 3.84× faster |
| Arguments: take clip | 8 × 3, float64 | 1,190.0 | 310.0 | 3.84× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,380.0 | 880.0 | 3.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 210.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 3,600.0 | 3.86× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,192.9 | 308.4 | 3.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,200.0 | 310.0 | 3.87× faster |
| meshgrid | two 32-element vectors | 13,246.5 | 3,419.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,750.0 | 3.89× faster |
| rad2deg | 1,024 elements | 2,075.3 | 533.7 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,250.0 | 5,200.0 | 3.89× faster |
| integer operator.add | 1,024 elements, int64 | 1,176.0 | 301.5 | 3.90× faster |
| copy | 1,024 elements | 1,121.0 | 287.0 | 3.91× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,625.0 | 1,440.0 | 3.91× faster |
| amin | 1,024 elements | 1,599.0 | 408.7 | 3.91× faster |
| rollaxis | 16 × 64 | 726.0 | 185.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,750.0 | 700.0 | 3.93× faster |
| Array protocol: iter | 3 int64 elements | 590.2 | 150.1 | 3.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| eye | 2 × 2 | 1,452.0 | 368.5 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,600.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,650.0 | 3,200.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 2,600.0 | 3.96× faster |
| Array protocol: contains | 1,024 int64 elements | 2,181.8 | 549.8 | 3.97× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,270.0 | 320.0 | 3.97× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,900.0 | 4,250.0 | 3.98× faster |
| degrees | 1,024 elements | 1,983.7 | 498.2 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 720.0 | 180.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 776.3 | 192.9 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 767.3 | 190.6 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,100.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 2,500.0 | 4.04× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,000.0 | 740.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,740.0 | 920.0 | 4.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,450.0 | 3,800.0 | 4.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 5,200.0 | 4.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,900.0 | 3,900.0 | 4.08× faster |
| positive | 1,024 elements | 823.3 | 201.6 | 4.08× faster |
| trace | 1 × 3 | 1,308.0 | 320.0 | 4.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.0 | 330.0 | 4.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,750.0 | 5,300.0 | 4.10× faster |
| ravel multi index | 3 elements | 1,101.0 | 268.0 | 4.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,077.9 | 262.2 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,800.0 | 4.11× faster |
| cross | 1,024 × 3 | 25,941.0 | 6,291.8 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 884.1 | 214.4 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 2,400.0 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 5,100.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,100.0 | 4,850.0 | 4.14× faster |
| 3D vector addition | existing row, tuple as right operand | 809.4 | 195.3 | 4.14× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,140.0 | 1,480.0 | 4.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,775.0 | 2,595.0 | 4.15× faster |
| diff | 1,024 elements | 2,984.0 | 718.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,585.0 | 380.0 | 4.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,300.0 | 3,900.0 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,200.0 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 811.4 | 194.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,140.0 | 510.0 | 4.20× faster |
| broadcast shapes | 3 elements | 1,261.0 | 300.5 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,550.0 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as right operand | 782.6 | 186.4 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,150.0 | 3,600.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 771.9 | 183.4 | 4.21× faster |
| vecdot | 3 elements | 837.5 | 198.5 | 4.22× faster |
| 2D vector subtraction | existing row, tuple as left operand | 781.0 | 185.1 | 4.22× faster |
| integer divide | 3 elements, int64 | 1,005.7 | 238.2 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.0 | 3,600.0 | 4.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,315.0 | 1,020.0 | 4.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 430.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| identity | 2 × 2 | 1,707.0 | 403.0 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,460.0 | 1,050.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 776.6 | 182.5 | 4.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,795.0 | 420.0 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.8 | 185.4 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 810.3 | 188.8 | 4.29× faster |
| integer true divide | 3 elements, int64 | 1,024.8 | 238.4 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,050.0 | 3,500.0 | 4.30× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 560.0 | 4.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,195.0 | 510.0 | 4.30× faster |
| identity | 32 × 32 | 2,234.0 | 519.0 | 4.30× faster |
| expand dims | 3 elements | 1,420.5 | 330.0 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 765.3 | 177.7 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 803.6 | 185.8 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 5,300.0 | 4.34× faster |
| stack | 3 elements | 2,360.4 | 543.9 | 4.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,255.0 | 1,670.0 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,600.0 | 5,200.0 | 4.35× faster |
| copysign | 1,024 elements | 2,862.5 | 658.5 | 4.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.0 | 1,000.0 | 4.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.0 | 995.0 | 4.36× faster |
| full like | 3 elements | 1,125.0 | 257.0 | 4.38× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,930.0 | 2,040.0 | 4.38× faster |
| broadcast arrays | 1,024 elements | 1,357.5 | 310.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| all | 1,024 elements | 3,138.1 | 714.9 | 4.39× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,450.0 | 330.0 | 4.39× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,450.0 | 330.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 750.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 814.4 | 184.7 | 4.41× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 950.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,150.0 | 5,000.0 | 4.43× faster |
| Arguments: take clip | 512 × 3, float64 | 6,380.0 | 1,440.0 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,200.0 | 5,000.0 | 4.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,000.0 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as right operand | 845.0 | 188.9 | 4.47× faster |
| full | 3 elements | 871.0 | 194.5 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 5,000.0 | 4.48× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,500.0 | 1,450.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as left operand | 845.2 | 188.5 | 4.48× faster |
| Output reuse: std | 512 × 3, float64 | 27,615.0 | 6,150.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 300.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| broadcast shapes | 1,024 elements | 1,282.5 | 284.5 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,000.0 | 5,100.0 | 4.51× faster |
| integer positive | 1,024 elements, int64 | 916.0 | 202.1 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| expand dims | 1,024 elements | 1,494.5 | 329.5 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 5,000.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 5,100.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,550.0 | 4,950.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,800.0 | 5,000.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 4,900.0 | 4.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 990.0 | 4.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,660.0 | 580.0 | 4.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,100.0 | 4.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 5,000.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,050.0 | 5,000.0 | 4.61× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 833.3 | 180.7 | 4.61× faster |
| searchsorted | 3 elements | 971.5 | 210.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,100.0 | 4.62× faster |
| isposinf | 1,024 elements | 2,834.5 | 613.5 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,400.0 | 1,800.0 | 4.67× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,970.0 | 636.0 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,915.0 | 2,120.0 | 4.68× faster |
| interp.unordered | 3 elements | 938.0 | 200.5 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 5,000.0 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 1,150.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,620.0 | 2,040.0 | 4.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 4,800.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,050.0 | 1,700.0 | 4.74× faster |
| matmul | 3 elements | 910.8 | 192.3 | 4.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,660.0 | 350.0 | 4.74× faster |
| searchsorted | 1,024 elements | 15,552.5 | 3,278.5 | 4.74× faster |
| determinant | 32 × 32 | 10,870.5 | 2,291.4 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: radians | 512 × 3, float64 | 2,520.0 | 530.0 | 4.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,240.0 | 680.0 | 4.76× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 1,200.0 | 4.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 590.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 500.0 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 4,600.0 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,100.0 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,230.0 | 670.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| full like | 1,024 elements | 1,460.5 | 300.5 | 4.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 26,960.0 | 5,530.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,500.0 | 4,800.0 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,600.0 | 4,600.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 1,900.0 | 4.95× faster |
| interp | 3 elements | 1,072.5 | 216.5 | 4.95× faster |
| linalg.det | 32 × 32 | 11,312.5 | 2,283.3 | 4.95× faster |
| prod | 1,024 elements | 2,643.5 | 533.5 | 4.96× faster |
| broadcast to | 1,024 elements | 2,646.5 | 532.0 | 4.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,400.0 | 4,700.0 | 4.98× faster |
| full | 1,024 elements | 1,195.0 | 240.0 | 4.98× faster |
| flatnonzero | 1,024 elements | 5,282.5 | 1,060.5 | 4.98× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,825.0 | 1,570.0 | 4.98× faster |
| integer operator.positive | 1,024 elements, int64 | 952.7 | 190.9 | 4.99× faster |
| around | 1,024 elements | 1,657.0 | 332.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 4,600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,370.0 | 2,260.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| where | 3 elements | 955.6 | 189.2 | 5.05× faster |
| nonzero | 1,024 elements | 4,820.5 | 954.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 850.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,390.0 | 1,450.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 1,300.0 | 5.12× faster |
| repeat | 3 elements | 1,074.5 | 210.0 | 5.12× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 2,300.0 | 5.13× faster |
| Array method: mean | 1,024 elements | 2,709.5 | 527.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,140.0 | 610.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,750.0 | 1,300.0 | 5.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,220.0 | 620.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,800.0 | 5.28× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,485.0 | 660.0 | 5.28× faster |
| hstack | 1,024 elements | 2,382.5 | 450.8 | 5.29× faster |
| integer operator.true divide | 3 elements, int64 | 1,046.9 | 197.9 | 5.29× faster |
| Array protocol: repr | 1,024 int64 elements | 34,910.0 | 6,575.7 | 5.31× faster |
| Arguments: unique equal nan | 512 elements | 14,015.0 | 2,630.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,850.0 | 4,100.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,400.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: mean | 512 × 3, float64 | 9,440.0 | 1,770.0 | 5.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,625.0 | 5,730.0 | 5.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,870.0 | 5,775.0 | 5.35× faster |
| hypot | 1,024 elements | 5,322.7 | 994.1 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 550.0 | 5.36× faster |
| round | 1,024 elements | 1,656.0 | 308.7 | 5.36× faster |
| Arguments: var correction | 512 × 3, float64 | 29,135.0 | 5,430.0 | 5.37× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,900.0 | 540.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,750.0 | 5.37× faster |
| Arguments: std correction | 512 × 3, float64 | 30,145.0 | 5,610.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,000.0 | 5.38× faster |
| Output reuse: divmod | 512 × 3, float64 | 19,705.0 | 3,660.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| meshgrid | two 3-element vectors | 11,708.5 | 2,164.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 921.1 | 170.0 | 5.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,050.0 | 1,300.0 | 5.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,730.0 | 5,480.0 | 5.43× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,700.0 | 2,700.0 | 5.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D vector cross product | pre-existing rows | 480.5 | 88.0 | 5.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,360.0 | 5,370.0 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,000.0 | 5.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,000.0 | 4,200.0 | 5.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| fabs | 1,024 elements | 2,558.5 | 465.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,700.0 | 5.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,125.0 | 740.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 24,050.0 | 4,300.0 | 5.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,030.0 | 720.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,850.0 | 3,900.0 | 5.60× faster |
| random.randint | 1,024 elements | 12,108.5 | 2,150.5 | 5.63× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 195.0 | 5.64× faster |
| argmax | 3 elements | 1,041.0 | 184.5 | 5.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,800.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| sum | 1,024 elements | 1,708.0 | 301.4 | 5.67× faster |
| interp | 1,024 elements | 7,855.0 | 1,379.5 | 5.69× faster |
| right shift | 1,024 elements | 1,929.0 | 338.6 | 5.70× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| Output reuse: floor divide | 512 × 3, float64 | 21,000.0 | 3,670.0 | 5.72× faster |
| argsort | 3 elements, non-monotonic | 1,264.0 | 220.5 | 5.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 800.0 | 5.75× faster |
| left shift | 1,024 elements | 1,609.1 | 279.8 | 5.75× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| argmin | 3 elements | 1,109.5 | 192.0 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| array split | 1,024 elements | 7,013.0 | 1,202.5 | 5.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,040.0 | 690.0 | 5.86× faster |
| take | 1,024 elements | 4,515.0 | 770.5 | 5.86× faster |
| split | 1,024 elements | 7,826.0 | 1,335.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| zeros like: dtype=bool | 8 elements | 1,180.0 | 200.0 | 5.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,775.0 | 470.0 | 5.90× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,090.0 | 1,200.0 | 5.91× faster |
| array split | 3 elements | 6,104.0 | 1,033.0 | 5.91× faster |
| Array method: sum | 3 elements | 677.9 | 114.7 | 5.91× faster |
| indices | 32 × 32 | 4,095.0 | 691.5 | 5.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,700.0 | 5.93× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 2,275.0 | 380.0 | 5.99× faster |
| Output reuse: prod | 512 × 3, float64 | 5,930.0 | 990.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,700.0 | 6.00× faster |
| array | 1,024 elements | 36,498.0 | 6,056.0 | 6.03× faster |
| operator.right shift | 1,024 elements | 1,991.8 | 330.2 | 6.03× faster |
| Output reuse: amin | 8 × 3, float64 | 2,300.0 | 380.0 | 6.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 180.0 | 6.06× faster |
| Output reuse: amax | 8 × 3, float64 | 2,310.0 | 380.0 | 6.08× faster |
| split | 3 elements | 6,945.0 | 1,139.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,205.0 | 12,125.0 | 6.12× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,695.0 | 600.0 | 6.16× faster |
| around | 3 elements | 1,172.0 | 189.5 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,600.0 | 6.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 680.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| nansum | 1,024 elements, finite/NaN | 8,973.0 | 1,443.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,215.0 | 2,120.0 | 6.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,955.0 | 12,020.0 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,040.0 | 960.0 | 6.29× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,590.0 | 10,550.0 | 6.31× faster |
| operator.left shift | 1,024 elements | 1,713.3 | 271.1 | 6.32× faster |
| Array method: all | 3 elements | 1,368.0 | 216.1 | 6.33× faster |
| zeros like: dtype=bool | 512 elements | 1,270.0 | 200.0 | 6.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| deg2rad | 1,024 elements | 2,025.9 | 318.6 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,550.0 | 1,500.0 | 6.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,885.0 | 2,800.0 | 6.39× faster |
| operator.matmul | 3 elements | 909.0 | 142.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,600.0 | 6.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,665.0 | 2,120.0 | 6.45× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,265.0 | 970.0 | 6.46× faster |
| Array method: mean | 3 elements | 2,301.5 | 355.5 | 6.47× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,980.0 | 4,465.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=int | 8 elements | 1,170.0 | 180.0 | 6.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,850.0 | 900.0 | 6.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,930.0 | 910.0 | 6.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,870.0 | 10,710.0 | 6.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,800.0 | 6.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,700.0 | 6.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,364.4 | 1,114.7 | 6.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,800.0 | 6.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,755.0 | 1,020.0 | 6.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,950.0 | 2,850.0 | 6.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,995.0 | 600.0 | 6.66× faster |
| zeros like: dtype=int | 512 elements | 1,400.0 | 210.0 | 6.67× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 180.0 | 6.67× faster |
| Output reuse: sum | 8 × 3, float64 | 2,035.0 | 305.0 | 6.67× faster |
| radians | 1,024 elements | 2,183.9 | 327.2 | 6.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,400.0 | 3,800.0 | 6.68× faster |
| ones | 1,024 elements | 1,253.2 | 187.0 | 6.70× faster |
| ravel multi index | 1,024 elements | 6,259.5 | 929.5 | 6.73× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,730.0 | 850.0 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,960.0 | 290.0 | 6.76× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 210.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,025.0 | 2,620.0 | 6.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,900.0 | 1,000.0 | 6.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,250.0 | 905.0 | 6.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,010.0 | 2,600.0 | 6.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 505.0 | 6.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,000.0 | 6.93× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,600.0 | 6.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,851.5 | 3,688.0 | 7.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,160.0 | 450.0 | 7.02× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,385.0 | 4,750.0 | 7.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,050.0 | 1,000.0 | 7.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,450.0 | 2,900.0 | 7.05× faster |
| ones like | 3 elements | 1,323.5 | 186.5 | 7.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: stack | 512 × 3, float64 | 10,305.0 | 1,450.0 | 7.11× faster |
| Array method: any | 1,024 elements | 2,718.5 | 382.5 | 7.11× faster |
| Arguments: unique options | 512 elements | 33,835.0 | 4,760.0 | 7.11× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,565.0 | 360.0 | 7.12× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,100.0 | 3,800.0 | 7.13× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,210.0 | 450.0 | 7.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,900.0 | 1,100.0 | 7.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,950.0 | 270.0 | 7.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,925.0 | 680.0 | 7.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| prod | 3 elements | 1,367.5 | 188.5 | 7.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,400.0 | 7.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| inner | 3 elements | 943.0 | 126.5 | 7.45× faster |
| indices | 2 × 2 | 2,607.5 | 349.5 | 7.46× faster |
| ones like | 1,024 elements | 1,765.5 | 236.5 | 7.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,400.0 | 990.0 | 7.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,795.0 | 640.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,800.0 | 900.0 | 7.56× faster |
| sin | 1,024 elements | 4,532.4 | 599.3 | 7.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,590.0 | 210.0 | 7.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,225.0 | 425.0 | 7.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,150.0 | 7.62× faster |
| cumsum | 3 elements | 1,513.0 | 198.5 | 7.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,050.0 | 400.0 | 7.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,840.0 | 240.0 | 7.67× faster |
| cos | 1,024 elements | 4,204.0 | 546.4 | 7.69× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,775.0 | 620.0 | 7.70× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,450.5 | 2,779.0 | 7.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,180.0 | 410.0 | 7.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 324,695.0 | 41,845.0 | 7.76× faster |
| zeros like | 1,024 elements | 1,446.0 | 185.3 | 7.80× faster |
| ones | 3 elements | 964.0 | 121.5 | 7.93× faster |
| Arguments: interp period | 8 elements | 11,045.0 | 1,390.0 | 7.95× faster |
| ptp | 3 elements | 2,385.0 | 300.0 | 7.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,600.0 | 3,200.0 | 8.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,170.0 | 270.0 | 8.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,095.0 | 630.0 | 8.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,460.0 | 180.0 | 8.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,125.0 | 260.0 | 8.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,000.0 | 3,300.0 | 8.18× faster |
| Output reuse: take | 8 × 3, float64 | 1,760.0 | 215.0 | 8.19× faster |
| mean | 1,024 elements | 3,245.0 | 396.0 | 8.19× faster |
| round | 3 elements | 1,268.4 | 154.0 | 8.24× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,860.0 | 590.0 | 8.24× faster |
| random.uniform | 3 elements | 1,993.5 | 242.0 | 8.24× faster |
| Output reuse: all | 8 × 3, float64 | 2,225.0 | 270.0 | 8.24× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| clip | 3 elements | 2,051.0 | 248.0 | 8.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,155.0 | 260.0 | 8.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| hstack | 3 elements | 1,666.7 | 198.3 | 8.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,885.0 | 3,170.0 | 8.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,350.0 | 630.0 | 8.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| linspace | 1,024 elements | 6,238.1 | 730.8 | 8.54× faster |
| Output reuse: any | 8 × 3, float64 | 2,320.0 | 270.0 | 8.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 500.0 | 8.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| repeat | 1,024 elements | 7,127.5 | 826.0 | 8.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,700.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,560.0 | 180.0 | 8.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,350.0 | 500.0 | 8.70× faster |
| any | 3 elements | 2,244.0 | 257.5 | 8.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| diagflat | 32 elements | 5,042.0 | 567.5 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,515.0 | 620.0 | 8.90× faster |
| 2D vector dot product | pre-existing rows | 726.1 | 81.5 | 8.91× faster |
| outer | 3 elements | 2,131.5 | 239.0 | 8.92× faster |
| 3D vector dot product | pre-existing rows | 732.7 | 82.0 | 8.94× faster |
| dot | 3 elements | 734.1 | 82.1 | 8.94× faster |
| isneginf | 3 elements | 1,440.5 | 161.0 | 8.95× faster |
| unique: return index | 8 elements | 5,560.0 | 620.0 | 8.97× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,080.0 | 230.0 | 9.04× faster |
| zeros like | 3 elements | 1,154.9 | 127.0 | 9.09× faster |
| amin | 3 elements | 1,326.1 | 144.0 | 9.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: all | 512 × 3, float64 | 8,750.0 | 945.0 | 9.26× faster |
| interp.periodic | 3 elements | 11,566.0 | 1,244.5 | 9.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| linspace: dtype=int64 | 8 samples | 6,020.0 | 645.0 | 9.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,780.0 | 190.0 | 9.37× faster |
| tile | 1,024 elements | 3,316.0 | 352.5 | 9.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 400.0 | 9.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,490.0 | 470.0 | 9.55× faster |
| std | 1,024 elements | 12,061.0 | 1,259.0 | 9.58× faster |
| amax | 3 elements | 1,354.4 | 141.2 | 9.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 500.0 | 9.60× faster |
| squared length | 3 elements | 805.7 | 83.6 | 9.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 300.0 | 9.67× faster |
| var | 1,024 elements | 11,426.5 | 1,174.0 | 9.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| diagflat | 3 elements | 4,536.0 | 459.5 | 9.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,600.0 | 9.88× faster |
| linspace: dtype=float64 | 8 samples | 5,150.0 | 520.0 | 9.90× faster |
| sum | 3 elements | 1,372.0 | 138.3 | 9.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 350.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: take | 512 × 3, float64 | 6,315.0 | 630.0 | 10.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,645.0 | 560.0 | 10.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,200.0 | 2,400.0 | 10.08× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,930.0 | 190.0 | 10.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,350.0 | 1,700.0 | 10.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,840.0 | 180.0 | 10.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,800.0 | 10.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| cumprod | 3 elements | 1,532.4 | 148.9 | 10.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,590.0 | 640.0 | 10.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,700.0 | 10.35× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,600.0 | 540.0 | 10.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,605.0 | 1,880.0 | 10.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,590.0 | 5,360.0 | 10.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,500.0 | 1,940.0 | 10.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,680.0 | 1,860.0 | 10.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 300.0 | 10.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,600.0 | 10.69× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,890.0 | 270.0 | 10.70× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,615.0 | 5,260.0 | 10.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,990.0 | 370.0 | 10.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,270.0 | 210.0 | 10.81× faster |
| arccos | 1,024 elements | 6,480.3 | 598.4 | 10.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,330.0 | 5,450.0 | 10.89× faster |
| linspace: dtype=bool | 8 samples | 5,635.0 | 510.0 | 11.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,430.0 | 310.0 | 11.06× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,990.0 | 360.0 | 11.08× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,640.0 | 5,550.0 | 11.11× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,205.0 | 5,270.0 | 11.23× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,325.0 | 5,355.0 | 11.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,510.0 | 310.0 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 1,250.0 | 11.36× faster |
| linspace: endpoint=False | 8 samples | 4,120.0 | 360.0 | 11.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,930.0 | 5,220.0 | 11.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 1,200.0 | 11.50× faster |
| 2D vector squared length | pre-existing rows | 797.2 | 69.1 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 1,200.0 | 11.58× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,700.0 | 11.60× faster |
| mean | 3 elements | 2,634.0 | 227.0 | 11.60× faster |
| 3D vector squared length | pre-existing rows | 811.2 | 69.7 | 11.64× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,570.0 | 305.0 | 11.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 4,700.0 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.0 | 1,200.0 | 11.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,475.0 | 5,090.0 | 11.88× faster |
| isposinf | 3 elements | 1,903.5 | 160.0 | 11.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,050.0 | 2,100.0 | 11.93× faster |
| linspace: retstep=True | 8 samples | 4,735.0 | 395.0 | 11.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| tan | 1,024 elements | 7,803.1 | 647.6 | 12.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,550.0 | 1,200.0 | 12.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,900.0 | 2,300.0 | 12.13× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,450.0 | 200.0 | 12.25× faster |
| unique: axis=0, return counts | 512 × 2 | 225,575.0 | 18,190.0 | 12.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 1,000.0 | 12.60× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,100.0 | 1,750.0 | 12.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,110.0 | 560.0 | 12.70× faster |
| nansum | 3 elements, finite/NaN | 4,306.5 | 338.0 | 12.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| unravel index | 1,024 elements | 15,411.5 | 1,202.0 | 12.82× faster |
| any | 1,024 elements | 3,328.5 | 257.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,570.0 | 270.0 | 13.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,350.0 | 400.0 | 13.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 255,545.0 | 19,025.0 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 1,100.0 | 13.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,950.0 | 1,700.0 | 13.50× faster |
| tile | 3 elements | 2,701.5 | 199.0 | 13.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,100.0 | 13.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,365.0 | 1,200.0 | 13.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,800.0 | 1,000.0 | 13.80× faster |
| all | 3 elements | 2,152.7 | 152.8 | 14.09× faster |
| unique: axis=0, return index | 512 × 2 | 259,280.0 | 18,190.0 | 14.25× faster |
| Output reuse: any | 512 × 3, float64 | 7,985.0 | 560.0 | 14.26× faster |
| random.seed | seed value | 1,465.0 | 102.0 | 14.36× faster |
| distance | 3 elements | 2,009.1 | 139.6 | 14.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,330.0 | 1,690.0 | 14.40× faster |
| linalg.norm | 3 elements | 1,355.3 | 93.3 | 14.53× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,705.0 | 4,090.0 | 14.60× faster |
| 3D vector length (norm) | pre-existing rows | 1,353.8 | 92.6 | 14.62× faster |
| 3D vector distance | pre-existing rows | 2,054.9 | 139.8 | 14.70× faster |
| Output reuse: mean | 8 × 3, float64 | 4,450.0 | 300.0 | 14.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,650.0 | 4,010.0 | 14.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,368.3 | 90.9 | 15.05× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,710.0 | 180.0 | 15.06× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,065.0 | 1,930.0 | 15.06× faster |
| 3D vector squared distance | pre-existing rows | 1,334.1 | 87.4 | 15.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| argwhere | 3 elements | 2,365.0 | 154.2 | 15.34× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,505.0 | 3,920.0 | 15.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 900.0 | 15.44× faster |
| roll | 1,024 elements | 7,669.0 | 495.5 | 15.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D vector distance | pre-existing rows | 2,132.9 | 136.8 | 15.59× faster |
| 2D vector squared distance | pre-existing rows | 1,338.4 | 85.7 | 15.62× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,480.0 | 3,865.0 | 15.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| random.randint | 3 elements | 4,801.0 | 304.0 | 15.79× faster |
| Output reuse: var | 8 × 3, float64 | 11,470.0 | 720.0 | 15.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| squared distance | 3 elements | 1,410.2 | 87.5 | 16.12× faster |
| determinant | 3 × 3 | 2,937.3 | 182.2 | 16.12× faster |
| linalg.det | 3 × 3 | 2,969.4 | 182.4 | 16.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,305.0 | 200.0 | 16.52× faster |
| unique | 1,024 elements | 13,639.0 | 817.5 | 16.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 400.0 | 16.75× faster |
| normalize | 3 elements | 2,175.8 | 127.9 | 17.01× faster |
| in-place mod | 1,024 elements | 8,600.0 | 500.0 | 17.20× faster |
| Output reuse: std | 8 × 3, float64 | 11,885.0 | 680.0 | 17.48× faster |
| unique: return counts | 8 elements | 9,795.0 | 560.0 | 17.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,400.0 | 800.0 | 18.00× faster |
| 2D vector normalization | pre-existing rows | 2,305.7 | 126.3 | 18.26× faster |
| nanmin | 3 elements, finite/NaN | 2,977.0 | 162.5 | 18.32× faster |
| roll | 3 elements | 6,907.0 | 376.5 | 18.35× faster |
| 3D vector normalization | pre-existing rows | 2,331.1 | 126.6 | 18.41× faster |
| nanmax | 3 elements, finite/NaN | 2,861.0 | 155.0 | 18.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 800.0 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 800.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 800.0 | 19.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,730.0 | 300.0 | 19.10× faster |
| linspace | 3 elements | 4,909.9 | 249.1 | 19.71× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,505.0 | 3,710.0 | 19.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,600.0 | 2,860.0 | 20.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 600.0 | 20.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,485.0 | 220.0 | 20.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,250.0 | 600.0 | 20.42× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,020.0 | 720.0 | 20.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,945.0 | 710.0 | 21.05× faster |
| Arguments: unique equal nan | 8 elements | 9,760.0 | 460.0 | 21.22× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,650.0 | 2,610.0 | 21.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,900.0 | 600.0 | 21.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,585.0 | 535.0 | 21.65× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,425.0 | 880.0 | 22.07× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,395.0 | 3,685.0 | 22.09× faster |
| Arguments: var correction | 8 × 3, float64 | 11,270.0 | 510.0 | 22.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,190.0 | 2,485.0 | 22.61× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,660.0 | 3,360.0 | 22.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,830.0 | 3,535.0 | 23.15× faster |
| Arguments: unique options | 8 elements | 18,650.0 | 800.0 | 23.31× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,440.0 | 2,470.0 | 23.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,300.0 | 600.0 | 23.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,350.0 | 600.0 | 23.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,285.0 | 500.0 | 24.57× faster |
| Array protocol: contains | 3 int64 elements | 1,773.8 | 70.4 | 25.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,080.0 | 455.0 | 26.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,650.0 | 430.0 | 27.09× faster |
| Arguments: std correction | 8 × 3, float64 | 11,955.0 | 430.0 | 27.80× faster |
| unique | 3 elements | 7,700.0 | 271.5 | 28.36× faster |
| isclose | 3 elements | 15,115.5 | 421.0 | 35.90× faster |
| std | 3 elements | 10,271.5 | 237.5 | 43.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,770.0 | 940.0 | 45.50× faster |
| unique: axis=0, return index | 8 × 2 | 33,415.0 | 660.0 | 50.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,990.0 | 885.0 | 55.36× faster |
| var | 3 elements | 9,649.5 | 162.5 | 59.38× faster |
| unique: axis=0, return counts | 8 × 2 | 38,065.0 | 620.0 | 61.40× faster |
| allclose | 3 elements | 17,336.0 | 272.0 | 63.74× faster |
| cross | 3 elements | 17,121.5 | 141.4 | 121.09× faster |
| 3D vector cross product | pre-existing rows | 18,530.0 | 137.8 | 134.47× faster |
| Array protocol: repr | 3 int64 elements | 20,937.0 | 102.7 | 203.87× faster |
| coplanar | 4 points | 23,371.5 | 71.0 | 329.18× faster |
| coplanar | 1,024 points | 1,403,624.0 | 2,158.5 | 650.28× faster |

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
